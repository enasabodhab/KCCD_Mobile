
import 'package:flutter/material.dart';

Widget drawerItem({
  required IconData icon,
  required String title,
  VoidCallback? onTap,
  bool isLoading = false,
}) {
  return ListTile(
    leading: isLoading
        ? CircularProgressIndicator(color: Colors.white)
        : Icon(icon, color: Colors.white),
    title: Text(

      title,
      style: TextStyle(color: Colors.white,fontSize: 15),
    ),
    onTap: isLoading ? null : onTap,
  );
}