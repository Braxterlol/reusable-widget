import 'package:flutter/material.dart';
import '../atoms/circular_icon.dart'; 
import '../atoms/custom_text.dart';   

class UserProfile extends StatelessWidget {
  final String userName;
  final IconData userIcon;
  final Color iconBackgroundColor;

  const UserProfile({
    Key? key,
    required this.userName,
    this.userIcon = Icons.person,
    this.iconBackgroundColor = Colors.teal,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularIcon(
          icon: userIcon,
          backgroundColor: iconBackgroundColor,
        ),
        const SizedBox(width: 12),
        CustomText(
          text: userName,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ],
    );
  }
}