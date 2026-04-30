import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/navigation/app_router.dart';
import '../../../../core/utils/validators.dart';
import '../../../../services/logger_service.dart';
import '../providers/auth_state_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  final _loginFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _obscurePassword = true;
  bool _autoValidate = false;

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    _loginFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authState = ref.watch(authStateNotifierProvider);

    ref.listen<AuthState>(authStateNotifierProvider, (previous, next) {
      if (next.isAuthenticated && mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil(AppRouter.dashboard, (_) => false);
      }

      if (next.hasError) {
        _showErrorSnackBar(next.errorMessage!);
      }
    });

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B1220), Color(0xFF102542), Color(0xFF1A3B66)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -60,
              right: -40,
              child: _buildGlowOrb(const Color(0xFF41B9FF), 180),
            ),
            Positioned(
              bottom: -70,
              left: -20,
              child: _buildGlowOrb(const Color(0xFF82D9FF), 200),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 680;
                  final cardWidth = isWide ? 520.0 : constraints.maxWidth;

                  return Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: cardWidth),
                        child: _buildGlassCard(theme, authState),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassCard(ThemeData theme, AuthState authState) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.20),
            blurRadius: 30,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
        child: Form(
          key: _formKey,
          autovalidateMode: _autoValidate ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(theme),
                const SizedBox(height: 28),
                _buildLoginField(),
                const SizedBox(height: 16),
                _buildPasswordField(),
                const SizedBox(height: 22),
                _buildSignInButton(authState),
                const SizedBox(height: 10),
                _buildHelpText(theme),
                const SizedBox(height: 20),
                _buildFooter(theme),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlowOrb(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withOpacity(0.45), color.withOpacity(0.04), Colors.transparent],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Column(
      children: [
        Container(
          width: 74,
          height: 74,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF38A3FF), Color(0xFF0D69D8)]),
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF38A3FF).withOpacity(0.45),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: const Icon(Icons.shield_rounded, color: Colors.white, size: 36),
        ),
        const SizedBox(height: 20),
        Text(
          'Welcome Back',
          style: theme.textTheme.headlineSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          '${AppConstants.appName} Admin Panel',
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white.withOpacity(0.82)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginField() {
    return TextFormField(
      controller: _loginController,
      focusNode: _loginFocusNode,
      keyboardType: TextInputType.phone,
      autofillHints: const [AutofillHints.username, AutofillHints.telephoneNumber],
      textInputAction: TextInputAction.next,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9a-zA-Z@._+-]')),
      ],
      onFieldSubmitted: (_) => _passwordFocusNode.requestFocus(),
      style: const TextStyle(color: Colors.white),
      validator: _validateLoginField,
      decoration: _inputDecoration(
        label: 'Mobile Number or Username',
        hint: 'Enter login',
        icon: Icons.person_outline_rounded,
      ),
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      focusNode: _passwordFocusNode,
      obscureText: _obscurePassword,
      autocorrect: false,
      autofillHints: const [AutofillHints.password],
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (_) => _handleLogin(),
      style: const TextStyle(color: Colors.white),
      validator: Validators.password,
      decoration: _inputDecoration(
        label: 'Password',
        hint: 'Enter password',
        icon: Icons.lock_outline_rounded,
      ).copyWith(
        suffixIcon: IconButton(
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
          icon: Icon(
            _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            color: Colors.white.withOpacity(0.86),
          ),
        ),
      ),
    );
  }

  Widget _buildSignInButton(AuthState authState) {
    return SizedBox(
      height: 54,
      child: ElevatedButton(
        onPressed: authState.isLoading ? null : _handleLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF28B6F6),
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFF28B6F6).withOpacity(0.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: authState.isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
              )
            : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Sign In Securely',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded, size: 20),
                ],
              ),
      ),
    );
  }

  Widget _buildHelpText(ThemeData theme) {
    return Text(
      'Use your registered mobile number and password to continue.',
      textAlign: TextAlign.center,
      style: theme.textTheme.bodySmall?.copyWith(color: Colors.white.withOpacity(0.80)),
    );
  }

  Widget _buildFooter(ThemeData theme) {
    return Column(
      children: [
        Text(
          'Version ${AppConstants.appVersion}',
          style: theme.textTheme.bodySmall?.copyWith(color: Colors.white.withOpacity(0.60)),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          '© 2026 ${AppConstants.appName}',
          style: theme.textTheme.bodySmall?.copyWith(color: Colors.white.withOpacity(0.60)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Future<void> _handleLogin() async {
    ref.read(authStateNotifierProvider.notifier).clearError();

    if (!_formKey.currentState!.validate()) {
      setState(() => _autoValidate = true);
      return;
    }

    FocusScope.of(context).unfocus();

    try {
      LoggerService.logUserAction('Login Attempt', {
        'login': _loginController.text.trim(),
      });

      await ref.read(authStateNotifierProvider.notifier).login(
        _loginController.text.trim(),
        _passwordController.text,
      );

      LoggerService.logUserAction('Login Success');
    } catch (e) {
      LoggerService.error('Login failed in UI', e);
    }
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFFD14343),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: TextStyle(color: Colors.white.withOpacity(0.85)),
      hintStyle: TextStyle(color: Colors.white.withOpacity(0.58)),
      prefixIcon: Icon(icon, color: Colors.white.withOpacity(0.86)),
      filled: true,
      fillColor: Colors.white.withOpacity(0.12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.16)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF7FCCFF), width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFFF8080), width: 1.3),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFFF8080), width: 1.3),
      ),
    );
  }

  String? _validateLoginField(String? value) {
    final input = value?.trim() ?? '';
    if (input.isEmpty) return 'Mobile number or username is required';

    final digitsOnly = input.replaceAll(RegExp(r'[^\d]'), '');
    final looksNumeric = RegExp(r'^\d+$').hasMatch(input);
    if (looksNumeric && digitsOnly.length < 10) {
      return 'Please enter a valid mobile number';
    }
    return null;
  }
}
