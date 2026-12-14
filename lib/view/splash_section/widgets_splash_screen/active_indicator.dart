import 'package:flutter/material.dart';

class ActiveIndicator extends StatelessWidget {
  const ActiveIndicator();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 5,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
