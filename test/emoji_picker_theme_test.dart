import 'package:flutter/material.dart';
import 'package:flutter_emoji_mart/flutter_emoji_mart.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('search bar takes its colours from the theme', (tester) async {
    final theme = ThemeData(brightness: Brightness.dark);
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: EmojiSearchBar(
            configuration: const EmojiPickerConfiguration(
              emojiStyle: TextStyle(),
            ),
            onKeywordChanged: (_) {},
            onSkinToneChanged: (_) {},
          ),
        ),
      ),
    );

    final decoration = tester
        .widget<TextField>(find.byType(TextField))
        .decoration!;
    final icon = tester.widget<Icon>(find.byIcon(Icons.search_outlined));

    expect(decoration.fillColor, theme.colorScheme.surfaceContainerHighest);
    expect(decoration.hintStyle?.color, theme.colorScheme.onSurfaceVariant);
    expect(icon.color, theme.colorScheme.onSurfaceVariant);
  });
}
