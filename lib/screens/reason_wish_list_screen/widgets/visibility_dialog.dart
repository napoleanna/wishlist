import 'package:material_ui/material_ui.dart';
import 'package:wishlist/firebase_data/firestore_service.dart';
import 'package:wishlist/models/wish_list.dart';
import 'package:wishlist/screens/reason_wish_list_screen/widgets/visibility_friends_checklist.dart';

class WishlistVisibilityDialog extends StatefulWidget {
  final FirestoreService firestoreService;
  final String userId;
  final String listId;
  final String currentTitle;
  final String? currentImage;
  final bool currentIsPublic;
  final List<String> currentAllowedUserIds;
  final bool isMounted;
  final void Function(bool newIsPublic, List<String> newAllowedUserIds)
  onUpdated;

  const WishlistVisibilityDialog({
    super.key,
    required this.firestoreService,
    required this.userId,
    required this.listId,
    required this.currentTitle,
    required this.currentImage,
    required this.currentIsPublic,
    required this.currentAllowedUserIds,
    required this.isMounted,
    required this.onUpdated,
  });

  @override
  State<WishlistVisibilityDialog> createState() =>
      _WishlistVisibilityDialogState();
}

class _WishlistVisibilityDialogState extends State<WishlistVisibilityDialog> {
  late bool _isPublic;
  late List<String> _allowedIds;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _isPublic = widget.currentIsPublic;
    _allowedIds = List<String>.from(widget.currentAllowedUserIds);
  }

  Future<void> _save() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    final finalAllowedIds = _isPublic ? const <String>[] : _allowedIds;
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final updatedWishlist = Wishlist(
        id: widget.listId,
        userId: widget.userId,
        title: widget.currentTitle,
        image: widget.currentImage,
        isPublic: _isPublic,
        allowedUserIds: finalAllowedIds,
      );

      await widget.firestoreService.updateWishlist(
        widget.userId,
        widget.listId,
        updatedWishlist,
      );

      navigator.pop();
      if (widget.isMounted) {
        widget.onUpdated(_isPublic, finalAllowedIds);
        messenger.showSnackBar(
          const SnackBar(content: Text('Visibility updated')),
        );
      }
    } catch (e) {
      if (mounted) setState(() => _isSaving = false);
      if (widget.isMounted) {
        messenger.showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const accentColor = Color(0xFF76539F);

    return Dialog(
      backgroundColor: colorScheme.surfaceContainerHigh,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: _isSaving ? null : () => Navigator.of(context).pop(),
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      Icons.close,
                      size: 22,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              Text(
                'Wishlist Visibility',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Choose who can view this wishlist',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _VisibilitySegmentButton(
                        label: 'Public',
                        icon: Icons.language,
                        selected: _isPublic,
                        activeFill: colorScheme.secondaryContainer,
                        activeColor: colorScheme.onSecondaryContainer,
                        inactiveColor: colorScheme.onSurfaceVariant,
                        onTap: () => setState(() {
                          _isPublic = true;
                          _allowedIds = [];
                        }),
                      ),
                    ),
                    Expanded(
                      child: _VisibilitySegmentButton(
                        label: 'Private',
                        icon: Icons.lock_outline,
                        selected: !_isPublic,
                        activeFill: colorScheme.secondaryContainer,
                        activeColor: colorScheme.onSecondaryContainer,
                        inactiveColor: colorScheme.onSurfaceVariant,
                        onTap: () => setState(() => _isPublic = false),
                      ),
                    ),
                  ],
                ),
              ),
              if (!_isPublic) ...[
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Select friends who can view:',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                VisibilityFriendsChecklist(
                  selectedIds: _allowedIds,
                  accentColor: accentColor,
                  onChanged: (updated) => setState(() => _allowedIds = updated),
                ),
              ],
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed:
                      _isSaving ? null : () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        foregroundColor: accentColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isSaving ? null : _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentColor,
                        foregroundColor: colorScheme.onPrimary,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26),
                        ),
                      ),
                      child: _isSaving
                          ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: colorScheme.onPrimary,
                        ),
                      )
                          : const Text(
                        'Save',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VisibilitySegmentButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final Color activeFill;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  const _VisibilitySegmentButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.activeFill,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
        decoration: BoxDecoration(
          color: selected ? activeFill : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? activeColor : inactiveColor,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected ? activeColor : inactiveColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}