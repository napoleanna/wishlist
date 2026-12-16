import 'package:material_ui/material_ui.dart';
import 'package:wishlist/screens/wish_creation_screen/widgets/private_friends_selector.dart';
import 'package:wishlist/screens/wishlist_creation_screen/widgets/wishlist_header_avatar.dart';
import 'package:wishlist/screens/wishlist_creation_screen/widgets/wishlist_name_input.dart';
import 'package:wishlist/screens/wishlist_creation_screen/widgets/wishlist_image_picker.dart';

class WishlistFormBody extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController titleController;
  final String? selectedImage;
  final bool enableReservations;
  final bool isPublic;
  final List<String> allowedUserIds;
  final bool isSaving;
  final ValueChanged<String> onImageSelected;
  final ValueChanged<bool> onReservationsChanged;
  final ValueChanged<bool> onVisibilityChanged;
  final ValueChanged<List<String>> onAllowedUsersChanged;
  final VoidCallback onSave;

  const WishlistFormBody({
    super.key,
    required this.formKey,
    required this.titleController,
    required this.selectedImage,
    required this.enableReservations,
    required this.isPublic,
    required this.allowedUserIds,
    required this.isSaving,
    required this.onImageSelected,
    required this.onReservationsChanged,
    required this.onVisibilityChanged,
    required this.onAllowedUsersChanged,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final customButtonColor = const Color(0xFF7C64D1);
    final cardColor = isDarkMode ? Colors.white.withValues(alpha: 0.05)
        : Colors.white;
    final customTextColor = isDarkMode ? Colors.white : const Color(0xFF140A37);

    return Form(
      key: formKey,
      child: Column(
        children: [
          WishlistHeaderAvatar(
            selectedImage: selectedImage,
            isDarkMode: isDarkMode,
          ),
          const SizedBox(height: 20),
          WishlistNameInput(
            titleController: titleController,
            isDarkMode: isDarkMode,
          ),
          const SizedBox(height: 16),
          _buildCard(
            cardColor: cardColor,
            isDarkMode: isDarkMode,
            child: WishlistImagePicker(
              selectedImage: selectedImage,
              onImageSelected: onImageSelected,
            ),
          ),
          const SizedBox(height: 16),
          _buildCard(
            cardColor: cardColor,
            isDarkMode: isDarkMode,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Enable Reservations',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: customTextColor,
                        ),
                      ),
                      Text(
                        'See when someone has reserved a wish?',
                        style: TextStyle(
                          color: customTextColor,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch.adaptive(
                  value: enableReservations,
                  onChanged: onReservationsChanged,
                  activeTrackColor: customButtonColor,
                  activeThumbColor: Colors.white,
                  inactiveTrackColor:
                  isDarkMode ? Colors.white12 : Colors.black12,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildCard(
            cardColor: cardColor,
            isDarkMode: isDarkMode,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Visibility',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: customTextColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isPublic
                      ? 'Visible to all your friends'
                      : 'Visible only to selected friends',
                  style: TextStyle(
                    color: customTextColor.withValues(alpha: 0.7),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _VisibilityChoiceChip(
                        label: 'Public',
                        icon: Icons.public,
                        selected: isPublic,
                        accentColor: customButtonColor,
                        textColor: customTextColor,
                        onTap: () => onVisibilityChanged(true),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _VisibilityChoiceChip(
                        label: 'Private',
                        icon: Icons.lock_outline,
                        selected: !isPublic,
                        accentColor: customButtonColor,
                        textColor: customTextColor,
                        onTap: () => onVisibilityChanged(false),
                      ),
                    ),
                  ],
                ),
                if (!isPublic) ...[
                  const SizedBox(height: 16),
                  PrivateFriendsSelector(
                    selectedIds: allowedUserIds,
                    accentColor: customButtonColor,
                    textColor: customTextColor,
                    onChanged: onAllowedUsersChanged,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: isSaving ? null : onSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: customButtonColor,
                disabledBackgroundColor: customButtonColor.withValues(alpha: 0.75),
                elevation: 2,
                shadowColor: customButtonColor.withValues(alpha: 0.4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: isSaving
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, color: Colors.white, size: 25),
                  SizedBox(width: 8),
                  Text(
                    'Create List',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required Color cardColor,
    required bool isDarkMode,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: isDarkMode
            ? []
            : [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _VisibilityChoiceChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final Color accentColor;
  final Color textColor;
  final VoidCallback onTap;

  const _VisibilityChoiceChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.accentColor,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        decoration: BoxDecoration(
          color:
          selected ? accentColor.withValues(alpha: 0.16) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? accentColor : textColor.withValues(alpha: 0.2),
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? accentColor : textColor.withValues(alpha: 0.7),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: selected ? accentColor : textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}