import 'package:material_ui/material_ui.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Welcome Back ✨',
          style: TextStyle(
            fontSize: 28,
            fontWeight:  FontWeight.bold,
            color: Color(0xFF392D75),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Log in to access your wishlists',
          style: TextStyle(
            fontSize: 15,
            color: Color(0xFF9373A7),
          ),
        ),

      ],
    );
  }
}
