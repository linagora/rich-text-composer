import 'package:flutter/material.dart';
import 'package:rich_text_composer/views/commons/rich_text_colors.dart';

import '../../models/types.dart';

class ListHeaderStyle extends StatelessWidget {
  const ListHeaderStyle({
    Key? key,
    required this.itemSelected,
  }) : super(key: key);
  final Function(HeaderStyleType) itemSelected;

  @override
  Widget build(BuildContext context) {
    final colors = RichTextColors.of(context);
    return ListView.builder(
      itemCount: HeaderStyleType.values.length,
      shrinkWrap: true,
      primary: false,
      padding: const EdgeInsetsDirectional.all(24),
      itemBuilder: (_, index) {
        final item = HeaderStyleType.values[index];
        return Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () => itemSelected.call(item),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: _buildItemDropdown(colors, item),
            )
          ),
        );
      },
    );
  }

  Widget _buildItemDropdown(RichTextColors colors, HeaderStyleType headerStyle) {
    switch (headerStyle) {
      case HeaderStyleType.blockquote:
        return Container(
            decoration: BoxDecoration(
                border: BorderDirectional(
                    start: BorderSide(
                        color: colors.blockQuote,
                        width: 5.0))),
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: _buildHeaderStyle(
                colors,
                headerStyle.styleName,
                headerStyle.textSize,
                headerStyle.fontWeight));
      case HeaderStyleType.code:
        return Container(
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(4)),
                border: Border.all(
                    color: colors.codeBorder,
                    width: 1.0),
                color: colors.codeBackground),
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8),
            child: _buildHeaderStyle(
                colors,
                headerStyle.styleName,
                headerStyle.textSize,
                headerStyle.fontWeight));
      default:
        return _buildHeaderStyle(
            colors,
            headerStyle.styleName,
            headerStyle.textSize,
            headerStyle.fontWeight);
    }
  }

  Widget _buildHeaderStyle(RichTextColors colors, String name, double size, FontWeight fontWeight) {
    return Text(name,
        style: TextStyle(
            fontSize: size,
            fontWeight: fontWeight,
            color: colors.text ?? Colors.black),
        maxLines: 1,
        softWrap: true,
        overflow: TextOverflow.ellipsis);
  }
}
