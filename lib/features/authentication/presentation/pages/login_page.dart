import 'package:education_hub_web_app/core/di/injection.dart';
import 'package:education_hub_web_app/features/authentication/data/models/login_response_model.dart';
import 'package:education_hub_web_app/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:education_hub_web_app/features/authentication/presentation/bloc/auth_event.dart';
import 'package:education_hub_web_app/features/authentication/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _phoneController = TextEditingController(text: '8000000000');
  final _passwordController = TextEditingController(text: '12345678');

  bool _obscurePassword = true;
  bool _rememberMe = true;
  bool _isLoading = false;

  static const Color primaryColor = Color(0xFF2563EB);
  static const Color navyColor = Color(0xFF0F172A);
  static const Color backgroundColor = Color(0xFFF8FAFC);

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext contextt) {
    return BlocProvider(
      create: (_) => Injection.createAuthBloc(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            LoginResponseModel result = state.loginResponse;

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Welcome ${result.user.fullName}'),

                backgroundColor: Colors.green,
              ),
            );

            // Temporary navigation.

            // Replace with role-based navigation when role data is available.

            context.go('/super-admin/dashboard');
          }

          if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),

                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          _isLoading = state is AuthLoading;
          return Scaffold(
            backgroundColor: backgroundColor,
            body: LayoutBuilder(
              builder: (context, constraints) {
                final isDesktop = constraints.maxWidth >= 900;

                if (isDesktop) {
                  return Row(
                    children: [
                      Expanded(flex: 5, child: _buildBrandSection()),
                      Expanded(flex: 4, child: _buildLoginSection(context)),
                    ],
                  );
                }

                return SafeArea(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: _buildLoginForm(context),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  // LEFT BRAND SECTION
  Widget _buildBrandSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(55),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E40AF), Color(0xFF2563EB), Color(0xFF1D4ED8)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.school_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'EducationHub',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const Spacer(),

          const Text(
            'Everything your school needs,'
            '\nall in one place.',
            style: TextStyle(
              fontSize: 39,
              height: 1.3,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            'Simplify school management, connect your community, '
            'and focus on what matters most — education.',
            style: TextStyle(
              fontSize: 16,
              height: 1.7,
              color: Colors.white.withOpacity(0.85),
            ),
          ),

          const SizedBox(height: 45),

          _featureItem(Icons.people_outline, 'Manage students and teachers'),
          const SizedBox(height: 20),
          _featureItem(
            Icons.account_balance_wallet_outlined,
            'Track fees and finances',
          ),
          const SizedBox(height: 20),
          _featureItem(Icons.analytics_outlined, 'Monitor school performance'),

          const Spacer(),

          Text(
            '© ${DateTime.now().year} EducationHub. All rights reserved.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _featureItem(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(width: 14),
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
      ],
    );
  }

  // RIGHT LOGIN SECTION
  Widget _buildLoginSection(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 30),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: _buildLoginForm(context),
          ),
        ),
      ),
    );
  }

  // LOGIN FORM
  Widget _buildLoginForm(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (MediaQuery.of(context).size.width < 900) ...[
            Center(
              child: Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.school_rounded,
                  size: 34,
                  color: primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 14),
            const Center(
              child: Text(
                'EducationHub',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: navyColor,
                ),
              ),
            ),
            const SizedBox(height: 35),
          ],

          const Text(
            'Welcome back!',
            style: TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.bold,
              color: navyColor,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Sign in to access your EducationHub account.',
            style: TextStyle(fontSize: 14, color: Color(0xFF64748B)),
          ),

          const SizedBox(height: 35),

          const Text(
            'Mobile Number',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: navyColor,
            ),
          ),

          const SizedBox(height: 9),

          TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            decoration:
                _inputDecoration(
                  hint: 'Enter your mobile number',
                  icon: Icons.phone_outlined,
                ).copyWith(
                  counterText: '',
                  prefixText: '+91  ',
                  prefixStyle: const TextStyle(
                    color: navyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your mobile number';
              }

              if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(value.trim())) {
                return 'Enter a valid 10-digit mobile number';
              }

              return null;
            },
          ),

          const SizedBox(height: 22),

          const Text(
            'Password',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: navyColor,
            ),
          ),

          const SizedBox(height: 9),

          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration:
                _inputDecoration(
                  hint: 'Enter your password',
                  icon: Icons.lock_outline,
                ).copyWith(
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }

              if (value.length < 6) {
                return 'Password must contain at least 6 characters';
              }

              return null;
            },
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              SizedBox(
                height: 24,
                width: 24,
                child: Checkbox(
                  value: _rememberMe,
                  activeColor: primaryColor,
                  onChanged: (value) {
                    setState(() {
                      _rememberMe = value ?? false;
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Remember me',
                style: TextStyle(fontSize: 13, color: Color(0xFF475569)),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Forgot password screen coming soon.'),
                    ),
                  );
                },
                child: const Text(
                  'Forgot password?',
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _isLoading
                  ? null
                  : () {
                      // if (!_formKey.currentState!.validate()) {
                      //   return;
                      // }

                      context.read<AuthBloc>().add(
                        LoginRequested(
                          phone: '+91${_phoneController.text.trim()}',
                          password: _passwordController.text,
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Sign In',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.arrow_forward_rounded, size: 19),
                      ],
                    ),
            ),
          ),

          const SizedBox(height: 28),

          const Center(
            child: Text(
              'Secure access to your school workspace',
              style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
      prefixIcon: Icon(icon, color: const Color(0xFF64748B), size: 20),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: primaryColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red),
      ),
    );
  }
}
