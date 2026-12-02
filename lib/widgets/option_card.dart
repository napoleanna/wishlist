import 'package:material_ui/material_ui.dart';

class OptionCard extends StatelessWidget {
  final Gradient gradient;
  final String imagePath;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final double imageOpacity;
  final double imageRight;
  final double imageBottom;

  const OptionCard({
    super.key,
    required this.gradient,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.imageOpacity = 0.9,
    this.imageRight = -20,
    this.imageBottom = -20,
  });

  @override
  Widget build(BuildContext context) {
    const double cardHeight = 180;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: cardHeight,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: gradient.colors.last.withValues(alpha: 0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: imageRight,
              bottom: imageBottom,
              child: Opacity(
                opacity: imageOpacity,
                child: Image.asset(
                  imagePath,
                  height: cardHeight + 40,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.55,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
