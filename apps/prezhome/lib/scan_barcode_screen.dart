import 'package:flutter/material.dart';
import 'l10n/l10n.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'add_inventory_item_screen.dart';
import 'models/inventory_item.dart';
import 'services/barcode_memory.dart';
import 'services/food_facts_service.dart';
import 'services/inventory_prefill.dart';
import 'services/product_search_service.dart';
import 'services/shelf_life.dart';
import 'theme/app_theme.dart';

/// Pantalla de ESCANEO de código de barras para añadir un producto a la
/// despensa sin ticket: abre la cámara, detecta un EAN/UPC, lo busca en Open
/// Food Facts (vía la edge function food-facts) y abre el formulario de alta
/// precargado con lo que OFF devuelva. Si OFF no lo encuentra, abre el
/// formulario vacío con un aviso amable. El escaneo se detiene tras la primera
/// lectura; nunca es un error bloqueante.
class ScanBarcodeScreen extends StatefulWidget {
  const ScanBarcodeScreen({super.key});

  @override
  State<ScanBarcodeScreen> createState() => _ScanBarcodeScreenState();
}

class _ScanBarcodeScreenState extends State<ScanBarcodeScreen> {
  final MobileScannerController _controller = MobileScannerController(
    // Restringimos a los formatos de producto habituales para no reaccionar a
    // QR u otros códigos irrelevantes.
    formats: const [
      BarcodeFormat.ean13,
      BarcodeFormat.ean8,
      BarcodeFormat.upcA,
      BarcodeFormat.upcE,
    ],
  );

  // Guarda para que la detección actúe UNA sola vez (el stream puede emitir
  // varias lecturas del mismo código muy seguidas).
  bool _handled = false;

  // Mostramos un indicador mientras consultamos OFF tras la primera lectura.
  bool _loading = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handled) return;
    String? code;
    for (final b in capture.barcodes) {
      final raw = b.rawValue;
      if (raw != null && raw.trim().isNotEmpty) {
        code = raw.trim();
        break;
      }
    }
    if (code == null) return;

    _handled = true;
    await _controller.stop();
    if (!mounted) return;
    setState(() => _loading = true);

    final memory = BarcodeMemory(Supabase.instance.client);
    // 1. Lo que el hogar ya apuntó con este código (manda sobre todo).
    final known = await memory.nameFor(code);
    if (!mounted) return;
    var prefill = known == null
        ? null
        : InventoryPrefill(
            name: known,
            category: ShelfLife.suggestLocation(known),
            location: ShelfLife.suggestLocation(known),
          );
    // 2. Open Food Facts y sus bases hermanas.
    if (prefill == null) {
      final facts = await FoodFactsService(
        Supabase.instance.client,
      ).lookupByBarcode(code);
      if (!mounted) return;
      prefill = inventoryPrefillFromFoodFacts(facts);
    }
    if (prefill == null) {
      // Lo que OFF no conoce puede estar en el catálogo de un súper (Lidl
      // publica el código de barras de sus productos).
      final product = await catalogProductByEan(code);
      if (!mounted) return;
      if (product != null) prefill = inventoryPrefillFromCatalog(product);
    }
    if (prefill == null) {
      // No encontrado: alta manual con un aviso amable (nunca un error duro).
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.bcNotFound)));
    }
    // El formulario se abre ENCIMA y lo que devuelve se pasa a quien abrió el
    // escáner. Antes era pushReplacement: el resultado del alta se perdía (el
    // push original ya había terminado con null) y "Aceptar" no guardaba nada.
    final item = await Navigator.of(context).push<InventoryItem>(
      MaterialPageRoute<InventoryItem>(
        builder: (_) => AddInventoryItemScreen(prefill: prefill),
      ),
    );
    // Lo que se guarda queda asociado al código: la próxima vez sale solo,
    // aunque ninguna base lo conozca.
    if (item != null && item.name.trim().isNotEmpty) {
      await memory.remember(code, item.name.trim());
    }
    if (!mounted) return;
    Navigator.of(context).pop(item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(context.l.bcTitle)),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
            errorBuilder: (context, error) => _ScannerError(error: error),
          ),
          if (_loading)
            Container(
              color: AppColors.ink.withValues(alpha: 0.45),
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: AppColors.cream),
                  SizedBox(height: AppSpacing.md),
                  Text(
                    context.l.bcSearching,
                    style: TextStyle(color: AppColors.cream),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Mensaje legible cuando la cámara no está disponible o el permiso ha sido
/// denegado: nada de crashes ni diálogos duros, solo una explicación en español
/// y un botón para volver atrás.
class _ScannerError extends StatelessWidget {
  const _ScannerError({required this.error});

  final MobileScannerException error;

  @override
  Widget build(BuildContext context) {
    final denied = error.errorCode == MobileScannerErrorCode.permissionDenied;
    final message = denied ? context.l.bcNoPermission : context.l.bcCameraError;
    return Container(
      color: AppColors.cream,
      padding: const EdgeInsets.all(AppSpacing.lg),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.no_photography_outlined,
            size: 56,
            color: AppColors.inkMuted,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.ink, fontSize: 15),
          ),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton(
            onPressed: () => Navigator.of(context).maybePop(),
            child: Text(context.l.back),
          ),
        ],
      ),
    );
  }
}
