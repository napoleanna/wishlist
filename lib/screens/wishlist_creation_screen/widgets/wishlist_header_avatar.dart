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
    final imagePath = selectedImage ?? 'assets/images/present.png';
    final isDefault3DPresent = imagePath == 'assets/images/present.png';

    return Column(
      children: [
        const SizedBox(height: 0),
        Center(
          child: SizedBox(
            height: 124,
            width: 124,
            child: Stack(
              alignment: Alignment.center,
              children: [

                Container(
                  height: 94,
                  width: 94,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF8A7FE4).withValues(
                          alpha: isDarkMode ? 0.30 : 0.42,
                        ),
                        blurRadius: 32,
                        spreadRadius: 6,
                      ),
                    ],
                  ),
                ),


                if (isDefault3DPresent)
                  Transform.translate(
                    offset: const Offset(0, -3),
                    child: Image.asset(
                      imagePath,
                      height: 118,
                      width: 118,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.card_giftcard,
                        size: 56,
                        color: Color(0xFF6d66b1),
                      ),
                    ),
                  )
                else
                  ClipOval(
                    child: SizedBox(
                      width: 106,
                      height: 106,
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Icon(
                          Icons.card_giftcard,
                          size: 52,
                          color: Color(0xFF6d66b1),
                        ),
                      ),
                    ),
                  ),
              ],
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