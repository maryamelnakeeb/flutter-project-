import 'package:flutter/material.dart';
import 'Costume_list.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});
  static List<Map<String, dynamic>> items = [
    {'title': 'Favourites', 'icon': Icons.favorite_border},
    {'title': 'Downloads', 'icon': Icons.download},
    {'title': 'Languoge', 'icon': Icons.language},
    {'title': 'Location', 'icon': Icons.location_on},
    {'title': 'Subscribtion', 'icon': Icons.subscript},
    {'title': 'Display', 'icon': Icons.display_settings},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              CostumeList(
                title: items[index]['title'],
                icon: items[index]['icon'],
              ),
              index == 1|| index==5?Divider(thickness: 3,):SizedBox()
            ],
          );
        },
      ),
    );
  }
}
