import 'package:material_ui/material_ui.dart';
import 'package:wishlist/services/auth_service.dart';
import 'package:wishlist/screens/home_screen/home_screen.dart';
import 'package:wishlist/screens/register_screen/register_screen.dart';
import 'package:wishlist/screens/login_screen/widgets/login_header.dart';
import 'package:wishlist/screens/login_screen/widgets/login_form.dart';
import 'package:wishlist/screens/login_screen/widgets/gradient_button.dart';
import 'package:wishlist/screens/login_screen/widgets/social_login_button.dart';
import 'package:wishlist/screens/login_screen/widgets/login_divider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> signInWithEmail() async {
    if (isLoading) return;

    if (emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      _showError('Email and password must not be empty');
      return;
    }

    setState(() => isLoading = true);

    try {
      await _authService.signInWithEmail(
          email: emailController.text,
          password: passwordController.text,
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );
    } catch (e) {
      _showError('Login error: $e');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> signInWithGoogle() async {
    if (isLoading) return;

    setState(() => isLoading = true);

    try {
      final result = await _authService.signInWithGoogle();

      if (result == null) return;

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );
    } catch (e) {
      _showError('Google sign in error: $e');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFC9C6FF),
              Color(0xFFE0DFFF),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const LoginHeader(),
                    const SizedBox(height: 35),
                    LoginForm(
                        emailController: emailController,
                        passwordController: passwordController,
                    ),
                    const SizedBox(height: 25),

                    GradientButton(
                        text: 'Login',
                        onTap: signInWithEmail,
                        isLoading: isLoading,
                    ),
                    const SizedBox(height: 25),
                    const LoginDivider(),
                    const SizedBox(height: 25),
                    SocialLoginButton(
                      text: 'Continue with Apple',
                      icon: Icons.apple,
                      iconColor: Colors.white,
                      backgroundColor: Colors.black,
                      textColor: Colors.white,
                      onTap: () {
                        // Apple Sign-In
                      },
                      isLoading: isLoading,
                    ),
                    const SizedBox(height: 12),

                    SocialLoginButton(
                      text: 'Continue with Google',
                      customImage: Image.network(
                        'https://developers.google.com/identity/images/g-logo.png',
                        height: 22,
                        width: 22,
                        errorBuilder: (context, error, stackTrace) => const Icon(
                          Icons.g_mobiledata,
                          size: 28,
                          color: Colors.blue,
                        ),
                      ),
                      backgroundColor: Colors.white,
                      textColor: Colors.black87,
                      onTap: signInWithGoogle,
                      isLoading: isLoading,
                    ),

                    const SizedBox(height: 20),

                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const RegisterScreen()),
                      ),
                      child: const Text(
                        'Registration',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF723EB7),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}