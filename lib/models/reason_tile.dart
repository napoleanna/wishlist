import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class ReasonTile extends StatefulWidget {
  final String reason;
  final String imagePath;
  final VoidCallback onTap;

  const ReasonTile({
    super.key,
    required this.reason,
    required this.imagePath,
    required this.onTap,
  });

  @override
  State<ReasonTile> createState() => _ReasonTileState();
}

class _ReasonTileState extends State<ReasonTile> with SingleTickerProviderStateMixin{
  double _scale = 1.0;

  void _onTapDown( TapDownDetails details) {
    setState(() {
      _scale = 0.94;
    });
  }

  void _onTapUp(TapUpDetails details) {
    setState(() {
      _scale = 1.0;
    });
    widget.onTap();
  }

  void _onTapCancel() {
    setState(() {
      _scale = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final textColor = isDark ? Colors.white : const Color(0xFF23153C);

    final pillColor = isDark
        ? const Color(0xFF2A2438).withValues(alpha: 0.90)
        : Colors.white.withValues(alpha: 0.92);

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
      child: Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        elevation: isDark ? 2 : 5,
        shadowColor: isDark
            ? Colors.black.withValues(alpha: 0.45)
            : const Color(0xFF7B61B8).withValues(alpha: 0.16),
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  widget.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: isDark ? Colors.white10 : const Color(0xFFEAE5F7),
                    child: const Icon(
                      Icons.card_giftcard,
                      size: 44,
                      color: Color(0xFF76539F),
                    ),
                 ),
                ),
              ),
          ),
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: pillColor,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  widget.reason,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
        ],
       ),
      ),
      ),
    );
  }


}