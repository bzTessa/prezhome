import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'theme/app_theme.dart';
import 'widgets/tactile_button.dart';
import 'services/native_google_sign_in.dart';
import 'utils/friendly_error.dart';
import 'l10n/l10n.dart';
import 'theme/soft_input_border.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.startInSignUp = false,
    this.onboardingProfileKind,
  });

  /// Abrir directamente en "Crear cuenta" (al terminar el cuestionario).
  final bool startInSignUp;

  /// Tipo de perfil calculado en el onboarding para confirmar continuidad.
  final String? onboardingProfileKind;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  late bool _isLoginMode = !widget.startInSignUp;

  /// Correo al que se acaba de mandar la confirmación: mientras tanto se
  /// enseña «Mira tu correo» en vez del formulario de entrar.
  String? _sentTo;
  bool _isLoading = false;
  bool _oauthLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitAuth() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      if (_isLoginMode) {
        await Supabase.instance.client.auth.signInWithPassword(
          email: email,
          password: password,
        );
      } else {
        final res = await Supabase.instance.client.auth.signUp(
          email: email,
          password: password,
          // El enlace del correo de confirmación abre la app con la sesión.
          emailRedirectTo: kIsWeb
              ? Uri.base.origin
              : 'com.prezhome.app://login-callback',
        );
        if (mounted) {
          final confirm = res.session == null;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                confirm
                    ? context.l.loginConfirmEmailSent
                    : context.l.loginAccountCreated,
              ),
              duration: Duration(seconds: confirm ? 8 : 4),
            ),
          );
          if (confirm) {
            setState(() {
              _isLoginMode = true;
              _sentTo = email;
            });
          }
        }
      }
      // Con sesión, PrezHomeApp lleva a la app al recibir el signedIn.
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.loginAuthError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWith(OAuthProvider provider, String name) async {
    setState(() => _oauthLoading = true);
    try {
      if (provider == OAuthProvider.google && nativeGoogleAvailable) {
        await signInWithNativeGoogle();
        return;
      }
      // Requiere tener el proveedor configurado en Supabase.
      await Supabase.instance.client.auth.signInWithOAuth(
        provider,
        // En móvil vuelve a la app por deep link; en web, a la página actual
        // (la Site URL de Supabase es el esquema de la app, no sirve en web).
        redirectTo: kIsWeb
            ? Uri.base.origin
            : 'com.prezhome.app://login-callback',
        // Chrome normal no devuelve el control a la app tras la redirección
        // (se queda cargando); la pestaña integrada sí.
        authScreenLaunchMode: LaunchMode.inAppBrowserView,
      );
      // El flujo continúa vía redirección; el AuthGate detecta la sesión.
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.loginProviderError(name))),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _oauthLoading = false);
    }
  }

  Future<void> _resetPassword() async {
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.loginResetNeedsEmail)));
      return;
    }
    try {
      await Supabase.instance.client.auth.resetPasswordForEmail(email);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.loginResetSent)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.loginResetError)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  InputDecoration _dec(String label, {Widget? suffixIcon}) => InputDecoration(
    labelText: label,
    labelStyle: AppTextStyles.bodyMuted,
    filled: true,
    fillColor: AppColors.card,
    suffixIcon: suffixIcon,
    enabledBorder: SoftInputBorder(
      borderRadius: AppRadius.mdRadius,
      borderSide: BorderSide(color: AppColors.cardEdge, width: 1),
    ),
    focusedBorder: SoftInputBorder(
      borderRadius: AppRadius.mdRadius,
      borderSide: BorderSide(color: AppColors.terracotta, width: 1.8),
    ),
    border: SoftInputBorder(
      borderRadius: AppRadius.mdRadius,
      borderSide: BorderSide(color: AppColors.cardEdge, width: 1),
    ),
  );

  Future<void> _resend(String email) async {
    try {
      await Supabase.instance.client.auth.resend(
        type: OtpType.signup,
        email: email,
        emailRedirectTo: kIsWeb
            ? Uri.base.origin
            : 'com.prezhome.app://login-callback',
      );
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l.loginEmailResent)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(friendlyError(e, context.l.loginAuthError))),
        );
      }
    }
  }

  /// Tras registrarse con correo: qué hacer ahora, sin un formulario de
  /// «Hola de nuevo» que parece que hay que volver a rellenar.
  Widget _checkEmail(String email) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    'assets/images/bienvenida_casa.png',
                    height: 180,
                    cacheHeight: 540,
                    fit: BoxFit.contain,
                    excludeFromSemantics: true,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    context.l.loginCheckEmailTitle,
                    textAlign: TextAlign.center,
                    style: AppFonts.serif(
                      fontSize: 32,
                      letterSpacing: -0.4,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    context.l.loginCheckEmailBody(email),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMuted.copyWith(height: 1.4),
                  ),
                  const SizedBox(height: 28),
                  FilledButton(
                    onPressed: () => setState(() => _sentTo = null),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(54),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(context.l.loginCheckEmailDone),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => _resend(email),
                    child: Text(context.l.loginEmailResend),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_sentTo case final sentTo?) return _checkEmail(sentTo);
    return Scaffold(
      backgroundColor: AppColors.cream,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 24,
                  right: 24,
                  top: 24,
                  bottom: 24 + MediaQuery.viewInsetsOf(context).bottom,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/bienvenida_casa.png',
                        height: 200,
                        cacheHeight: 600,
                        fit: BoxFit.contain,
                        semanticLabel: 'PrezHome',
                      ),
                      const SizedBox(height: 16),
                      if (widget.startInSignUp) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.sageBg,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: AppColors.sage.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                size: 16,
                                color: AppColors.sage,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                widget.onboardingProfileKind != null
                                    ? context.l.onbProfileName(
                                        widget.onboardingProfileKind!,
                                      )
                                    : context.l.onbProfileBadge,
                                style: AppTextStyles.label.copyWith(
                                  color: AppColors.sage,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      Text(
                        _isLoginMode
                            ? context.l.loginWelcomeBack
                            : context.l.loginCreateAccount,
                        textAlign: TextAlign.center,
                        style: AppFonts.serif(
                          fontSize: 32,
                          letterSpacing: -0.4,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        context.l.loginTagline,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMuted,
                      ),
                      const SizedBox(height: 28),

                      // Botón de Google
                      _OAuthButton(
                        label: context.l.loginContinueWith('Google'),
                        icon: Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF4285F4,
                            ).withValues(alpha: 0.10),
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            'G',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                              color: Color(0xFF4285F4),
                            ),
                          ),
                        ),
                        loading: _oauthLoading,
                        onPressed: _oauthLoading
                            ? null
                            : () => _signInWith(OAuthProvider.google, 'Google'),
                      ),
                      // App Store exige "Iniciar sesión con Apple" si hay Google.
                      if (!kIsWeb &&
                          defaultTargetPlatform == TargetPlatform.iOS) ...[
                        const SizedBox(height: 12),
                        _OAuthButton(
                          label: context.l.loginContinueWith('Apple'),
                          icon: const Icon(Icons.apple, size: 22),
                          loading: _oauthLoading,
                          onPressed: _oauthLoading
                              ? null
                              : () => _signInWith(OAuthProvider.apple, 'Apple'),
                        ),
                      ],
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          const Expanded(child: Divider()),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              context.l.loginOrEmail,
                              style: AppTextStyles.bodyMuted,
                            ),
                          ),
                          const Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 16),

                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: _dec(context.l.loginEmail),
                              validator: (value) {
                                if (value == null ||
                                    value.isEmpty ||
                                    !value.contains('@')) {
                                  return context.l.loginEmailInvalid;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: _dec(
                                context.l.loginPassword,
                                suffixIcon: IconButton(
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: AppColors.inkMuted,
                                  ),
                                  tooltip: _obscurePassword
                                      ? context.l.loginShowPassword
                                      : context.l.loginHidePassword,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.length < 6) {
                                  return context.l.loginPasswordShort;
                                }
                                return null;
                              },
                            ),
                            // Al crear la cuenta no hay contraseña que olvidar.
                            if (_isLoginMode)
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: _resetPassword,
                                  child: Text(
                                    context.l.loginForgot,
                                    style: AppTextStyles.labelMuted,
                                  ),
                                ),
                              ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: TactileButton(
                                label: _isLoading
                                    ? context.l.oneMoment
                                    : (_isLoginMode
                                          ? context.l.loginSignIn
                                          : context.l.loginSignUp),
                                onPressed: _isLoading ? null : _submitAuth,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () =>
                            setState(() => _isLoginMode = !_isLoginMode),
                        child: Text(
                          _isLoginMode
                              ? context.l.loginNoAccount
                              : context.l.loginHaveAccount,
                          style: TextStyle(
                            color: AppColors.terracottaText,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (Navigator.canPop(context))
              Positioned(
                top: 8,
                left: 8,
                child: IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                  tooltip: context.l.back,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OAuthButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final bool loading;
  final VoidCallback? onPressed;
  const _OAuthButton({
    required this.label,
    required this.icon,
    required this.loading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: AppElevation.level1,
      ),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: OutlinedButton.icon(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: AppColors.card,
            foregroundColor: AppColors.ink,
            side: BorderSide(color: AppColors.cardEdge),
            shape: const StadiumBorder(),
          ),
          icon: loading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : icon,
          label: Text(label, style: AppTextStyles.title),
        ),
      ),
    );
  }
}
