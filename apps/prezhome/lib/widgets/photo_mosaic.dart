import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'animations/app_transitions.dart';
import 'animations/press_scale.dart';
import 'animations/staggered_entrance.dart';
import 'cat_glow.dart';
import 'recipe_image.dart';

/// Una foto grande con su nombre encima. Sin foto, un cuadro cálido con el
/// dibujo de la comida.
class PhotoTile {
  const PhotoTile({
    required this.title,
    required this.caption,
    this.short,
    this.url,
    this.drawing,
    this.onTap,
  });

  final String title;
  final String caption;

  /// Pie para los cuadros pequeños, donde no cabe [caption].
  final String? short;
  final String? url;
  final String? drawing;
  final VoidCallback? onTap;
}

/// Mosaico de fotos: la primera es la que más pesa.
class PhotoMosaic extends StatelessWidget {
  const PhotoMosaic({super.key, required this.tiles});

  final List<PhotoTile> tiles;

  static const _gap = 10.0;

  @override
  Widget build(BuildContext context) {
    if (tiles.isEmpty) return const SizedBox.shrink();
    // Con letra grande los cuadros crecen para que quepa el nombre.
    final k = (MediaQuery.textScalerOf(context).scale(15) / 15).clamp(1.0, 1.7);
    Widget pair(PhotoTile a, PhotoTile b, double h) => SizedBox(
      height: h,
      child: Row(
        children: [
          Expanded(child: _Tile(a)),
          const SizedBox(width: _gap),
          Expanded(child: _Tile(b)),
        ],
      ),
    );
    final n = tiles.length;
    if (n == 3) {
      return SizedBox(
        height: 250 * k,
        child: Row(
          children: [
            Expanded(flex: 3, child: _Tile(tiles[0])),
            const SizedBox(width: _gap),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Expanded(child: _Tile(tiles[1], small: true)),
                  const SizedBox(height: _gap),
                  Expanded(child: _Tile(tiles[2], small: true)),
                ],
              ),
            ),
          ],
        ),
      );
    }
    final rows = <Widget>[
      if (n.isOdd)
        SizedBox(height: (n == 1 ? 230 : 190) * k, child: _Tile(tiles[0])),
      for (var i = n.isOdd ? 1 : 0; i + 1 < n; i += 2)
        pair(tiles[i], tiles[i + 1], (n == 2 ? 210 : 150) * k),
    ];
    return Column(
      children: [
        for (final (i, r) in rows.indexed) ...[
          if (i > 0) const SizedBox(height: _gap),
          r,
        ],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.tile, {this.small = false});

  final PhotoTile tile;
  final bool small;

  Color get _plain =>
      AppColors.dark ? AppColors.goldBg : const Color(0xFFFBE3AE);

  @override
  Widget build(BuildContext context) {
    final url = tile.url;
    final card = Semantics(
      button: tile.onTap != null,
      child: Material(
        color: _plain,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: tile.onTap,
          child: url == null
              ? _noPhoto()
              : Image.network(
                  url,
                  fit: BoxFit.cover,
                  cacheWidth: RecipeImage.fullCacheWidth,
                  gaplessPlayback: true,
                  errorBuilder: (_, _, _) => _noPhoto(),
                  frameBuilder: (context, child, frame, sync) => Stack(
                    fit: StackFit.expand,
                    children: [
                      fadeInPhoto(
                        context: context,
                        image: child,
                        frame: frame,
                        wasSynchronouslyLoaded: sync,
                        placeholder: ColoredBox(color: _plain),
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: [0.35, 1],
                            colors: [Color(0x001A0D06), Color(0xE61A0D06)],
                          ),
                        ),
                      ),
                      _text(Colors.white),
                    ],
                  ),
                ),
        ),
      ),
    );
    return EnterItem(
      child: tile.onTap == null
          ? card
          : PressScale(pressedScale: 0.97, child: card),
    );
  }

  Widget _noPhoto() => Stack(
    fit: StackFit.expand,
    children: [
      if (tile.drawing != null && !AppColors.sober)
        Align(
          alignment: AlignmentDirectional.topEnd,
          child: FractionallySizedBox(
            heightFactor: 0.56,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
              child: ExcludeSemantics(
                child: CatGlow(
                  child: Image.asset(
                    tile.drawing!,
                    cacheWidth: 300,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
        ),
      _text(AppColors.ink),
    ],
  );

  Widget _text(Color color) => Align(
    alignment: AlignmentDirectional.bottomStart,
    child: Padding(
      padding: EdgeInsets.all(small ? 12 : 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tile.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppFonts.serif(
              fontSize: small ? 15 : 19,
              height: 1.12,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              small ? tile.short ?? tile.caption : tile.caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.numeric(
                AppFonts.sans(fontSize: small ? 13 : 15, color: color),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
