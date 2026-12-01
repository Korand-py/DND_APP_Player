import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_spacing.dart';
import '../../../../theme/app_typography.dart';
import '../../domain/character.dart';
import '../../domain/character_transfer.dart';

/// Экспорт — просто текст JSON: копируется в буфер и вставляется куда угодно.
/// Ни файлового пикера, ни облака, ни новых зависимостей.
Future<void> showExportSheet(BuildContext context, String json) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext sheetContext) => _ExportSheet(json: json),
  );
}

/// Возвращает разобранных персонажей; `null` — отмена или пустой ввод.
Future<List<Character>?> showImportSheet(BuildContext context) {
  return showModalBottomSheet<List<Character>>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext sheetContext) => const _ImportSheet(),
  );
}

abstract final class _SheetLayout {
  static Widget card({
    required String title,
    required String description,
    required List<Widget> children,
  }) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(title, style: AppTypography.titleLarge),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              description,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ...children,
          ],
        ),
      ),
    );
  }

  static InputDecoration decoration(String hint) =>
      InputDecoration(hintText: hint);
}

class _ExportSheet extends StatefulWidget {
  const _ExportSheet({required this.json});

  final String json;

  @override
  State<_ExportSheet> createState() => _ExportSheetState();
}

class _ExportSheetState extends State<_ExportSheet> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.json,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _SheetLayout.card(
      title: 'Экспорт персонажей',
      description: 'Скопируйте текст и сохраните его в надёжном месте.',
      children: <Widget>[
        TextField(
          controller: _controller,
          readOnly: true,
          maxLines: 8,
          style: AppTypography.bodyMedium,
          decoration: _SheetLayout.decoration('Экспорт'),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Закрыть'),
            ),
            FilledButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: widget.json));
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Экспорт скопирован')),
                );
              },
              icon: const Icon(Icons.copy_all_outlined),
              label: const Text('Копировать'),
            ),
          ],
        ),
      ],
    );
  }
}

class _ImportSheet extends StatefulWidget {
  const _ImportSheet();

  @override
  State<_ImportSheet> createState() => _ImportSheetState();
}

class _ImportSheetState extends State<_ImportSheet> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _import() {
    try {
      final List<Character> characters = CharacterTransfer.decode(
        _controller.text,
      );
      if (characters.isEmpty) {
        setState(() => _error = 'В экспорте нет персонажей');
        return;
      }
      Navigator.of(context).pop<List<Character>>(characters);
    } on FormatException catch (error) {
      setState(() => _error = error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return _SheetLayout.card(
      title: 'Импорт персонажей',
      description:
          'Вставьте экспортированный текст. Персонажи добавятся '
          'в конец списка, текущие не удалятся.',
      children: <Widget>[
        TextField(
          controller: _controller,
          minLines: 6,
          maxLines: 10,
          style: AppTypography.bodyMedium,
          decoration: _SheetLayout.decoration('Вставьте JSON экспорта'),
          onChanged: (_) =>
              _error == null ? null : setState(() => _error = null),
        ),
        if (_error != null) ...<Widget>[
          const SizedBox(height: AppSpacing.xs),
          Text(
            _error!,
            style: AppTypography.bodyMedium.copyWith(color: AppColors.error),
          ),
        ],
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Отмена'),
            ),
            FilledButton.icon(
              onPressed: _import,
              icon: const Icon(Icons.file_upload_outlined),
              label: const Text('Импортировать'),
            ),
          ],
        ),
      ],
    );
  }
}
