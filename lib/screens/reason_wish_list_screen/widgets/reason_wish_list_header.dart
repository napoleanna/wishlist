import 'package:material_ui/material_ui.dart';

class ReasonWishListHeader extends StatelessWidget {
  final String title;
  final int wishCount;
  final VoidCallback onDelete;

  const ReasonWishListHeader({
    super.key,
    required this.title,
    required this.wishCount,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        12,
        16,
        8,
      ),
      child: Row(
        children: [
          _buildBackButton(context),

          Expanded(
            child: Column(
              children: [
                Text(
                  'Wishes for $title',
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: const TextStyle(
                    color: Color(0xFF604580),
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$wishCount '
                      '${wishCount == 1 ? 'wish' : 'wishes'}',
                  style: const TextStyle(
                    color: Color(0xFF9A82B8),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          _buildDeleteButton(context),

        ],
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.65),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8E6BBE).withValues(alpha: 0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        icon: const Icon(
          Icons.delete_outline,
          size: 20,
          color: Colors.redAccent,
        ),
        onPressed: onDelete,
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.65),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8E6BBE)
                .withValues(alpha: 0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new,
          size: 20,
        ),
        color: const Color(0xFF76539F),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}