import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_typography.dart';
import '../../../widgets/app_choice_chip.dart';
import '../../../widgets/section_label.dart';
import '../domain/ability.dart';
import '../domain/ability_roller.dart';
import '../domain/ability_scores.dart';
import '../domain/character.dart';
import '../domain/character_rules.dart';
import '../domain/content_catalog.dart';
import '../domain/dnd_class.dart';
import '../domain/race.dart';
import 'character_draft.dart';
import 'character_providers.dart';
import 'widgets/ability_roll_tile.dart';
import 'widgets/custom_content_sheet.dart';

/// Создание персонажа: имя, класс, раса, подраса и броски 4d6.
class CharacterCreateScreen extends ConsumerStatefulWidget {
  const CharacterCreateScreen({super.key, this.character});

  /// Не `null` — экран работает как редактор уже сохранённого персонажа.
  final Character? character;

  @override
  ConsumerState<CharacterCreateScreen> createState() =>
      _CharacterCreateScreenState();
}

class _CharacterCreateScreenState extends ConsumerState<CharacterCreateScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _backstory = TextEditingController();

  @override
  void initState() {
    super.initState();
    final Character? source = widget.character;
    if (source != null) {
      _name.text = source.name;
      _backstory.text = source.backstory;
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _backstory.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final int? id = await ref
        .read(characterDraftProvider(widget.character).notifier)
        .save();
    if (id == null || !mounted) return;

    Navigator.of(context).pop();
  }

  Future<void> _addClass(CharacterDraftNotifier notifier) async {
    final DndClass? created = await showCustomClassSheet(context);
    if (created == null || !mounted) return;
    notifier.selectClass(created);
  }

  Future<void> _addRace(CharacterDraftNotifier notifier) async {
    final Race? created = await showCustomRaceSheet(context);
    if (created == null || !mounted) return;
    notifier.selectRace(created);
  }

  Future<void> _addSubclass(
    CharacterDraftNotifier notifier,
    DndClass selected,
  ) async {
    final ({DndClass dndClass, Subclass subclass})? added =
        await showCustomSubclassSheet(context, classId: selected.id);
    if (added == null || !mounted) return;
    notifier.selectClassWithSubclass(added.dndClass, added.subclass);
  }

  @override
  Widget build(BuildContext context) {
    final CharacterDraft draft = ref.watch(
      characterDraftProvider(widget.character),
    );
    final CharacterDraftNotifier notifier = ref.read(
      characterDraftProvider(widget.character).notifier,
    );
    final contentCatalog = ref.watch(contentCatalogProvider);
    final catalog = contentCatalog.value ?? kBuiltInCatalog;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.character == null ? 'Новый персонаж' : 'Правка персонажа',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        children: <Widget>[
          const SectionLabel('Имя'),
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            cursorColor: AppColors.accent,
            style: AppTypography.bodyLarge,
            decoration: const InputDecoration(hintText: 'Имя героя'),
            onChanged: notifier.setName,
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionLabel('Предыстория'),
          TextField(
            controller: _backstory,
            minLines: 3,
            maxLines: 6,
            maxLength: 1000,
            textCapitalization: TextCapitalization.sentences,
            cursorColor: AppColors.accent,
            style: AppTypography.bodyLarge,
            decoration: const InputDecoration(
              hintText: 'Откуда герой, что его привело к приключениям',
              alignLabelWithHint: true,
            ),
            onChanged: notifier.setBackstory,
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionLabel('Класс'),
          ChoiceChipWrap<DndClass>(
            values: catalog.classes,
            selected: draft.dndClass,
            labelOf: (DndClass value) => value.label,
            onSelected: notifier.selectClass,
          ),
          _addButton('Свой класс', () => _addClass(notifier)),
          ..._subclassSection(draft, notifier, catalog),
          const SizedBox(height: AppSpacing.xl),
          const SectionLabel('Раса'),
          ChoiceChipWrap<Race>(
            values: catalog.races,
            selected: draft.race,
            labelOf: (Race value) => value.label,
            onSelected: notifier.selectRace,
          ),
          _addButton('Своя раса', () => _addRace(notifier)),
          ..._subraceSection(draft, notifier),
          ..._flexibleSection(draft, notifier),
          const SizedBox(height: AppSpacing.xl),
          SectionLabel(
            'Характеристики',
            trailing: TextButton(
              onPressed: notifier.reroll,
              child: const Text('Перебросить'),
            ),
          ),
          _AbilityGrid(
            rolls: draft.rolls,
            scores: draft.scores,
            showDice: widget.character == null,
          ),
          const SizedBox(height: AppSpacing.xl),
          _SummaryCard(draft: draft),
        ],
      ),
      bottomNavigationBar: _SaveBar(draft: draft, onSave: _save),
    );
  }

  /// Однотипная ссылка «добавить своё» под каждым справочником.
  Widget _addButton(String label, Future<void> Function() onPressed) {
    return Align(
      alignment: Alignment.centerLeft,
      child: TextButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.add_rounded),
        label: Text(label),
      ),
    );
  }

  /// Подкласс необязателен: в 5.1 он приходит на 3 уровне. Кнопка «свой»
  /// появляется сразу после выбора класса — даже если встроенных подклассов нет.
  List<Widget> _subclassSection(
    CharacterDraft draft,
    CharacterDraftNotifier notifier,
    ContentCatalog catalog,
  ) {
    final DndClass? selected = draft.dndClass;
    if (selected == null) return const <Widget>[];

    // Свой подкласс мог появиться после того, как черновик уже выбрал класс:
    // берём свежий экземпляр из каталога, а не старый снимок из черновика.
    final DndClass current = catalog.classByIdOrNull(selected.id) ?? selected;

    return <Widget>[
      const SizedBox(height: AppSpacing.lg),
      const SectionLabel('Подкласс'),
      if (current.hasSubclasses)
        ChoiceChipWrap<Subclass>(
          values: current.subclasses,
          selected: draft.subclass,
          labelOf: (Subclass value) => value.label,
          onSelected: notifier.selectSubclass,
        ),
      _addButton('Свой подкласс', () => _addSubclass(notifier, current)),
    ];
  }

  /// Подраса появляется только у рас, где она есть. Дварф без подрасы —
  /// это не «дварф по умолчанию», а незаполненный выбор.
  List<Widget> _subraceSection(
    CharacterDraft draft,
    CharacterDraftNotifier notifier,
  ) {
    final Race? race = draft.race;
    if (race == null || !race.hasSubraces) return const <Widget>[];

    return <Widget>[
      const SizedBox(height: AppSpacing.lg),
      const SectionLabel('Подраса'),
      ChoiceChipWrap<Subrace>(
        values: race.subraces,
        selected: draft.subrace,
        labelOf: (Subrace value) => value.label,
        onSelected: notifier.selectSubrace,
      ),
    ];
  }

  /// Плавающие +1 полуэльфа. Харизма заблокирована: +2 к ней уже в бонусах.
  List<Widget> _flexibleSection(
    CharacterDraft draft,
    CharacterDraftNotifier notifier,
  ) {
    final Race? race = draft.race;
    if (race == null || race.flexibleBonus == 0) return const <Widget>[];

    return <Widget>[
      const SizedBox(height: AppSpacing.lg),
      SectionLabel(
        '+1 к двум характеристикам',
        trailing: Text(
          '${draft.flexibleAbilities.length} из ${race.flexibleBonus}',
          style: AppTypography.bodyMedium,
        ),
      ),
      ChoiceChipWrap<Ability>(
        values: Ability.values,
        selected: null,
        labelOf: (Ability value) => value.label,
        isSelected: draft.flexibleAbilities.contains,
        isEnabled: (Ability value) => !race.flexibleExcluded.contains(value),
        onSelected: notifier.toggleFlexible,
      ),
    ];
  }
}

