import 'package:material_ui/material_ui.dart';

class WishlistHeaderAvatar extends StatelessWidget {
  final String? selectedImage;
  final bool isDarkMode;

  const WishlistHeaderAvatar({
    super.key,
    required this.selectedImage,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final customTextColor = isDarkMode ? Colors.white : const Color(0xFF140A37);

    return Column(
      children: [
        const SizedBox(height: 0),
        Center(
          child: Container(
            height: 110,
            width: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF8A7FE4).withValues(
                      alpha: isDarkMode ? 0.25 : 0.4),
                  blurRadius: 20,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                selectedImage ?? 'assets/images/gift_box_screensaver.png',
                fit: BoxFit.cover,
                width: 110,
                height: 110,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.card_giftcard,
                  size: 55,
                  color: Color(0xFF6d66b1),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            'Create wish list',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: customTextColor,
            ),
          ),
        ),
      ],
    );
  }
}