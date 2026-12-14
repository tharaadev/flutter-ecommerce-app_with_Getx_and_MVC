import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color background;
  final Color iconColor;
  final double iconSize;

  const RoundButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.background,
    this.iconColor = Colors.black,
    this.iconSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 50,
          height: 50,
          child: Icon(icon, color: iconColor, size: iconSize),
        ),
      ),
    );
  }
}
