import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_spacing.dart';
import '../../../../theme/app_typography.dart';
import '../domain/carry_capacity.dart';
import '../domain/inventory_item.dart';
import 'inventory_providers.dart';
import 'item_details_sheet.dart';
import 'item_form_sheet.dart';
import 'widgets/item_icon_view.dart';

/// Нижняя плашка инвентаря: шкала веса, кнопка добавления и ячейки.
Future<void> showInventorySheet(
  BuildContext context, {
  required int characterId,
  required int strength,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) =>
        InventorySheet(characterId: characterId, strength: strength),
  );
}

class InventorySheet extends ConsumerWidget {
  const InventorySheet({
    super.key,
    required this.characterId,
    required this.strength,
  });

  final int characterId;
  final int strength;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<InventoryItem>> items = ref.watch(
      inventoryItemsProvider(characterId),
    );

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          top: AppSpacing.sm,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text('Инвентарь', style: AppTypography.titleLarge),
            const SizedBox(height: AppSpacing.md),
            Flexible(
              child: SingleChildScrollView(
                child: items.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.accent),
                    ),
                  ),
                  error: (Object error, StackTrace stack) => _SheetError(
                    message: '$error',
                    onRetry: () =>
                        ref.invalidate(inventoryItemsProvider(characterId)),
                  ),
                  data: (List<InventoryItem> value) => _InventoryBody(
                    characterId: characterId,
                    strength: strength,
                    items: value,
                    onAdd: (InventoryItem item) =>
                        ref.read(inventoryRepositoryProvider).add(item),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InventoryBody extends StatelessWidget {
  const _InventoryBody({
    required this.characterId,
    required this.strength,
    required this.items,
    required this.onAdd,
  });

  final int characterId;
  final int strength;
  final List<InventoryItem> items;
  final Future<void> Function(InventoryItem item) onAdd;

  Future<void> _openAdd(BuildContext context) async {
    final double remaining = CarryCapacity.remainingPounds(
      items: items,
      strength: strength,
    );
    if (remaining <= 0) return;

    final InventoryItem? item = await showAddItemSheet(
      context,
      characterId: characterId,
      remainingLb: remaining,
    );
    if (item == null || !context.mounted) return;
    await onAdd(item);
  }

  @override
  Widget build(BuildContext context) {
    final double limitLb = CarryCapacity.limitPounds(strength);
    final double usedLb = CarryCapacity.usedPounds(items);
    final double remainingLb = limitLb - usedLb;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _WeightMeter(
          strength: strength,
          usedLb: usedLb,
          limitLb: limitLb,
          remainingLb: remainingLb,
        ),
        const SizedBox(height: AppSpacing.lg),
        if (remainingLb > 0)
          ElevatedButton.icon(
            onPressed: () => _openAdd(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Добавить ячейку'),
          )
        else
          Text(
            'Грузоподъёмность исчерпана',
            style: AppTypography.bodyMedium.copyWith(color: AppColors.error),
          ),
        const SizedBox(height: AppSpacing.md),
        if (items.isEmpty)
          const _EmptyInventory()
        else
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: <Widget>[
              for (final InventoryItem item in items)
                _InventoryCell(item: item),
            ],
          ),
      ],
    );
  }
}

class _WeightMeter extends StatelessWidget {
  const _WeightMeter({
    required this.strength,
    required this.usedLb,
    required this.limitLb,
    required this.remainingLb,
  });

  final int strength;
  final double usedLb;
  final double limitLb;
  final double remainingLb;

  @override
  Widget build(BuildContext context) {
    final double progress = limitLb <= 0
        ? 0
        : (usedLb / limitLb).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text('ГРУЗОПОДЪЁМНОСТЬ', style: AppTypography.labelSmall),
        const SizedBox(height: AppSpacing.xxs),
        Row(
          children: <Widget>[
            Text(
              '${CarryCapacity.kilogramsLabel(usedLb)} / '
              '${CarryCapacity.kilogramsLabel(limitLb)} кг',
              style: AppTypography.titleMedium,
            ),
            const Spacer(),
            Text(
              'Сила $strength',
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: AppRadii.allPill,
          child: LinearProgressIndicator(
            value: progress,
            minHeight: AppSpacing.xs,
            color: AppColors.accent,
            backgroundColor: AppColors.surface3,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          'Лимит ${limitLb.toStringAsFixed(0)} фт · осталось '
          '${CarryCapacity.kilogramsLabel(remainingLb < 0 ? 0 : remainingLb)} кг',
          style: AppTypography.labelSmall.copyWith(color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class _InventoryCell extends StatelessWidget {
  const _InventoryCell({required this.item});

  final InventoryItem item;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,

      /// Без `excludeSemantics` дочерние `Text` сливаются с подписью, и
      /// локатор получает «Щит, 2.3 кг, Щит, 2.3 кг» вместо одного ярлыка.
      excludeSemantics: true,
      label: '${item.name}, ${CarryCapacity.kilogramsLabel(item.weightLb)} кг',
      child: Material(
        color: AppColors.surface1,
        borderRadius: AppRadii.allMd,
        child: InkWell(
          onTap: () => showItemDetailsSheet(context, item: item),
          borderRadius: AppRadii.allMd,
          child: Container(
            width: AppSpacing.massive + AppSpacing.md,
            height: AppSpacing.massive + AppSpacing.xxxl,
            padding: const EdgeInsets.all(AppSpacing.xs),
            decoration: BoxDecoration(
              borderRadius: AppRadii.allMd,
              border: Border.all(color: AppColors.divider, width: 0.5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                ItemIconView(icon: item.icon, size: AppSpacing.xxl),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTypography.labelSmall,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  '${CarryCapacity.kilogramsLabel(item.weightLb)} кг',
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyInventory extends StatelessWidget {
  const _EmptyInventory();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        children: <Widget>[
          Icon(
            Icons.backpack_outlined,
            size: AppSpacing.huge,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Пока пусто. Добавь первый предмет.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SheetError extends StatelessWidget {
  const _SheetError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: <Widget>[
          Text(
            'Не удалось загрузить инвентарь: $message',
            style: AppTypography.bodyMedium.copyWith(color: AppColors.error),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextButton(onPressed: onRetry, child: const Text('Повторить')),
        ],
      ),
    );
  }
}
