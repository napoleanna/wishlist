import 'package:material_ui/material_ui.dart';
import 'package:wishlist/screens/wishlist_creation_screen/widgets/wishlist_header_avatar.dart';
import 'package:wishlist/screens/wishlist_creation_screen/widgets/wishlist_name_input.dart';
import 'package:wishlist/screens/wishlist_creation_screen/widgets/wishlist_image_picker.dart';

class WishlistFormBody extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController titleController;
  final String? selectedImage;
  final bool enableReservations;
  final bool isSaving;
  final ValueChanged<String> onTitleChanged;
  final ValueChanged<String> onImageSelected;
  final ValueChanged<bool> onReservationsChanged;
  final VoidCallback onSave;

  const WishlistFormBody({
    super.key,
    required this.formKey,
    required this.titleController,
    required this.selectedImage,
    required this.enableReservations,
    required this.isSaving,
    required this.onTitleChanged,
    required this.onImageSelected,
    required this.onReservationsChanged,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final customButtonColor = const Color(0xFF7C64D1);
    final cardColor = isDarkMode ? Colors.white.withValues(alpha: 0.05) : Colors.white;
    final customTextColor = isDarkMode ? Colors.white : const Color(0xFF140A37);

    return Form(
      key: formKey,
      child: Column(
        children: [
          // 1. Верхняя аватарка и заголовок
          WishlistHeaderAvatar(
            selectedImage: selectedImage,
            isDarkMode: isDarkMode,
          ),
          const SizedBox(height: 20),

          // 2. Поле ввода названия
          WishlistNameInput(
            titleController: titleController,
            onTitleChanged: onTitleChanged,
            isDarkMode: isDarkMode,
          ),
          const SizedBox(height: 16),

          // 3. Карусель выбора аватаров
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24),
              boxShadow: isDarkMode ? [] : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: WishlistImagePicker(
              selectedImage: selectedImage,
              onImageSelected: onImageSelected,
            ),
          ),
          const SizedBox(height: 16),

          // 4. Переключатель резерваций
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24),
              boxShadow: isDarkMode ? [] : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Enable Reservations',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: customTextColor)),
                      Text('See when someone has reserved a wish?',
                          style: TextStyle(
                              color: customTextColor, fontSize: 12)),
                    ],
                  ),
                ),
                Switch.adaptive(
                  value: enableReservations,
                  onChanged: onReservationsChanged,
                  activeTrackColor: customButtonColor,
                  activeThumbColor: Colors.white,
                  inactiveTrackColor: isDarkMode ? Colors.white12 : Colors.black12,
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // 5. Кнопка сохранения
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: onSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: customButtonColor,
                elevation: 2,
                shadowColor: customButtonColor.withValues(alpha: 0.4),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
              ),
              child: isSaving
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, color: Colors.white, size: 25),
                  SizedBox(width: 8),
                  Text('Create List',
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}