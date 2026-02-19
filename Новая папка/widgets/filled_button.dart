import 'package:flutter/material.dart';

class MyFilledButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const MyFilledButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonal(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.all(24),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        textStyle: TextStyle(fontSize: 16),
      ),
      child: Text(text),
    );
  }
}
