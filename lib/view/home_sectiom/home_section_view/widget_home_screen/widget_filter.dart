import 'package:flutter/material.dart';
import 'package:http_task/core/constant/app_style.dart';

class Filter extends StatelessWidget {
  const Filter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: const Row(
                children: [
                  Text('FILTER & SORT', style: AppTextStyle.labelBlack18),
                  SizedBox(width: 13),
                  Icon(Icons.tune, size: 22),
                ],
              ),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: () {},
            icon: Icon(Icons.grid_view_rounded, size: 23, color: Colors.black),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: () => {},
            icon: Icon(
              Icons.view_agenda_outlined,
              size: 23,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
