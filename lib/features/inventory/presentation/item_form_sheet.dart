import 'package:material_ui/material_ui.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_spacing.dart';
import '../../../../theme/app_typography.dart';
import '../domain/carry_capacity.dart';
import '../domain/inventory_item.dart';
import '../domain/item_icon.dart';
import 'widgets/item_icon_view.dart';

/// Форма одной ячейки. Возвращает готовую сущность, но НЕ пишет в базу:
/// лимит веса проверяется здесь, а сохранение делает шторка инвентаря.
Future<InventoryItem?> showAddItemSheet(
  BuildContext context, {
  required int characterId,
  required double remainingLb,
}) {
  return showModalBottomSheet<InventoryItem?>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) => Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.sm,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
      ),
      child: _AddItemSheet(characterId: characterId, remainingLb: remainingLb),
    ),
  );
}

class _AddItemSheet extends StatefulWidget {
  const _AddItemSheet({required this.characterId, required this.remainingLb});

  final int characterId;
  final double remainingLb;

  @override
  State<_AddItemSheet> createState() => _AddItemSheetState();
}

class _AddItemSheetState extends State<_AddItemSheet> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _weight = TextEditingController();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _price = TextEditingController();

  ItemIcon _icon = ItemIcon.backpack;
  String? _error;
  double _previewKg = 0;

  @override
  void dispose() {
    _name.dispose();
    _weight.dispose();
    _description.dispose();
    _price.dispose();
    super.dispose();
  }

  void _onWeightChanged(String value) {
    final double? pounds = double.tryParse(value.trim().replaceAll(',', '.'));
    setState(() {
      _previewKg = pounds == null ? 0 : CarryCapacity.toKilograms(pounds);
    });
  }

  void _save() {
    final String name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _error = 'Впиши название предмета');
      return;
    }

    final double? weightLb = double.tryParse(
      _weight.text.trim().replaceAll(',', '.'),
    );
    if (weightLb == null || weightLb < 0) {
      setState(() => _error = 'Впиши вес числом, например 5');
      return;
    }
    if (weightLb > widget.remainingLb) {
      setState(() {
        _error =
            'Не хватает грузоподъёмности: осталось '
            '${CarryCapacity.kilogramsLabel(widget.remainingLb)} кг';
      });
      return;
    }

    final String price = _price.text.trim();
    Navigator.of(context).pop(
      InventoryItem(
        characterId: widget.characterId,
        icon: _icon,
        name: name,
        weightLb: weightLb,
        description: _description.text.trim(),
        price: price.isEmpty ? null : price,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text('Новая ячейка', style: AppTypography.titleLarge),
          const SizedBox(height: AppSpacing.md),
          _IconPicker(
            selected: _icon,
            onSelected: (ItemIcon icon) => setState(() => _icon = icon),
          ),
          const SizedBox(height: AppSpacing.sm),
          _Field(controller: _name, label: 'Название'),
          const SizedBox(height: AppSpacing.sm),
          _Field(
            controller: _weight,
            label: 'Вес, фунты',
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            onChanged: _onWeightChanged,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            '≈ ${_previewKg.toStringAsFixed(1)} кг · 1 фунт = 0.45 кг',
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _Field(controller: _description, label: 'Описание', maxLines: 3),
          const SizedBox(height: AppSpacing.sm),
          _Field(controller: _price, label: 'Цена (необязательно)'),
          if (_error != null) ...<Widget>[
            const SizedBox(height: AppSpacing.xs),
            Text(
              _error!,
              style: AppTypography.bodyMedium.copyWith(color: AppColors.error),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton(onPressed: _save, child: const Text('Добавить')),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    this.keyboardType,
    this.maxLines = 1,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final TextInputType? keyboardType;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      onChanged: onChanged,
      cursorColor: AppColors.accent,
      style: AppTypography.bodyLarge,
      decoration: InputDecoration(labelText: label),
    );
  }
}

/// Сетка иконок: 16 штук укладываются в три ряда на любом телефоне.
class _IconPicker extends StatelessWidget {
  const _IconPicker({required this.selected, required this.onSelected});

  final ItemIcon selected;
  final ValueChanged<ItemIcon> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: <Widget>[
        for (final ItemIcon icon in ItemIcon.values)
          Tooltip(
            message: icon.label,
            child: Material(
              color: icon == selected
                  ? AppColors.accentSoft
                  : AppColors.surface1,
              borderRadius: AppRadii.allSm,
              child: InkWell(
                onTap: () => onSelected(icon),
                borderRadius: AppRadii.allSm,
                child: Container(
                  width: AppSpacing.huge,
                  height: AppSpacing.huge,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: AppRadii.allSm,
                    border: Border.all(
                      color: icon == selected
                          ? AppColors.accentLine
                          : AppColors.divider,
                      width: 0.5,
                    ),
                  ),
                  child: ItemIconView(icon: icon),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
