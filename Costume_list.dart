import 'package:flutter/material.dart';

class CostumeList extends StatelessWidget {
  const CostumeList({super.key, required this.title,required this.icon});
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon , size: 30,),
      title: Padding(padding: const EdgeInsets.only(left: 15),
      child: Text(title ,style: TextStyle(fontWeight: FontWeight.w300),),),
      trailing: Icon(Icons.arrow_forward_ios),
    );
  }
}
