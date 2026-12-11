import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/theme/app_theme.dart';
import 'package:notice_board/core/theme/app_theme_colors.dart';

void main() {
  test(
    'ThemeData.lerp interpolates AppThemeColors smoothly between light and dark',
    () {
      final light = AppTheme.light();
      final dark = AppTheme.dark();

      final mid = ThemeData.lerp(light, dark, 0.5);
      final midColors = mid.extension<AppThemeColors>();

      expect(midColors, isNotNull);
      expect(midColors!.surface, isNot(AppThemeColors.light.surface));
      expect(midColors.surface, isNot(AppThemeColors.dark.surface));
      expect(
        midColors.surfaceUnread,
        isNot(AppThemeColors.light.surfaceUnread),
      );
      expect(midColors.surfaceUnread, isNot(AppThemeColors.dark.surfaceUnread));
      expect(midColors.border, isNot(AppThemeColors.light.border));
      expect(midColors.border, isNot(AppThemeColors.dark.border));
      expect(
        midColors.primaryAccent,
        isNot(AppThemeColors.light.primaryAccent),
      );
      expect(midColors.primaryAccent, isNot(AppThemeColors.dark.primaryAccent));
    },
  );

  testWidgets(
    'Material with animationDuration zero keeps border color synced mid-transition',
    (tester) async {
      Widget buildFrame(ThemeMode mode) {
        return MaterialApp(
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: mode,
          themeAnimationDuration: const Duration(milliseconds: 300),
          home: Builder(
            builder: (context) {
              final colors = AppThemeColors.of(context);
              return Material(
                key: const Key('card_material'),
                color: colors.surface,
                animationDuration: Duration.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: colors.border),
                ),
              );
            },
          ),
        );
      }

      await tester.pumpWidget(buildFrame(ThemeMode.dark));
      await tester.pumpAndSettle();

      await tester.pumpWidget(buildFrame(ThemeMode.light));
      await tester.pump(const Duration(milliseconds: 150));

      final cardFinder = find.byKey(const Key('card_material'));
      final context = tester.element(cardFinder);
      final expectedBorder = AppThemeColors.of(context).border;
      final physicalShape = tester.widget<PhysicalShape>(
        find.descendant(of: cardFinder, matching: find.byType(PhysicalShape)),
      );
      final shape =
          (physicalShape.clipper as ShapeBorderClipper).shape
              as RoundedRectangleBorder;

      expect(shape.side.color, expectedBorder);
    },
  );
}
