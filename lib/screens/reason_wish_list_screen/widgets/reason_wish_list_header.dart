import 'package:material_ui/material_ui.dart';

enum WishlistMenuAction {
  editName,
  editPhoto,
  selectWishes,
  editVisibility,
  deleteWishlist,
}

class ReasonWishListHeader extends StatelessWidget {
  final String title;
  final int wishCount;
  final bool isPublic;
  final VoidCallback onEditName;
  final VoidCallback onEditPhoto;
  final VoidCallback onSelectWishes;
  final VoidCallback onEditVisibility;
  final VoidCallback onDelete;

  const ReasonWishListHeader({
    super.key,
    required this.title,
    required this.wishCount,
    required this.isPublic,
    required this.onEditName,
    required this.onEditPhoto,
    required this.onSelectWishes,
    required this.onEditVisibility,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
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
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF604580),
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$wishCount ${wishCount == 1 ? 'wish' : 'wishes'}',
                  style: const TextStyle(
                    color: Color(0xFF9A82B8),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          _buildMoreMenuButton(context),
        ],
      ),
    );
  }

  Widget _buildMoreMenuButton(BuildContext context) {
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
      child: PopupMenuButton<WishlistMenuAction>(
        padding: EdgeInsets.zero,
        icon: const Icon(
          Icons.more_horiz,
          size: 22,
          color: Color(0xFF76539F),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        onSelected: (action) {
          switch (action) {
            case WishlistMenuAction.editName:
              onEditName();
              break;
            case WishlistMenuAction.editPhoto:
              onEditPhoto();
              break;
            case WishlistMenuAction.selectWishes:
              onSelectWishes();
              break;
            case WishlistMenuAction.editVisibility:
              onEditVisibility();
              break;
            case WishlistMenuAction.deleteWishlist:
              onDelete();
              break;
          }
        },
        itemBuilder: (context) => [
          const PopupMenuItem(
            value: WishlistMenuAction.editName,
            child: Row(
              children: [
                Icon(Icons.edit_outlined, size: 20, color: Color(0xFF76539F)),
                SizedBox(width: 10),
                Text('Edit name'),
              ],
            ),
          ),
          const PopupMenuItem(
            value: WishlistMenuAction.editPhoto,
            child: Row(
              children: [
                Icon(Icons.image_outlined, size: 20, color: Color(0xFF76539F)),
                SizedBox(width: 10),
                Text('Edit photo'),
              ],
            ),
          ),
          const PopupMenuItem(
            value: WishlistMenuAction.selectWishes,
            child: Row(
              children: [
                Icon(Icons.checklist_rounded,
                    size: 20, color: Color(0xFF76539F)),
                SizedBox(width: 10),
                Text('Select wishes'),
              ],
            ),
          ),
          PopupMenuItem(
            value: WishlistMenuAction.editVisibility,
            child: Row(
              children: [
                Icon(
                  isPublic ? Icons.public : Icons.lock_outline,
                  size: 20,
                  color: const Color(0xFF76539F),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Visibility: ${isPublic ? 'Public' : 'Private'}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const PopupMenuItem(
            value: WishlistMenuAction.deleteWishlist,
            child: Row(
              children: [
                Icon(Icons.delete_outline, size: 20, color: Colors.redAccent),
                SizedBox(width: 10),
                Text('Delete wishlist',
                    style: TextStyle(color: Colors.redAccent)),
              ],
            ),
          ),
        ],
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
            color: const Color(0xFF8E6BBE).withValues(alpha: 0.10),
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