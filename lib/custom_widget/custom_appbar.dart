import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String exTitle;
  
  const CustomAppbar({super.key, required this.exTitle});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(exTitle),
      backgroundColor: Colors.orange,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}