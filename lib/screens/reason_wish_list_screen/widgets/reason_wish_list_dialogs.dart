import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wishlist/firebase_data/firestore_service.dart';
import 'package:wishlist/models/wish_list.dart';
import 'package:wishlist/screens/reason_wish_list_screen/widgets/visibility_dialog.dart';
import 'package:wishlist/screens/wishlist_creation_screen/widgets/wishlist_image_picker.dart';

class ReasonWishListDialogs {
  static Future<void> showEditNameDialog({
    required BuildContext context,
    required FirestoreService firestoreService,
    required String userId,
    required String listId,
    required String currentTitle,
    required String? currentImage,
    required bool isMounted,
    required void Function(String newTitle) onUpdated,
  }) async {
    final controller = TextEditingController(text: currentTitle);

    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Wishlist Name'),
        content: TextField(
          controller: controller,
          maxLength: 22,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText: 'Enter new name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final newTitle = controller.text.trim();
              if (newTitle.isEmpty) return;

              Navigator.pop(dialogContext);
              try {
                final updatedWishlist = Wishlist(
                  id: listId,
                  userId: userId,
                  title: newTitle,
                  image: currentImage,
                );

                await firestoreService.updateWishlist(
                  userId,
                  listId,
                  updatedWishlist,
                );

                if (isMounted) {
                  onUpdated(newTitle);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Wishlist updated')),
                  );
                }
              } catch (e) {
                if (isMounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  static Future<void> showEditPhotoDialog({
    required BuildContext context,
    required FirestoreService firestoreService,
    required String userId,
    required String listId,
    required String currentTitle,
    required String? currentImage,
    required bool isMounted,
    required void Function(String newImage) onUpdated,
  }) async {
    String selectedImage = currentImage ?? 'assets/images/present.png';

    await showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Edit Wishlist Photo'),
            content: SizedBox(
              height: 76,
              width: 280,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: WishlistImagePicker.images.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final imgPath = WishlistImagePicker.images[index];
                  final isSelected = selectedImage == imgPath;
                  return GestureDetector(
                    onTap: () => setDialogState(() => selectedImage = imgPath),
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF76539F)
                              : Colors.transparent,
                          width: 3,
                        ),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          imgPath,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                          const Icon(Icons.card_giftcard),
                        ),
                      ),
                    ),
                  );
                },
              ),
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
                    final updatedWishlist = Wishlist(
                      id: listId,
                      userId: userId,
                      title: currentTitle,
                      image: selectedImage,
                    );

                    await firestoreService.updateWishlist(
                      userId,
                      listId,
                      updatedWishlist,
                    );

                    if (isMounted) {
                      onUpdated(selectedImage);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Wishlist updated')),
                      );
                    }
                  } catch (e) {
                    if (isMounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error: $e')),
                      );
                    }
                  }
                },
                child: const Text('Save'),
              ),
            ],
          );
        },
      ),
    );
  }

  static Future<void> showEditVisibilityDialog({
    required BuildContext context,
    required FirestoreService firestoreService,
    required String userId,
    required String listId,
    required String currentTitle,
    required String? currentImage,
    required bool currentIsPublic,
    required List<String> currentAllowedUserIds,
    required bool isMounted,
    required void Function(bool newIsPublic, List<String> newAllowedUserIds)
    onUpdated,
  }) async {
    await showDialog(
      context: context,
      builder: (_) => WishlistVisibilityDialog(
        firestoreService: firestoreService,
        userId: userId,
        listId: listId,
        currentTitle: currentTitle,
        currentImage: currentImage,
        currentIsPublic: currentIsPublic,
        currentAllowedUserIds: currentAllowedUserIds,
        isMounted: isMounted,
        onUpdated: onUpdated,
      ),
    );
  }

  static Future<void> showDeleteWishlistDialog({
    required BuildContext context,
    required FirestoreService firestoreService,
    required String userId,
    required String listId,
    required String currentTitle,
  }) async {
    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Wishlist'),
        content: Text(
          'Are you sure you want to delete "$currentTitle" and all its contents?',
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
                await firestoreService.deleteWishlist(userId, listId);
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Wishlist deleted')),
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
}

