import 'package:material_ui/material_ui.dart';

class WishlistNameInput extends StatelessWidget {
  final TextEditingController titleController;
  final ValueChanged<String> onTitleChanged;
  final bool isDarkMode;

  const WishlistNameInput({
    super.key,
    required this.titleController,
    required this.onTitleChanged,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final customTextColor = isDarkMode ? Colors.white : const Color(0xFF140A37);
    final secondaryTextColor = isDarkMode ? Colors.white60 : Colors.black54;
    final cardColor = isDarkMode ? Colors.white.withValues(alpha: 0.05) : Colors.white;

    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Wish list Name',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: customTextColor,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: titleController,
            maxLength: 22,
            textCapitalization: TextCapitalization.sentences,
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
            decoration: InputDecoration(
              hintText: 'e.g. New Year 2026, My wishes',
              hintStyle: TextStyle(
                color: secondaryTextColor.withValues(alpha: 0.6),
              ),
              filled: true,
              fillColor: isDarkMode
                  ? Colors.white10
                  : Colors.purple.shade50.withValues(alpha: 0.5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 16,
              ),
            ),
            onChanged: onTitleChanged,
            validator: (value) =>
            value == null || value.trim().isEmpty
                ? 'Please enter a name'
                : null,
          ),
        ],
      ),
    );
  }
}