
import 'package:flutter/material.dart';
import 'package:rich_text_composer/views/commons/rich_text_colors.dart';

class CustomVerticalDivider extends StatelessWidget {

  const CustomVerticalDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, color: RichTextColors.of(context).border);
  }
}