import 'package:material_ui/material_ui.dart';
import 'package:wishlist/data/gift_reasons.dart';
import 'package:wishlist/firebase_data/firestore_service.dart';
import 'package:wishlist/models/reason_tile.dart';
import 'package:wishlist/models/wish_list.dart';
import 'package:wishlist/screens/reason_wish_list_screen/reason_wish_list_screen.dart';
import 'package:wishlist/screens/wish_creation_screen/wish_creation_screen.dart';
import 'package:wishlist/widgets/empty_state_widget.dart';

class MyWishesList extends StatefulWidget {
  const MyWishesList({
    super.key,
    required this.filteredWishlistsStream,
    required this.currentUserId,
  });

  final String currentUserId;
  final Stream<List<Wishlist>> filteredWishlistsStream;

  @override
  State<MyWishesList> createState() => _MyWishesListState();
}

class _MyWishesListState extends State<MyWishesList>
    with AutomaticKeepAliveClientMixin {

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return StreamBuilder<List<Wishlist>>(
      stream: widget.filteredWishlistsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        List<Wishlist> activeLists = snapshot.data ?? [];
        if (activeLists.isEmpty) return _buildEmptyState();

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 120),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: activeLists.length,
          itemBuilder: (context, index) {
            final wishlist = activeLists[index];
            final String displayImage = (
                wishlist.image != null && wishlist.image!.isNotEmpty)
                ? wishlist.image!
                : (GiftReasonHelper.reasonImages[wishlist.title] ??
                'assets/images/gift_box_screensaver.png');
            return GestureDetector(
              onLongPress: () => _showDeleteWishlistDialog(context, wishlist),
              child: ReasonTile(
                reason: wishlist.title,
                imagePath: displayImage,
                onTap: () => _navigateToReasonScreen(wishlist),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return EmptyStateWidget(
      title: 'No active wish lists.',
      icon: Icons.filter_list_off,
      actionLabel: 'Create your first wish',
      onActionPressed: () => _openCreateWish(context, widget.currentUserId),
    );
  }

  void _navigateToReasonScreen(Wishlist list) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReasonWishListScreen(
          listId: list.id,
          title: list.title,
          userId: widget.currentUserId,
        ),
      ),
    );
  }

  void _openCreateWish(BuildContext context, String userId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => WishCreationScreen(userId: userId)),
    );
  }

  void _showDeleteWishlistDialog(BuildContext context, Wishlist wishlist) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Wishlist'),
        content: Text('Are you sure you want to delete "${wishlist.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                await FirestoreService().deleteWishlist(widget.currentUserId, wishlist.id);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Wishlist deleted successfully')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to delete: $e')),
                  );
                }
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
