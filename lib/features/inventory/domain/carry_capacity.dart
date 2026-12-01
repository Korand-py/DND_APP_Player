import 'inventory_item.dart';

/// Грузоподъёмность по SRD 5.1: `Сила × 15 фунтов`.
///
/// Чистая логика без Flutter и без базы — правила каждой ячейки проверяются
/// здесь и покрываются юнит-тестами. В UI уже приходят готовые числа.
abstract final class CarryCapacity {
  /// Точный коэффициент, а не «0.45»: на 20 силе ошибка давала бы 1.4 кг.
  static const double poundsPerKilogram = 0.45359237;
  static const double poundsPerStrength = 15;

  static double limitPounds(int strength) => strength * poundsPerStrength;

  static double limitKilograms(int strength) =>
      limitPounds(strength) * poundsPerKilogram;

  static double usedPounds(Iterable<InventoryItem> items) => items.fold<double>(
    0,
    (double sum, InventoryItem item) => sum + item.weightLb,
  );

  static double remainingPounds({
    required Iterable<InventoryItem> items,
    required int strength,
  }) => limitPounds(strength) - usedPounds(items);

  /// Граница включительная: ровно 150 фт при силе 10 — это ещё норма.
  static bool canAdd({
    required Iterable<InventoryItem> items,
    required double weightLb,
    required int strength,
  }) {
    if (weightLb < 0 || weightLb.isNaN || weightLb.isInfinite) return false;
    return usedPounds(items) + weightLb <= limitPounds(strength);
  }

  static double toKilograms(double pounds) => pounds * poundsPerKilogram;

  /// Один знак после запятой: 68.0 кг читается лучше, чем 68.038805 кг.
  static String kilogramsLabel(double pounds) =>
      toKilograms(pounds).toStringAsFixed(1);
}
