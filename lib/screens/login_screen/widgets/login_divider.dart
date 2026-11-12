
import 'package:material_ui/material_ui.dart';

class LoginDivider extends StatelessWidget {
  const LoginDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: Divider(
            color: Color(0xFF9373A7),
            thickness: 0.5,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'OR',
            style: TextStyle(
              color: Color(0xFF9373A7),
              fontSize: 13,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: Color(0xFF9373A7),
            thickness: 0.5,
          ),
        ),
      ],
    );
  }
}
