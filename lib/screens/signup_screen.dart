import 'package:flutter/material.dart';
import 'package:singnup_login_ui/screens/login_screen.dart';
import 'package:singnup_login_ui/themes/App_color.dart';
import 'package:singnup_login_ui/widgets/app_logo.dart';
import 'package:singnup_login_ui/widgets/auth_footer.dart';
import 'package:singnup_login_ui/widgets/auth_fouter.dart';
import 'package:singnup_login_ui/widgets/auth_scaffold.dart';
import 'package:singnup_login_ui/widgets/gradient_button.dart';
import 'package:singnup_login_ui/widgets/or_divider.dart';
import 'package:singnup_login_ui/widgets/social_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _backToLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 130),
          const Center(child: AppLogo()),
          const Spacer(flex: 5),
          const Text(
            'Create an Account',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColor.textWhite,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'To create an account provide details, verify email,\nlast set a password.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColor.textMuted,
              fontSize: 15,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: SocialButton(
                  label: 'Google',
                  icon: Image.asset(
                    'assets/images/google.png',
                    height: 20,
                    width: 20,
                  ),
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: SocialButton(
                  label: 'Apple',
                  icon: const Icon(
                    Icons.apple,
                    color: AppColor.textWhite,
                    size: 22,
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const OrDivider(),
          const SizedBox(height: 20),
          AppTextField(
            controller: _nameController,
            hintText: 'Name',
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 14),
          AppTextField(
            controller: _emailController,
            hintText: 'Email',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 14),
          AppTextField(
            controller: _passwordController,
            hintText: 'Password',
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.done,
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: AppColor.textMuted,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),
          ),
          const SizedBox(height: 20),
          GradientButton(label: 'Continue', onpressed: () {}),
          const SizedBox(height: 24),
          Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(color: AppColor.textMuted, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: _backToLogin,
                    child: const Text(
                      'Log in',
                      style: TextStyle(
                        color: AppColor.textWhite,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(flex: 4),
          const Center(child: AuthFooter()),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}