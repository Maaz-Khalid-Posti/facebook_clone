import 'package:flutter/material.dart';

class CustomStatus extends StatelessWidget {
  final double height;
  final double width;
  final String profileImage;
  final String backgroudImage;
  final BorderRadius borderRadius;
  final bool isStory;
  final String profileName;

  const CustomStatus({
    super.key,
    required this.backgroudImage,
    this.height = 230,
    this.width = 125,
    required this.profileImage,
    this.borderRadius = const BorderRadius.all(Radius.circular(18)),
    this.isStory = true,
    required this.profileName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        image: DecorationImage(image: NetworkImage(backgroudImage),fit: BoxFit.cover),
        
        borderRadius: borderRadius,
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.blue, width: 4),
            ),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(profileImage),
            ),
          ),
          Text(
            profileName,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
