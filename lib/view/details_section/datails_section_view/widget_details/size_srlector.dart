import 'package:flutter/material.dart';

class SizeSelector extends StatelessWidget {
  final String selectedSize;
  final ValueChanged<String> onChanged;

  const SizeSelector({
    super.key,
    required this.selectedSize,
    required this.onChanged,
  });

  static const purple = Color(0xFF6337E8);
  static const paleBlue = Color(0xFFF1F4FC);

  @override
  Widget build(BuildContext context) {
    const sizes = ['S', 'M', 'L', 'XL', 'XXL'];

    return Row(
      children: sizes.map((size) {
        final selected = selectedSize == size;

        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: GestureDetector(
            onTap: () => onChanged(size),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: selected ? purple : paleBlue,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Text(
                      size,
                      style: TextStyle(
                        fontSize: 13,
                        color: selected ? Colors.white : Colors.black87,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ),

                  if (selected)
                    const Positioned(
                      top: 3,
                      right: 4,
                      child: Icon(Icons.check, size: 15, color: Colors.white),
                    ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
