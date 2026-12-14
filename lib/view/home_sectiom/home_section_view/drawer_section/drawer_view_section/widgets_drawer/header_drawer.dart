import 'package:flutter/material.dart';
import 'package:http_task/view/home_sectiom/home_section_view/drawer_section/drawer_modle/get_user_modle.dart';

class DrawerHeaderItem extends StatelessWidget {
  const DrawerHeaderItem({required this.user});
  final GetUserModle user;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const SizedBox(height: 40),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: const Icon(Icons.close, color: Colors.white, size: 26),
        ),
        const SizedBox(height: 35),
        Row(
          children: [
            const CircleAvatar(
              radius: 31,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          user.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.edit_outlined, color: Colors.white, size: 18),
                    ],
                  ),

                  SizedBox(height: 5),

                  Text(
                    'jr.varat@gmail.com',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            // Close
          ],
        ),
      ],
    );
  }
}
