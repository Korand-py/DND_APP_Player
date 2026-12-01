import 'package:dice_roller/features/inventory/domain/carry_capacity.dart';
import 'package:dice_roller/features/inventory/domain/inventory_item.dart';
import 'package:dice_roller/features/inventory/domain/item_icon.dart';
import 'package:flutter_test/flutter_test.dart';

InventoryItem _item(double pounds) => InventoryItem(
  characterId: 1,
  icon: ItemIcon.backpack,
  name: 'Груз',
  weightLb: pounds,
);

void main() {
  group('CarryCapacity', () {
    test('лимит = сила × 15 фунтов, переведённый в кг', () {
      expect(CarryCapacity.limitPounds(10), 150);
      expect(CarryCapacity.limitKilograms(10), closeTo(68.0389, 0.0001));
      expect(
        CarryCapacity.kilogramsLabel(CarryCapacity.limitPounds(10)),
        '68.0',
      );
    });

    test('маленькая сила считается по тому же правилу', () {
      expect(CarryCapacity.limitPounds(8), 120);
      expect(
        CarryCapacity.kilogramsLabel(CarryCapacity.limitPounds(8)),
        '54.4',
      );
    });

    test('сумма весов и остаток считаются по всем ячейкам', () {
      final List<InventoryItem> items = <InventoryItem>[_item(40), _item(25.5)];
      expect(CarryCapacity.usedPounds(items), 65.5);
      expect(CarryCapacity.remainingPounds(items: items, strength: 10), 84.5);
    });

    test('граница включительна, перевес запрещён', () {
      expect(
        CarryCapacity.canAdd(
          items: <InventoryItem>[_item(149)],
          weightLb: 1,
          strength: 10,
        ),
        isTrue,
      );
      expect(
        CarryCapacity.canAdd(
          items: <InventoryItem>[_item(150)],
          weightLb: 0.1,
          strength: 10,
        ),
        isFalse,
      );
    });

    test('отрицательный, NaN и бесконечный вес отклоняются', () {
      for (final double weight in <double>[-1, double.nan, double.infinity]) {
        expect(
          CarryCapacity.canAdd(
            items: const <InventoryItem>[],
            weightLb: weight,
            strength: 10,
          ),
          isFalse,
        );
      }
    });

    test('вес 0 допустим: пустая ячейка не создаёт перевес', () {
      expect(
        CarryCapacity.canAdd(
          items: const <InventoryItem>[],
          weightLb: 0,
          strength: 1,
        ),
        isTrue,
      );
    });
  });
}
