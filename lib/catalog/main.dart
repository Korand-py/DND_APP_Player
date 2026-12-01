import 'package:dice_roller/theme/app_colors.dart';
import 'package:dice_roller/theme/app_theme.dart';
// Widgetbook 3.x ещё импортирует legacy material. Один файл моста — не весь проект.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'main.directories.g.dart';

/// Точка входа каталога. Запуск:
/// `flutter run -d windows -t lib/catalog/main.dart`.
///
/// Каталог не входит в сборку приложения: `lib/main.dart` его не импортирует,
/// поэтому tree shaking выбрасывает его целиком.
/// Живёт в `lib/`, потому что build_runner сканирует только `lib/`.
void main() => runApp(const CatalogApp());

@widgetbook.App()
class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    final legacy.ThemeData catalogTheme = _legacyCatalogTheme();

    return Widgetbook.material(
      directories: directories,
      // Use case'ы ours: modern MaterialApp с нашей темой. Оболочка Widgetbook
      // остаётся на legacy material — это единственный мост в проекте.
      appBuilder: (BuildContext context, Widget child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: Material(child: child),
      ),
      themeMode: legacy.ThemeMode.dark,
      darkTheme: catalogTheme,
      addons: [
        MaterialThemeAddon(
          themes: [WidgetbookTheme(name: 'Premium Dark', data: catalogTheme)],
        ),
        ViewportAddon(_viewports),
        AlignmentAddon(),
        TextScaleAddon(),
        GridAddon(),
        InspectorAddon(),
      ],
    );
  }
}

/// Минимальная legacy-тема только для оболочки Widgetbook. Наши виджеты внутри
/// use case'ов получают полную modern-тему через `appBuilder`.
legacy.ThemeData _legacyCatalogTheme() {
  return legacy.ThemeData(
    brightness: legacy.Brightness.dark,
    scaffoldBackgroundColor: AppColors.void0,
    colorScheme: legacy.ColorScheme.dark(
      primary: AppColors.accent,
      onPrimary: AppColors.onAccent,
      surface: AppColors.surface2,
      onSurface: AppColors.textPrimary,
      error: AppColors.error,
      onError: AppColors.onAccent,
    ),
  );
}

/// Три реальных размера Android плюс широкий — для проверки адаптива.
const List<ViewportData> _viewports = [
  ViewportData(
    name: '320×568',
    width: 320,
    height: 568,
    pixelRatio: 2,
    platform: TargetPlatform.android,
  ),
  ViewportData(
    name: '360×800',
    width: 360,
    height: 800,
    pixelRatio: 3,
    platform: TargetPlatform.android,
  ),
  ViewportData(
    name: '430×932',
    width: 430,
    height: 932,
    pixelRatio: 3,
    platform: TargetPlatform.android,
  ),
  ViewportData(
    name: '800×1280',
    width: 800,
    height: 1280,
    pixelRatio: 1,
    platform: TargetPlatform.android,
  ),
];
