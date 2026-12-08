import 'package:flutter/material.dart';
import 'package:rich_text_composer/views/commons/colors.dart';

/// Colours of the formatting panels: the fixed light palette, or the app's
/// colour scheme when the app runs a dark theme.
@immutable
class RichTextColors {
  const RichTextColors._({
    required this.surface,
    required this.text,
    required this.icon,
    required this.selectedIcon,
    required this.toolbarIcon,
    required this.border,
    required this.selectedBackground,
    required this.blockQuote,
    required this.codeBorder,
    required this.codeBackground,
    required this.link,
  });

  static const light = RichTextColors._(
    surface: Colors.white,
    text: null,
    icon: CommonColor.colorIconSelect,
    selectedIcon: CommonColor.colorIconSelect,
    toolbarIcon: null,
    border: CommonColor.colorBorderGray,
    selectedBackground: CommonColor.colorBackgroundSelect,
    blockQuote: CommonColor.colorStyleBlockQuote,
    codeBorder: CommonColor.colorBorderStyleCode,
    codeBackground: CommonColor.colorBackgroundStyleCode,
    link: CommonColor.colorBlue,
  );

  factory RichTextColors.dark(ColorScheme scheme) => RichTextColors._(
        surface: scheme.surface,
        text: scheme.onSurface,
        icon: scheme.onSurfaceVariant,
        toolbarIcon: scheme.onSurface,
        border: scheme.outlineVariant,
        selectedIcon: scheme.onSurface,
        // A scheme built without surface containers falls back to the panel surface, so the overlay keeps the selection visible.
        selectedBackground: scheme.onSurface.withValues(alpha: 0.16),
        blockQuote: scheme.outlineVariant,
        codeBorder: scheme.outline,
        codeBackground: scheme.surfaceContainerHigh,
        link: scheme.primary,
      );

  static RichTextColors of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.brightness == Brightness.dark
        ? RichTextColors.dark(theme.colorScheme)
        : light;
  }

  final Color surface;

  /// Null keeps the inherited text colour.
  final Color? text;
  final Color icon;
  final Color selectedIcon;

  /// Tint for the toolbar icons drawn in black, null keeps their own colour.
  final Color? toolbarIcon;
  final Color border;
  final Color selectedBackground;
  final Color blockQuote;
  final Color codeBorder;
  final Color codeBackground;
  final Color link;

  ColorFilter? get toolbarIconFilter =>
      toolbarIcon == null ? null : ColorFilter.mode(toolbarIcon!, BlendMode.srcIn);

  /// The text colour swatch shows the chosen colour, unless it is the default
  /// black that would vanish on a dark panel.
  Color textColorIcon(Color selected) =>
      text != null && selected == Colors.black ? icon : selected;
}
