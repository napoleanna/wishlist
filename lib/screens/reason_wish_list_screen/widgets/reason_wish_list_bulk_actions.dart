import 'package:material_ui/material_ui.dart';
import 'package:wishlist/firebase_data/firestore_service.dart';
import 'package:wishlist/models/wish.dart';
import 'package:wishlist/models/wish_list.dart';

class ReasonWishListBulkActions {
  static Future<void> confirmBulkDelete({
    required BuildContext context,
    required FirestoreService firestoreService,
    required String userId,
    required List<Wish> selectedWishes,
    required VoidCallback onCompleted,
  }) async {
    final count = selectedWishes.length;
    if (count == 0) return;

    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Wishes'),
        content: Text(
          'Are you sure you want to delete $count ${count == 1 ? 'wish' : 'wishes'}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              try {
                for (final wish in selectedWishes) {
                  await firestoreService.deleteWish(userId, wish.id);
                }
                if (context.mounted) {
                  onCompleted();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Deleted $count ${count == 1 ? 'wish' : 'wishes'}',
                      ),
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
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

  static Future<void> showMoveWishesSheet({
    required BuildContext context,
    required FirestoreService firestoreService,
    required String userId,
    required String currentListId,
    required List<Wish> selectedWishes,
    required VoidCallback onCompleted,
  }) async {
    if (selectedWishes.isEmpty) return;

    await showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Move ${selectedWishes.length} ${selectedWishes.length == 1 ? 'wish' : 'wishes'} to:',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF604580),
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFEEE5FF),
                    child: Icon(Icons.add, color: Color(0xFF76539F)),
                  ),
                  title: const Text(
                    'Create new wishlist',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    await _createNewWishlistAndMove(
                      context: context,
                      firestoreService: firestoreService,
                      userId: userId,
                      selectedWishes: selectedWishes,
                      onCompleted: onCompleted,
                    );
                  },
                ),
                const Divider(),
                Flexible(
                  child: StreamBuilder<List<Wishlist>>(
                    stream: firestoreService.getWishlistsByUser(userId),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }

                      final targets = (snapshot.data ?? [])
                          .where((w) => w.id != currentListId)
                          .toList();

                      if (targets.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            'No other wishlists yet',
                            style: TextStyle(color: Color(0xFF8E79A8)),
                          ),
                        );
                      }

                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: targets.length,
                        itemBuilder: (context, index) {
                          final target = targets[index];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: const Color(0xFFF0EEFF),
                              backgroundImage: (target.image != null &&
                                  target.image!.isNotEmpty)
                                  ? AssetImage(target.image!)
                                  : null,
                              child: (target.image == null ||
                                  target.image!.isEmpty)
                                  ? const Icon(
                                Icons.card_giftcard,
                                color: Color(0xFF76539F),
                              )
                                  : null,
                            ),
                            title: Text(target.title),
                            onTap: () async {
                              Navigator.pop(sheetContext);
                              await _moveWishesToList(
                                context: context,
                                firestoreService: firestoreService,
                                userId: userId,
                                targetListId: target.id,
                                targetListTitle: target.title,
                                selectedWishes: selectedWishes,
                                onCompleted: onCompleted,
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<void> _createNewWishlistAndMove({
    required BuildContext context,
    required FirestoreService firestoreService,
    required String userId,
    required List<Wish> selectedWishes,
    required VoidCallback onCompleted,
  }) async {
    final controller = TextEditingController();

    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('New Wishlist'),
        content: TextField(
          controller: controller,
          maxLength: 22,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText: 'Enter wishlist name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final title = controller.text.trim();
              if (title.isEmpty) return;

              Navigator.pop(dialogContext);
              try {
                final newWishlist = Wishlist(
                  id: '',
                  userId: userId,
                  title: title,
                  image: 'assets/images/present.png',
                );
                final createdId =
                await firestoreService.addWishlist(newWishlist);

                if (context.mounted) {
                  await _moveWishesToList(
                    context: context,
                    firestoreService: firestoreService,
                    userId: userId,
                    targetListId: createdId,
                    targetListTitle: title,
                    selectedWishes: selectedWishes,
                    onCompleted: onCompleted,
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            child: const Text('Create & Move'),
          ),
        ],
      ),
    );
  }

  static Future<void> _moveWishesToList({
    required BuildContext context,
    required FirestoreService firestoreService,
    required String userId,
    required String targetListId,
    required String targetListTitle,
    required List<Wish> selectedWishes,
    required VoidCallback onCompleted,
  }) async {
    try {
      for (final wish in selectedWishes) {
        final updatedWish = wish.copyWith(listId: targetListId);
        await firestoreService.updateWish(userId, wish.id, updatedWish);
      }

      if (context.mounted) {
        onCompleted();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Moved ${selectedWishes.length} ${selectedWishes.length == 1
                  ? 'wish' : 'wishes'} to "$targetListTitle"',
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }
}