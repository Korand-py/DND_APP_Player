import 'package:material_ui/material_ui.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_spacing.dart';
import '../../../../theme/app_typography.dart';

/// Нижняя плашка редактирования истории. Возвращает готовый текст или `null`,
/// если игрок закрыл шторку без сохранения. В базу не пишет — это делает экран.
Future<String?> showBackstorySheet(
  BuildContext context, {
  required String initial,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) => _BackstorySheet(initial: initial),
  );
}

class _BackstorySheet extends StatefulWidget {
  const _BackstorySheet({required this.initial});

  final String initial;

  @override
  State<_BackstorySheet> createState() => _BackstorySheetState();
}

class _BackstorySheetState extends State<_BackstorySheet> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() => Navigator.of(context).pop(_controller.text.trim());

  @override
  Widget build(BuildContext context) {
    return Padding(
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
          const Text('Предыстория', style: AppTypography.titleLarge),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _controller,
            minLines: 4,
            maxLines: 8,
            cursorColor: AppColors.accent,
            style: AppTypography.bodyLarge,
            decoration: const InputDecoration(
              labelText: 'История персонажа',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton(onPressed: _save, child: const Text('Сохранить')),
        ],
      ),
    );
  }
}
