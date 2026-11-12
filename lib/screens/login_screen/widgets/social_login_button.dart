import 'package:material_ui/material_ui.dart';


class SocialLoginButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Widget? customIcon;
  final Widget? customImage;
  final Color? iconColor;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onTap;
  final bool isLoading;

  const SocialLoginButton({
    super.key,
    required this.text,
    this.icon,
    this.customIcon,
    this.customImage,
    this.iconColor,
    required this.backgroundColor,
    required this.textColor,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
          onPressed: isLoading ? null : onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            elevation: 0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(26),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (customImage != null) ...[
                customImage!,
                const SizedBox(width: 12),
            ] else if (customIcon != null) ...[
              customIcon!,
              const SizedBox(width: 12),
            ] else if (icon != null) ...[
              Icon(icon!, color: iconColor, size: 24),
              const SizedBox(width: 12),
            ],
            Expanded(
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
            ),
            ],
          ),
      ),
    );
  }
}