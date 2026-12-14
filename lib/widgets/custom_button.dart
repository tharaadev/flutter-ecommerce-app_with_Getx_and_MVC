import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.leadingIcon,
    this.trailingText,
    this.width,
    this.height = 54,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius = 56,
    this.textColor = Colors.white,
    this.iconColor,
    //11
    this.fontSize = 11,
    this.fontWeight = FontWeight.w900,
  });

  final String text;
  final VoidCallback? onPressed;

  /// Icon before the main text
  final IconData? leadingIcon;

  /// Text displayed on the right side
  final String? trailingText;

  final double? width;
  final double height;

  final Color? backgroundColor;
  final Color? borderColor;
  final double borderRadius;

  final Color textColor;
  final Color? iconColor;

  final double fontSize;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Theme.of(context).primaryColor,
          foregroundColor: textColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(
              color: borderColor ?? Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingIcon != null) ...[
              Icon(leadingIcon, color: iconColor ?? textColor, size: 20),
              const SizedBox(width: 8),
            ],

            Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: fontSize,
                fontWeight: fontWeight,
              ),
            ),

            if (trailingText != null) ...[
              const Spacer(),
              Text(
                trailingText!,
                style: TextStyle(
                  color: textColor,
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
