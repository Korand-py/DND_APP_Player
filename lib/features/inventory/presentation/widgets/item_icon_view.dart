import 'package:material_ui/material_ui.dart';

import '../../../../theme/app_colors.dart';
import '../../domain/item_icon.dart';

/// Единственное место, где строковый ключ иконки превращается в `IconData`.
/// Домен остаётся чистым, а набор иконок в одном экране — одинаковым.
IconData iconDataOf(ItemIcon icon) => switch (icon) {
  ItemIcon.backpack => Icons.backpack_outlined,
  ItemIcon.weapon => Icons.sports_martial_arts_outlined,
  ItemIcon.shield => Icons.shield_outlined,
  ItemIcon.potion => Icons.local_drink_outlined,
  ItemIcon.scroll => Icons.description_outlined,
  ItemIcon.book => Icons.menu_book_outlined,
  ItemIcon.coins => Icons.monetization_on_outlined,
  ItemIcon.gem => Icons.diamond_outlined,
  ItemIcon.food => Icons.restaurant_outlined,
  ItemIcon.torch => Icons.flashlight_on_outlined,
  ItemIcon.rope => Icons.linear_scale_outlined,
  ItemIcon.key => Icons.key_outlined,
  ItemIcon.armor => Icons.checkroom_outlined,
  ItemIcon.tool => Icons.construction_outlined,
  ItemIcon.chest => Icons.inventory_2_outlined,
  ItemIcon.magic => Icons.auto_awesome_outlined,
};

class ItemIconView extends StatelessWidget {
  const ItemIconView({super.key, required this.icon, this.size = 24});

  final ItemIcon icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Icon(iconDataOf(icon), size: size, color: AppColors.accent);
  }
}
