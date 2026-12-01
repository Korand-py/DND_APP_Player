import 'package:material_ui/material_ui.dart';

/// Палитра проекта: Total Black / Violet Luxe.
///
/// Единственный источник цветов. Хардкод `Color(0x...)` в виджетах запрещён.
/// Фон остаётся чистым чёрным; фиолетовый появляется только на поверхностях,
/// акценте и линиях — Large-area glow и градиенты запрещены.
abstract final class AppColors {
  // --- База ---
  /// Фон приложения. Чистый чёрный, без градиентов.
  static const Color void0 = Color(0xFF000000);

  /// Карточки, элементы списка. Почти чёрный с холодным фиолетовым подтоном.
  static const Color surface1 = Color(0xFF0C0A14);

  /// Вложенные поверхности: bottom sheet, панели.
  static const Color surface2 = Color(0xFF151123);

  /// Hover, pressed, скелетоны.
  static const Color surface3 = Color(0xFF221C35);

  // --- Акцент ---
  /// Violet 400: светлее предыдущего #9880FF, на чёрном читается как
  /// "бархатный" фиолетовый, а не электрический синий.
  static const Color accent = Color(0xFFA78BFA);

  /// Заливка выбранного элемента, слабое свечение (12%).
  static const Color accentSoft = Color(0x1FA78BFA);

  /// Обводка фокуса (40%).
  static const Color accentLine = Color(0x66A78BFA);

  // --- Текст ---
  /// Violet 50 — белый с еле заметным холодным подтоном.
  static const Color textPrimary = Color(0xFFF5F3FF);

  /// Чистый белый для элементов с максимальным контрастом.
  static const Color white = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB4AEC6);
  static const Color textMuted = Color(0xFF877E96);

  /// Текст и иконки НА акцентной заливке. Белый на [accent] даёт ~2.3:1 и не
  /// проходит AA; этот цвет даёт ~7.4:1.
  static const Color onAccent = Color(0xFF0A0612);

  // --- Линии ---
  /// Разделитель: фиолетовый белый с прозрачностью 12%.
  static const Color divider = Color(0x1FC4B5FD);

  /// Граница контейнера: затемнённый фиолетовый, заметнее [divider].
  static const Color border = Color(0xFF2A2340);

  // --- Статусы ---
  static const Color error = Color(0xFFFF6B6B);
  static const Color success = Color(0xFF4ADE80);
}
