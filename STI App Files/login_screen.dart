import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/navigation/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../services/logger_service.dart';
import '../providers/auth_state_provider.dart';

/// Login Screen
///
/// Design: Light surface, clean card, single primary CTA.
/// No gradients, no glow, no glassmorphism.
/// Follows AppColors + AppTextStyles system throughout.
/// Dark mode fully supported via AppColors context accessors.

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey         = GlobalKey<FormState>();
  final _loginController = TextEditingController();
  final _passController  = TextEditingController();
  final _loginFocus      = FocusNode();
  final _passFocus       = FocusNode();

  bool _obscurePassword = true;
  bool _autoValidate    = false;

  @override
  void dispose() {
    _loginController.dispose();
    _passController.dispose();
    _loginFocus.dispose();
    _passFocus.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Build
  // ─────────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateNotifierProvider);

    // Listen for auth state changes
    ref.listen<AuthState>(authStateNotifierProvider, (_, next) {
      if (next.isAuthenticated && mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil(
          AppRouter.dashboard,
          (_) => false,
        );
      }
      if (next.hasError && mounted) {
        _showErrorSnackbar(context, next.errorMessage!);
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildBrand(context),
                  const SizedBox(height: 32),
                  _buildCard(context, authState),
                  const SizedBox(height: 24),
                  _buildFooter(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Brand block — logo + app name + role label
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildBrand(BuildContext context) {
    return Column(
      children: [
        // Logo mark — flat, single color, no gradient
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.construction_rounded,
            color: Colors.white,
            size: 30,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          AppConstants.appName,
          style: AppTextStyles.heading.copyWith(
            color: AppColors.textPrimary(context),
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 4),

        Text(
          'Admin Panel',
          style: AppTextStyles.label.copyWith(
            color: AppColors.textLabel(context),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Login card — all form fields + submit button
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildCard(BuildContext context, AuthState authState) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Form(
        key: _formKey,
        autovalidateMode: _autoValidate
            ? AutovalidateMode.onUserInteraction
            : AutovalidateMode.disabled,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sign in to your account', style: AppTextStyles.subheading),
              const SizedBox(height: 4),
              Text(
                'Enter your registered mobile number and password.',
                style: AppTextStyles.description.copyWith(
                  color: AppColors.textLabel(context),
                ),
              ),

              const SizedBox(height: 24),

              // Mobile / username field
              _buildFieldLabel(context, 'Mobile Number or Username'),
              const SizedBox(height: 6),
              _buildLoginField(context),

              const SizedBox(height: 16),

              // Password field
              _buildFieldLabel(context, 'Password'),
              const SizedBox(height: 6),
              _buildPasswordField(context),

              const SizedBox(height: 24),

              // Submit button
              _buildSubmitButton(context, authState),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Field label — uses AppTextStyles.label
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildFieldLabel(BuildContext context, String text) {
    return Text(
      text,
      style: AppTextStyles.label.copyWith(
        color: AppColors.textLabel(context),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Login field
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildLoginField(BuildContext context) {
    return TextFormField(
      controller:       _loginController,
      focusNode:        _loginFocus,
      keyboardType:     TextInputType.phone,
      textInputAction:  TextInputAction.next,
      autofillHints:    const [AutofillHints.username, AutofillHints.telephoneNumber],
      style:            AppTextStyles.infoValue.copyWith(
                          color: AppColors.textPrimary(context),
                        ),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9a-zA-Z@._+-]')),
      ],
      onFieldSubmitted: (_) => _passFocus.requestFocus(),
      validator:        _validateLogin,
      decoration:       _fieldDecoration(
                          context,
                          hint:    'Enter mobile number or username',
                          prefixIcon: Icons.person_outline_rounded,
                        ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Password field
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildPasswordField(BuildContext context) {
    return TextFormField(
      controller:      _passController,
      focusNode:       _passFocus,
      obscureText:     _obscurePassword,
      autocorrect:     false,
      textInputAction: TextInputAction.done,
      autofillHints:   const [AutofillHints.password],
      style:           AppTextStyles.infoValue.copyWith(
                         color: AppColors.textPrimary(context),
                       ),
      onFieldSubmitted: (_) => _handleLogin(),
      validator:        Validators.password,
      decoration:       _fieldDecoration(
                          context,
                          hint:       'Enter password',
                          prefixIcon: Icons.lock_outline_rounded,
                          suffix: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 20,
                              color: AppColors.textLabel(context),
                            ),
                            onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                          ),
                        ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Submit button — full width, single CTA
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildSubmitButton(BuildContext context, AuthState authState) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: authState.isLoading ? null : _handleLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor:         AppColors.primary,
          foregroundColor:         Colors.white,
          disabledBackgroundColor: AppColors.primary.withOpacity(0.5),
          disabledForegroundColor: Colors.white70,
          elevation:               0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: authState.isLoading
            ? const SizedBox(
                width:  20,
                height: 20,
                child:  CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                'Sign In',
                style: AppTextStyles.subheading.copyWith(
                  fontSize: 15,
                  color:    Colors.white,
                ),
              ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Footer — version + copyright
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildFooter(BuildContext context) {
    return Column(
      children: [
        Text(
          'v${AppConstants.appVersion}',
          style: AppTextStyles.metadata.copyWith(
            color: AppColors.textMuted(context),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '© ${DateTime.now().year} ${AppConstants.appName}',
          style: AppTextStyles.metadata.copyWith(
            color: AppColors.textMuted(context),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Shared InputDecoration — consistent across both fields
  // ─────────────────────────────────────────────────────────────────────────

  InputDecoration _fieldDecoration(
    BuildContext context, {
    required String hint,
    required IconData prefixIcon,
    Widget? suffix,
  }) {
    final borderRadius = BorderRadius.circular(12);
    final borderColor  = AppColors.border(context);
    final focusColor   = AppColors.primary;
    final errorColor   = const Color(0xFFDC2626);

    return InputDecoration(
      hintText:  hint,
      hintStyle: AppTextStyles.label.copyWith(
        color: AppColors.textMuted(context),
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: Icon(
        prefixIcon,
        size:  20,
        color: AppColors.textLabel(context),
      ),
      suffixIcon:      suffix,
      filled:          true,
      fillColor:       AppColors.background(context),
      contentPadding:  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      // Default border
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide:   BorderSide(color: borderColor),
      ),
      // Enabled (idle)
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide:   BorderSide(color: borderColor),
      ),
      // Focused
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide:   BorderSide(color: focusColor, width: 1.5),
      ),
      // Error
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide:   BorderSide(color: errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide:   BorderSide(color: errorColor, width: 1.5),
      ),
      // Error text style
      errorStyle: AppTextStyles.warningCritical.copyWith(height: 1.4),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Actions
  // ─────────────────────────────────────────────────────────────────────────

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
        _passController.text,
      );
    } catch (e) {
      LoggerService.error('Login failed in UI', e);
    }
  }

  void _showErrorSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: AppTextStyles.description.copyWith(color: Colors.white),
        ),
        backgroundColor: const Color(0xFFDC2626),
        behavior:        SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  String? _validateLogin(String? value) {
    final input = (value ?? '').trim();
    if (input.isEmpty) return 'Mobile number or username is required';

    final isNumeric = RegExp(r'^\d+$').hasMatch(input);
    if (isNumeric && input.replaceAll(RegExp(r'\D'), '').length < 10) {
      return 'Please enter a valid 10-digit mobile number';
    }
    return null;
  }
}
