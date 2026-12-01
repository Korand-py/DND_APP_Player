import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../features/character/domain/character.dart';
import '../features/character/domain/character_repository.dart';
import '../features/character/domain/character_transfer.dart';
import '../features/character/presentation/character_providers.dart';
import '../features/character/presentation/widgets/transfer_sheet.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// Экран настроек: краткий список возможностей и безопасные действия с данными.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmClearData(BuildContext context, WidgetRef ref) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface2,
          title: const Text('Очистить данные?'),
          content: const Text(
            'Все локальные персонажи будут удалены. Это действие нельзя отменить.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Отмена'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: TextButton.styleFrom(foregroundColor: AppColors.error),
              child: const Text('Очистить'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    await ref.read(characterRepositoryProvider).deleteAll();
    if (!context.mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Локальные данные очищены.')));
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final List<Character> characters =
        ref.read(charactersProvider).value ?? const <Character>[];
    if (!context.mounted) return;
    await showExportSheet(context, CharacterTransfer.encode(characters));
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    if (!context.mounted) return;
    final List<Character>? characters = await showImportSheet(context);
    if (characters == null || !context.mounted) return;

    final CharacterRepository repository = ref.read(
      characterRepositoryProvider,
    );
    for (final Character character in characters) {
      await repository.create(character);
    }

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Импортировано: ${characters.length}')),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: ListView(
        padding: AppSpacing.screen.copyWith(
          top: AppSpacing.lg,
          bottom: AppSpacing.xl,
        ),
        children: <Widget>[
          const Text('Настройки', style: AppTypography.headlineMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Параметры приложения и локальных данных.',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const Text('Возможности', style: AppTypography.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          _SettingsCard(
            children: const <Widget>[
              _CapabilityRow(
                icon: Icons.person_outline,
                title: 'Персонажи',
                subtitle: 'Создание, лист персонажа и локальное хранение.',
              ),
              _CapabilityRow(
                icon: Icons.casino_outlined,
                title: 'Броски кубов',
                subtitle: 'Быстрые броски с модификаторами из листа.',
              ),
              _CapabilityRow(
                icon: Icons.wifi_off_outlined,
                title: 'Офлайн-режим',
                subtitle:
                    'Данные хранятся на устройстве без облачных сервисов.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const Text('Данные', style: AppTypography.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          _SettingsCard(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Перенос персонажей',
                      style: AppTypography.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      'Экспорт и импорт текстом — без облака и файлов.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _export(context, ref),
                            icon: const Icon(Icons.copy_all_outlined),
                            label: const Text('Экспорт'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _import(context, ref),
                            icon: const Icon(Icons.file_upload_outlined),
                            label: const Text('Импорт'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Divider(
                color: AppColors.divider,
                height: 0.5,
                thickness: 0.5,
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Очистить локальные данные',
                      style: AppTypography.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      'Удаляет всех персонажей из локальной базы на этом устройстве.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => _confirmClearData(context, ref),
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Очистить данные'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.error,
                          side: const BorderSide(
                            color: AppColors.divider,
                            width: 0.5,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.sm,
                          ),
                          shape: const RoundedRectangleBorder(
                            borderRadius: AppRadii.allMd,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Карточка секции настроек в едином стиле поверхностей.
class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: AppRadii.allMd,
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      child: Column(children: _withDividers(children)),
    );
  }

  List<Widget> _withDividers(List<Widget> items) {
    final List<Widget> result = <Widget>[];
    for (int i = 0; i < items.length; i++) {
      if (i > 0) {
        result.add(
          const Divider(color: AppColors.divider, height: 0.5, thickness: 0.5),
        );
      }
      result.add(items[i]);
    }
    return result;
  }
}

/// Строка возможности/описания в списке настроек.
class _CapabilityRow extends StatelessWidget {
  const _CapabilityRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, color: AppColors.accent, size: 24),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: AppTypography.titleMedium),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  subtitle,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
