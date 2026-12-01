import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_spacing.dart';
import '../../../../theme/app_typography.dart';
import '../domain/carry_capacity.dart';
import '../domain/inventory_item.dart';
import 'inventory_providers.dart';
import 'widgets/item_icon_view.dart';

/// Карточка существующей ячейки: вся информация и удаление.
Future<void> showItemDetailsSheet(
  BuildContext context, {
  required InventoryItem item,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: _ItemDetailsSheet(item: item),
    ),
  );
}

class _ItemDetailsSheet extends ConsumerWidget {
  const _ItemDetailsSheet({required this.item});

  final InventoryItem item;

  Future<void> _delete(WidgetRef ref, BuildContext context) async {
    final int? id = item.id;
    if (id == null) return;
    await ref.read(inventoryRepositoryProvider).delete(id);
    if (!context.mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: AppSpacing.huge,
                height: AppSpacing.huge,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.accentSoft,
                  borderRadius: AppRadii.allMd,
                ),
                child: ItemIconView(icon: item.icon, size: AppSpacing.xl),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Text(item.name, style: AppTypography.titleLarge)),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          _DetailRow(
            label: 'Вес',
            value:
                '${CarryCapacity.kilogramsLabel(item.weightLb)} кг '
                '(${item.weightLb.toStringAsFixed(1)} фт)',
          ),
          if (item.price != null) _DetailRow(label: 'Цена', value: item.price!),
          if (item.description.isNotEmpty) ...<Widget>[
            const SizedBox(height: AppSpacing.md),
            Text('Описание', style: AppTypography.labelSmall),
            const SizedBox(height: AppSpacing.xxs),
            Text(item.description, style: AppTypography.bodyMedium),
          ],
          const SizedBox(height: AppSpacing.lg),
          const Divider(),
          const SizedBox(height: AppSpacing.md),
          OutlinedButton.icon(
            onPressed: () => _delete(ref, context),
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            label: const Text('Удалить'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.error,
              side: const BorderSide(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: <Widget>[
          Text(label, style: AppTypography.labelSmall),
          const Spacer(),
          Text(value, style: AppTypography.bodyMedium),
        ],
      ),
    );
  }
}
