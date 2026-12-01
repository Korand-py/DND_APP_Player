import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_spacing.dart';
import '../../../../theme/app_typography.dart';
import '../../domain/ability.dart';
import '../../domain/dnd_class.dart';
import '../../domain/mana_progression.dart';
import '../../domain/race.dart';
import '../character_providers.dart';

/// Нижние шторки для добавления своего контента. Каждая возвращает готовый
/// объект домена — экран создания только выбирает его в черновике.

Future<Race?> showCustomRaceSheet(BuildContext context) =>
    _showSheet<Race>(context, const _RaceSheet());

Future<DndClass?> showCustomClassSheet(BuildContext context) =>
    _showSheet<DndClass>(context, const _ClassSheet());

Future<({DndClass dndClass, Subclass subclass})?> showCustomSubclassSheet(
  BuildContext context, {
  required String classId,
}) => _showSheet<({DndClass dndClass, Subclass subclass})>(
  context,
  _SubclassSheet(classId: classId),
);

Future<T?> _showSheet<T>(BuildContext context, Widget child) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) => Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.sm,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
      ),
      child: child,
    ),
  );
}

/// Общая оболочка: заголовок, поля, строка ошибки и кнопка добавления.
class _SheetBody extends StatelessWidget {
  const _SheetBody({
    required this.title,
    required this.children,
    required this.onSave,
    this.error,
  });

  final String title;
  final List<Widget> children;
  final VoidCallback onSave;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(title, style: AppTypography.titleLarge),
          const SizedBox(height: AppSpacing.lg),
          ...children,
          if (error != null) ...<Widget>[
            const SizedBox(height: AppSpacing.xs),
            Text(
              error!,
              style: AppTypography.bodyMedium.copyWith(color: AppColors.error),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton(onPressed: onSave, child: const Text('Добавить')),
        ],
      ),
    );
  }
}

class _NameField extends StatelessWidget {
  const _NameField({required this.controller, required this.hint});

  final TextEditingController controller;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: true,
      textCapitalization: TextCapitalization.words,
      textInputAction: TextInputAction.done,
      cursorColor: AppColors.accent,
      style: AppTypography.bodyLarge,
      decoration: InputDecoration(hintText: hint),
    );
  }
}

class _AbilityDropdown extends StatelessWidget {
  const _AbilityDropdown({
    required this.label,
    required this.value,
    required this.onChanged,
    this.allowNone = false,
  });

  final String label;
  final Ability? value;
  final ValueChanged<Ability?> onChanged;
  final bool allowNone;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Ability?>(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      dropdownColor: AppColors.surface2,
      style: AppTypography.bodyLarge,
      items: <DropdownMenuItem<Ability?>>[
        if (allowNone)
          const DropdownMenuItem<Ability?>(value: null, child: Text('Нет')),
        for (final Ability ability in Ability.values)
          DropdownMenuItem<Ability?>(
            value: ability,
            child: Text(ability.label),
          ),
      ],
      onChanged: onChanged,
    );
  }
}

/// Своя раса: название и до двух бонусов (+2 и +1) по образцу SRD 5.1.
class _RaceSheet extends ConsumerStatefulWidget {
  const _RaceSheet();

  @override
  ConsumerState<_RaceSheet> createState() => _RaceSheetState();
}

class _RaceSheetState extends ConsumerState<_RaceSheet> {
  final TextEditingController _label = TextEditingController();
  Ability? _major;
  Ability? _minor;
  String? _error;

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final String label = _label.text.trim();
    if (label.isEmpty) {
      setState(() => _error = 'Впиши название расы');
      return;
    }
    if (_major != null && _major == _minor) {
      setState(() => _error = 'Выбери разные характеристики');
      return;
    }

    final Map<Ability, int> bonuses = <Ability, int>{};
    if (_major != null) bonuses[_major!] = 2;
    if (_minor != null) bonuses[_minor!] = 1;

    final Race race = await ref
        .read(contentCatalogRepositoryProvider)
        .addRace(label: label, bonuses: bonuses);
    if (!mounted) return;
    Navigator.of(context).pop(race);
  }

  @override
  Widget build(BuildContext context) {
    return _SheetBody(
      title: 'Своя раса',
      error: _error,
      onSave: _save,
      children: <Widget>[
        _NameField(controller: _label, hint: 'Название расы'),
        const SizedBox(height: AppSpacing.sm),
        _AbilityDropdown(
          label: 'Бонус +2',
          value: _major,
          allowNone: true,
          onChanged: (Ability? value) => setState(() => _major = value),
        ),
        const SizedBox(height: AppSpacing.sm),
        _AbilityDropdown(
          label: 'Бонус +1',
          value: _minor,
          allowNone: true,
          onChanged: (Ability? value) => setState(() => _minor = value),
        ),
      ],
    );
  }
}

