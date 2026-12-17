import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String exTitle;
  
  const CustomAppbar({super.key, required this.exTitle});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        exTitle,
        style: const TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.3),
      ),
      centerTitle: true,
      foregroundColor: Colors.white,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFC2521F), Color(0xFFE8743B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
