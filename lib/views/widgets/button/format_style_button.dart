
import 'package:flutter/material.dart';
import 'package:rich_text_composer/views/commons/rich_text_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

typedef OnFormatStyleButtonTapAction = Function();

class FormatStyleButton extends StatelessWidget {

  final OnFormatStyleButtonTapAction? onTapAction;
  final String iconAsset;
  final bool isSelected;
  final Color? iconColor;
  final String? packageName;

  const FormatStyleButton({
    super.key,
    required this.iconAsset,
    this.onTapAction,
    this.isSelected = false,
    this.iconColor,
    this.packageName,
  });

  @override
  Widget build(BuildContext context) {
    final colors = RichTextColors.of(context);
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTapAction,
        child: Container(
          color: isSelected
            ? colors.selectedBackground
            : Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
          height: double.infinity,
          child: LimitedBox(
            maxWidth: 28,
            maxHeight: 28,
            child: SvgPicture.asset(
              iconAsset,
              colorFilter: ColorFilter.mode(
                isSelected
                  ? colors.selectedIcon
                  : iconColor ?? colors.icon,
                BlendMode.srcIn
              ),
              package: packageName,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}