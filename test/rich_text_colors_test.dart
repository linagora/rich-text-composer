import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rich_text_composer/rich_text_composer.dart'
    show RichTextController;
import 'package:rich_text_composer/views/commons/colors.dart';
import 'package:rich_text_composer/views/commons/image_paths.dart';
import 'package:rich_text_composer/views/commons/rich_text_colors.dart';
import 'package:rich_text_composer/views/widgets/button/format_style_button.dart';
import 'package:rich_text_composer/views/widgets/mobile/option_bottom_sheet.dart';
import 'package:rich_text_composer/views/widgets/rich_text_keyboard_toolbar.dart';

const _darkScheme = ColorScheme.dark(
  surface: Color(0xFF1C1C1E),
  onSurface: Color(0xFFE3E3E3),
  onSurfaceVariant: Color(0xFFA0A0A8),
  outlineVariant: Color(0xFF3A3A3C),
);

Future<void> _pump(WidgetTester tester, Widget child, {required bool dark}) {
  return tester.pumpWidget(MaterialApp(
    theme: dark
        ? ThemeData(brightness: Brightness.dark, colorScheme: _darkScheme)
        : ThemeData.light(),
    home: Scaffold(body: Builder(builder: (_) => child)),
  ));
}

Color? _containerColor(WidgetTester tester, Finder within) {
  final container = tester.widget<Container>(
    find.descendant(of: within, matching: find.byType(Container)).first,
  );
  return container.color ?? (container.decoration as BoxDecoration?)?.color;
}

void main() {
  _richTextColorsOf();

  testWidgets(
      'OptionBottomSheet should paint its panel and title with the dark scheme',
      (tester) async {
    await _pump(
        tester, const OptionBottomSheet(title: 'Format', child: SizedBox()),
        dark: true);

    expect(_containerColor(tester, find.byType(OptionBottomSheet)),
        _darkScheme.surface);
    expect(tester.widget<Text>(find.text('Format')).style?.color,
        _darkScheme.onSurface);
  });

  testWidgets('OptionBottomSheet should stay white in a light theme',
      (tester) async {
    await _pump(
        tester, const OptionBottomSheet(title: 'Format', child: SizedBox()),
        dark: false);

    expect(
        _containerColor(tester, find.byType(OptionBottomSheet)), Colors.white);
  });

  testWidgets(
      'RichTextKeyboardToolBar should tint its black icons in a dark theme',
      (tester) async {
    // A phone width keeps the toolbar on its bottom sheet button.
    tester.view
      ..physicalSize = const Size(400, 800)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pump(tester, Builder(builder: (context) {
      return RichTextKeyboardToolBar(
        rootContext: context,
        richTextController: RichTextController(),
        insertAttachment: () {},
        insertImage: () {},
      );
    }), dark: true);

    final pictures = tester.widgetList<SvgPicture>(find.byType(SvgPicture));
    expect(pictures, isNotEmpty);
    expect(
      pictures.map((picture) => picture.colorFilter),
      everyElement(const ColorFilter.mode(Color(0xFFE3E3E3), BlendMode.srcIn)),
    );
  });

  _formatStyleButtonSelectedState();
}

void _formatStyleButtonSelectedState() {
  group('FormatStyleButton selected state', () {
    Future<void> pumpButtons(WidgetTester tester, {required bool dark}) =>
        _pump(
          tester,
          Row(children: [
            Expanded(
                child: FormatStyleButton(
                    key: const Key('selected'),
                    iconAsset: ImagePaths().icBoldStyle,
                    isSelected: true)),
            Expanded(
                child: FormatStyleButton(
                    key: const Key('unselected'),
                    iconAsset: ImagePaths().icBoldStyle)),
          ]),
          dark: dark,
        );

    testWidgets('should keep the light selected background', (tester) async {
      await pumpButtons(tester, dark: false);

      expect(_containerColor(tester, find.byKey(const Key('selected'))),
          CommonColor.colorBackgroundSelect);
      expect(_containerColor(tester, find.byKey(const Key('unselected'))),
          Colors.transparent);
    });

    testWidgets(
        'should tell the selected option from the panel in a dark theme',
        (tester) async {
      await pumpButtons(tester, dark: true);

      final selected =
          _containerColor(tester, find.byKey(const Key('selected')));
      expect(selected, isNot(_darkScheme.surface));
      expect(selected, _darkScheme.onSurface.withValues(alpha: 0.16));
      expect(_containerColor(tester, find.byKey(const Key('unselected'))),
          Colors.transparent);
    });
  });
}

void _richTextColorsOf() {
  group('RichTextColors.of', () {
    testWidgets('should keep the fixed palette in a light theme',
        (tester) async {
      late RichTextColors colors;
      await _pump(tester, Builder(builder: (context) {
        colors = RichTextColors.of(context);
        return const SizedBox();
      }), dark: false);

      expect(colors.surface, Colors.white);
      expect(colors.text, isNull);
      expect(colors.toolbarIconFilter, isNull);
      expect(colors.border, CommonColor.colorBorderGray);
      expect(colors.textColorIcon(Colors.black), Colors.black);
    });

    testWidgets('should take the colour scheme in a dark theme',
        (tester) async {
      late RichTextColors colors;
      await _pump(tester, Builder(builder: (context) {
        colors = RichTextColors.of(context);
        return const SizedBox();
      }), dark: true);

      expect(colors.surface, _darkScheme.surface);
      expect(colors.text, _darkScheme.onSurface);
      expect(colors.border, _darkScheme.outlineVariant);
      expect(colors.textColorIcon(Colors.black), _darkScheme.onSurfaceVariant);
      expect(colors.textColorIcon(Colors.red), Colors.red);
    });
  });
}
