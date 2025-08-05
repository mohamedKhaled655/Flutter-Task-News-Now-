
import 'package:flutter/material.dart';


class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.title, this.fontSize = 16, this.fontWeight=FontWeight.bold, this.color = Colors.black,
  });

  final String title;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}