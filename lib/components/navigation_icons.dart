import 'package:flutter/material.dart';

class CustomNavigationIcon extends StatelessWidget {
  final IconData icons;
  final double iconsSize;
  final Color iconsColor;
  final VoidCallback? onTap;
  final bool isSelected;

  const CustomNavigationIcon({
    super.key,
    required this.icons,
    this.onTap,
    this.iconsSize = 30,
    this.iconsColor = Colors.white,
    this.isSelected = false
    ,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icons, size: iconsSize, color: iconsColor),
          SizedBox(height: 3),
          Container(
            height: 3,
            width: 50,
            color: isSelected ? Colors.white : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
