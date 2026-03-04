import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const AppButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          side: const BorderSide(color: Colors.black87, width: 1),
        ),
        onPressed: onTap,
        child: Text(
          text,
          style: const TextStyle(letterSpacing: 1.2, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}