/// Сетка 2×3: шесть характеристик делятся ровно на две колонки.
class _AbilityGrid extends StatelessWidget {
  const _AbilityGrid({
    required this.rolls,
    required this.scores,
    required this.showDice,
  });

  final AbilityRolls rolls;
  final AbilityScores scores;
  final bool showDice;

  @override
  Widget build(BuildContext context) {
    final List<Widget> rows = <Widget>[];

    for (int index = 0; index < Ability.values.length; index += 2) {
      final Ability left = Ability.values[index];
      final Ability right = Ability.values[index + 1];

      if (rows.isNotEmpty) rows.add(const SizedBox(height: AppSpacing.xs));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(
                child: AbilityRollTile(
                  ability: left,
                  roll: rolls[left],
                  modifier: scores.modifier(left),
                  showDice: showDice,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: AbilityRollTile(
                  ability: right,
                  roll: rolls[right],
                  modifier: scores.modifier(right),
                  showDice: showDice,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(children: rows);
  }
}

/// Итог до сохранения: хиты, кость и бонус мастерства.
class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.draft});

  final CharacterDraft draft;

  @override
  Widget build(BuildContext context) {
    final DndClass? dndClass = draft.dndClass;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: AppRadii.allMd,
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _Metric(label: 'ХИТЫ', value: '${draft.maxHitPoints}'),
          _Metric(label: 'КОСТЬ', value: dndClass?.hitDiceLabel ?? '—'),
          _Metric(
            label: 'МАСТЕРСТВО',
            value: CharacterRules.signed(
              CharacterRules.proficiencyBonus(draft.level),
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.labelSmall,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(value, style: AppTypography.titleLarge),
        ],
      ),
    );
  }
}

/// Нижняя панель: кнопка и причина, по которой она неактивна.
class _SaveBar extends StatelessWidget {
  const _SaveBar({required this.draft, required this.onSave});

  final CharacterDraft draft;
  final Future<void> Function() onSave;

  @override
  Widget build(BuildContext context) {
    final String? reason = draft.incompleteReason;

    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (reason != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Text(
                reason,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ElevatedButton(
            onPressed: reason == null ? onSave : null,
            child: const Text('Сохранить персонажа'),
          ),
        ],
      ),
    );
  }
}
