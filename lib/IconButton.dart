import 'package:flutter/material.dart';

class AppIconsButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback onPressed;

  const AppIconsButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        fixedSize: Size(50, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      ),
      onPressed: onPressed,
      icon: icon,
    );
  }
}
