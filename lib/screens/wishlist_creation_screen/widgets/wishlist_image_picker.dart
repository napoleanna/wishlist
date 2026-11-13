import 'package:material_ui/material_ui.dart';

class WishlistImagePicker extends StatelessWidget {
  final String? selectedImage;
  final ValueChanged<String> onImageSelected;

  const WishlistImagePicker({
    super.key,
    required this.selectedImage,
    required this.onImageSelected,
  });

  static const List<String> images = [
    'assets/gift_reasons/birthday.webp',
    'assets/gift_reasons/new_year.webp',
    'assets/gift_reasons/womens_day.webp',
    'assets/gift_reasons/christmas.webp',
    'assets/gift_reasons/wedding.webp',
    'assets/gift_reasons/valentine_day.webp',
    'assets/gift_reasons/other_occasion.webp',
    'assets/gift_reasons/just_because.webp',
    'assets/images/gift_box_screensaver.png',
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final customTextColor = isDarkMode ? Colors.white : const Color(0xFF140A37);
    final secondaryTextColor = isDarkMode ? Colors.white60 : Colors.black54;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'List Avatar',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: customTextColor,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 12),


        SizedBox(
          height: 70,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final image = images[index];
              final isSelected = selectedImage == image;

              return GestureDetector(
                onTap: () => onImageSelected(image),
                child: Container(
                  width: 60,
                  height: 60,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF8E74A4)
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: ClipOval(
                          child: Image.asset(
                            image,
                            fit: BoxFit.cover,
                            width: 50,
                            height: 50,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.card_giftcard, size: 24),
                          ),
                        ),
                      ),

                      if (isSelected)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Color(0xFF8E74A4),
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(2),
                            child: const Icon(
                              Icons.check,
                              size: 12,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),


        Center(
          child: Text(
            'Scroll and select an avatar for your list',
            style: TextStyle(
              color: secondaryTextColor.withValues(alpha: 0.7),
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
