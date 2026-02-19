import 'package:flutter/material.dart';

class ProfileInfoText extends StatelessWidget {
  final String placeholder;
  final String text;
  final bool showDivider;
  final bool isAccent;

  const ProfileInfoText({
    super.key,
    required this.placeholder,
    required this.text,
    this.showDivider = true,
    this.isAccent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(placeholder, style: TextStyle(fontSize: 12)),
        Text(text, style: TextStyle(color: isAccent ? Colors.blue[600] : null)),
        if (showDivider) Divider(color: Colors.grey[200]),
      ],
    );
  }
}
