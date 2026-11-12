import 'package:material_ui/material_ui.dart';
import 'package:wishlist/widgets/app_text_field.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(
          controller: emailController,
          label: 'Email',
          icon: Icons.email_outlined,
        ),
        const SizedBox(height: 15),
        AppTextField(
          controller: passwordController,
          label: 'Password',
          icon: Icons.lock_outline,
          obscureText: true,
        ),

      ],
    );
  }
}
