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

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginController = TextEditingController();
  final _passController = TextEditingController();
  final _loginFocus = FocusNode();
  final _passFocus = FocusNode();

  bool _obscurePassword = true;
  bool _autoValidate = false;
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    // Check if already authenticated on entry
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (ref.read(authStateNotifierProvider).isAuthenticated) {
        _navigateToDashboard();
      }
    });
  }

  @override
  void dispose() {
    _loginController.dispose();
    _passController.dispose();
    _loginFocus.dispose();
    _passFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateNotifierProvider);

    // Listen for auth errors
    ref.listen<AuthState>(authStateNotifierProvider, (previous, next) {
      if (next.hasError && mounted) {
        _showErrorSnackbar(context, next.errorMessage!);
      }
      // Also handle external authentication (like background session refresh)
      if (next.isAuthenticated && !(_isNavigating)) {
        _navigateToDashboard();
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

  Widget _buildBrand(BuildContext context) {
    return Column(
      children: [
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
              _buildFieldLabel(context, 'Mobile Number or Username'),
              const SizedBox(height: 6),
              _buildLoginField(context),
              const SizedBox(height: 16),
              _buildFieldLabel(context, 'Password'),
              const SizedBox(height: 6),
              _buildPasswordField(context),
              const SizedBox(height: 24),
              _buildSubmitButton(context, authState),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(BuildContext context, String text) {
    return Text(
      text,
      style: AppTextStyles.label.copyWith(color: AppColors.textLabel(context)),
    );
  }

  Widget _buildLoginField(BuildContext context) {
    return TextFormField(
      controller: _loginController,
      focusNode: _loginFocus,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      autofillHints: const [
        AutofillHints.username,
        AutofillHints.telephoneNumber,
      ],
      style: AppTextStyles.infoValue.copyWith(
        color: AppColors.textPrimary(context),
      ),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9a-zA-Z@._+-]')),
      ],
      onFieldSubmitted: (_) => _passFocus.requestFocus(),
      validator: _validateLogin,
      decoration: _fieldDecoration(
        context,
        hint: 'Enter mobile number or username',
        prefixIcon: Icons.person_outline_rounded,
      ),
    );
  }

  Widget _buildPasswordField(BuildContext context) {
    return TextFormField(
      controller: _passController,
      focusNode: _passFocus,
      obscureText: _obscurePassword,
      autocorrect: false,
      textInputAction: TextInputAction.done,
      autofillHints: const [AutofillHints.password],
      style: AppTextStyles.infoValue.copyWith(
        color: AppColors.textPrimary(context),
      ),
      onFieldSubmitted: (_) => _handleLogin(),
      validator: Validators.password,
      decoration: _fieldDecoration(
        context,
        hint: 'Enter password',
        prefixIcon: Icons.lock_outline_rounded,
        suffix: IconButton(
          icon: Icon(
            _obscurePassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            size: 20,
            color: AppColors.textLabel(context),
          ),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context, AuthState authState) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: authState.isLoading ? null : _handleLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.primary.withOpacity(0.5),
          disabledForegroundColor: Colors.white70,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: authState.isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                'Sign In',
                style: AppTextStyles.subheading.copyWith(
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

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

  InputDecoration _fieldDecoration(
    BuildContext context, {
    required String hint,
    required IconData prefixIcon,
    Widget? suffix,
  }) {
    final borderRadius = BorderRadius.circular(12);
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.label.copyWith(
        color: AppColors.textMuted(context),
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: Icon(
        prefixIcon,
        size: 20,
        color: AppColors.textLabel(context),
      ),
      suffixIcon: suffix,
      filled: true,
      fillColor: AppColors.background(context),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.border(context)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.border(context)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: Color(0xFFDC2626)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: Color(0xFFDC2626), width: 1.5),
      ),
      errorStyle: AppTextStyles.warningCritical.copyWith(height: 1.4),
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
      await ref
          .read(authStateNotifierProvider.notifier)
          .login(_loginController.text.trim(), _passController.text);
      // Navigation is handled by the state listener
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
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  String? _validateLogin(String? value) {
    final input = (value ?? '').trim();
    if (input.isEmpty) return 'Mobile number or username is required';
    final isNumeric = RegExp(r'^\d+$').hasMatch(input);
    if (isNumeric && input.replaceAll(RegExp(r'\D'), '').length < 10)
      return 'Please enter a valid 10-digit mobile number';
    return null;
  }

  void _navigateToDashboard() {
    if (!mounted || _isNavigating) return;
    _isNavigating = true;
    LoggerService.info('LoginScreen: Navigating to Dashboard');
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRouter.dashboard, (_) => false);
  }
}