/// Свой класс: название, кость хитов, спасброски и таблица маны.
class _ClassSheet extends ConsumerStatefulWidget {
  const _ClassSheet();

  @override
  ConsumerState<_ClassSheet> createState() => _ClassSheetState();
}

class _ClassSheetState extends ConsumerState<_ClassSheet> {
  final TextEditingController _label = TextEditingController();
  int _hitDie = 8;
  Ability _firstSave = Ability.strength;
  Ability _secondSave = Ability.constitution;
  ManaKind _manaKind = ManaKind.none;
  String? _error;

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  void _changeFirst(Ability? value) {
    if (value == null) return;
    setState(() {
      if (value == _secondSave) _secondSave = _firstSave;
      _firstSave = value;
    });
  }

  void _changeSecond(Ability? value) {
    if (value == null) return;
    setState(() {
      if (value == _firstSave) _firstSave = _secondSave;
      _secondSave = value;
    });
  }

  Future<void> _save() async {
    final String label = _label.text.trim();
    if (label.isEmpty) {
      setState(() => _error = 'Впиши название класса');
      return;
    }

    final DndClass dndClass = await ref
        .read(contentCatalogRepositoryProvider)
        .addClass(
          label: label,
          hitDie: _hitDie,
          savingThrows: (_firstSave, _secondSave),
          manaKind: _manaKind,
        );
    if (!mounted) return;
    Navigator.of(context).pop(dndClass);
  }

  @override
  Widget build(BuildContext context) {
    return _SheetBody(
      title: 'Свой класс',
      error: _error,
      onSave: _save,
      children: <Widget>[
        _NameField(controller: _label, hint: 'Название класса'),
        const SizedBox(height: AppSpacing.sm),
        DropdownButtonFormField<int>(
          initialValue: _hitDie,
          decoration: const InputDecoration(labelText: 'Кость хитов'),
          dropdownColor: AppColors.surface2,
          style: AppTypography.bodyLarge,
          items: <DropdownMenuItem<int>>[
            for (final int die in <int>[6, 8, 10, 12])
              DropdownMenuItem<int>(value: die, child: Text('d$die')),
          ],
          onChanged: (int? value) => setState(() => _hitDie = value ?? _hitDie),
        ),
        const SizedBox(height: AppSpacing.sm),
        _AbilityDropdown(
          label: 'Спасбросок 1',
          value: _firstSave,
          onChanged: _changeFirst,
        ),
        const SizedBox(height: AppSpacing.sm),
        _AbilityDropdown(
          label: 'Спасбросок 2',
          value: _secondSave,
          onChanged: _changeSecond,
        ),
        const SizedBox(height: AppSpacing.sm),
        DropdownButtonFormField<ManaKind>(
          initialValue: _manaKind,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Мана'),
          dropdownColor: AppColors.surface2,
          style: AppTypography.bodyLarge,
          items: const <DropdownMenuItem<ManaKind>>[
            DropdownMenuItem<ManaKind>(
              value: ManaKind.none,
              child: Text('Не магический'),
            ),
            DropdownMenuItem<ManaKind>(
              value: ManaKind.fullCaster,
              child: Text('Магический'),
            ),
          ],
          onChanged: (ManaKind? value) =>
              setState(() => _manaKind = value ?? _manaKind),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          _manaKind == ManaKind.fullCaster
              ? 'Ячейки растут по таблице полного кастера SRD 5.2.1.'
              : 'Ячеек заклинаний нет: как у воина, варвара, монаха или плута.',
          style: AppTypography.bodyMedium,
        ),
      ],
    );
  }
}

/// Свой подкласс всегда привязан к уже выбранному классу.
class _SubclassSheet extends ConsumerStatefulWidget {
  const _SubclassSheet({required this.classId});

  final String classId;

  @override
  ConsumerState<_SubclassSheet> createState() => _SubclassSheetState();
}

class _SubclassSheetState extends ConsumerState<_SubclassSheet> {
  final TextEditingController _label = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final String label = _label.text.trim();
    if (label.isEmpty) {
      setState(() => _error = 'Впиши название подкласса');
      return;
    }

    final ({DndClass dndClass, Subclass subclass}) added = await ref
        .read(contentCatalogRepositoryProvider)
        .addSubclass(classId: widget.classId, label: label);
    if (!mounted) return;
    Navigator.of(context).pop(added);
  }

  @override
  Widget build(BuildContext context) {
    return _SheetBody(
      title: 'Свой подкласс',
      error: _error,
      onSave: _save,
      children: <Widget>[
        _NameField(controller: _label, hint: 'Название подкласса'),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Подкласс появится в выбранном классе и будет доступен '
          'всем будущим персонажам.',
          style: AppTypography.bodyMedium,
        ),
      ],
    );
  }
}
