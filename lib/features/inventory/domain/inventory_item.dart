import 'item_icon.dart';

/// Одна ячейка инвентаря.
///
/// Вес хранится в фунтах — это родная единица правил SRD 5.1. Килограммы
/// вычисляются только для отображения в [CarryCapacity], поэтому пересчёт
/// единиц никогда не меняет данные и не может «закрепиться» в базе.
class InventoryItem {
  const InventoryItem({
    this.id,
    required this.characterId,
    required this.icon,
    required this.name,
    required this.weightLb,
    this.description = '',
    this.price,
  });

  /// `null` до сохранения: id выдаёт база.
  final int? id;
  final int characterId;
  final ItemIcon icon;
  final String name;
  final double weightLb;
  final String description;
  final String? price;

  InventoryItem copyWith({
    int? id,
    int? characterId,
    ItemIcon? icon,
    String? name,
    double? weightLb,
    String? description,
    String? price,
  }) {
    return InventoryItem(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      icon: icon ?? this.icon,
      name: name ?? this.name,
      weightLb: weightLb ?? this.weightLb,
      description: description ?? this.description,
      price: price ?? this.price,
    );
  }
}
