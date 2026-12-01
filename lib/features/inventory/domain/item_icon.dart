/// Иконки ячеек инвентаря.
///
/// В домене хранится только строковый ключ: `IconData` — это Flutter, а домен
/// не имеет права на него импортировать. Маппинг живёт в `presentation`.
enum ItemIcon {
  backpack('backpack', 'Рюкзак'),
  weapon('weapon', 'Оружие'),
  shield('shield', 'Щит'),
  potion('potion', 'Зелье'),
  scroll('scroll', 'Свиток'),
  book('book', 'Книга'),
  coins('coins', 'Монеты'),
  gem('gem', 'Самоцвет'),
  food('food', 'Еда'),
  torch('torch', 'Факел'),
  rope('rope', 'Верёвка'),
  key('key', 'Ключ'),
  armor('armor', 'Доспех'),
  tool('tool', 'Инструмент'),
  chest('chest', 'Сундук'),
  magic('magic', 'Магия');

  const ItemIcon(this.id, this.label);

  /// Ключ в базе. Не меняется при добавлении новых иконок.
  final String id;
  final String label;

  static ItemIcon fromId(String id) {
    for (final ItemIcon value in ItemIcon.values) {
      if (value.id == id) return value;
    }
    return ItemIcon.backpack;
  }
}
