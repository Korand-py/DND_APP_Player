import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/resource_providers.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_spacing.dart';
import '../../../../theme/app_typography.dart';
import '../../domain/character.dart';
import '../../domain/mana_progression.dart';
import '../../domain/spell.dart';
import '../../domain/spell_catalog.dart';
import '../../domain/spell_progression.dart';
import '../character_providers.dart';

/// Возвращает плоский индекс потраченной ячейки или `null`, если ячеек нет.
/// Заговоры ячейку не тратят и возвращают `-1`.
typedef SlotSpender = int? Function(int spellLevel);

Future<void> showSpellbookSheet(
  BuildContext context, {
  required Character character,
  required List<SpellSlotGroup> spellSlots,
  required CharacterResourceKey resourceKey,
  required SlotSpender onSpendSlot,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) => SpellbookSheet(
      character: character,
      spellSlots: spellSlots,
      resourceKey: resourceKey,
      onSpendSlot: onSpendSlot,
    ),
  );
}

class SpellbookSheet extends ConsumerStatefulWidget {
  const SpellbookSheet({
    super.key,
    required this.character,
    required this.spellSlots,
    required this.resourceKey,
    required this.onSpendSlot,
  });

  final Character character;
  final List<SpellSlotGroup> spellSlots;
  final CharacterResourceKey resourceKey;
  final SlotSpender onSpendSlot;

  @override
  ConsumerState<SpellbookSheet> createState() => _SpellbookSheetState();
}

class _SpellbookSheetState extends ConsumerState<SpellbookSheet> {
  late final TextEditingController _search;
  Set<String> _selected = <String>{};
  int _tab = 0;
  bool _selectionSynced = false;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController();
    _search.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _toggle(Spell spell, int used, int limit) async {
    final int? id = widget.character.id;
    if (id == null) return;
    if (!_selectionSynced) {
      _message('Заклинания ещё загружаются');
      return;
    }
    final bool isSelected = _selected.contains(spell.id);
    if (!isSelected && used >= limit) {
      _message('Лимит выбора исчерпан');
      return;
    }
    final Set<String> next = <String>{..._selected};
    if (isSelected) {
      next.remove(spell.id);
    } else {
      next.add(spell.id);
    }
    setState(() => _selected = next);
    await ref.read(spellSelectionRepositoryProvider).replace(id, next);
  }

  void _use(Spell spell) {
    if (spell.isCantrip) {
      _message('Заговор не тратит ячейку заклинания');
      return;
    }
    final int? cell = widget.onSpendSlot(spell.level);
    if (cell == null) {
      _message('Нет свободной ячейки ${spell.level} круга или выше');
      return;
    }
    final int circle = ManaProgression.circleOfFlatIndex(
      widget.spellSlots,
      cell,
    );
    _message('Потрачена ячейка $circle круга');
  }

  List<Spell> _matching(List<Spell> spells) {
    final String query = _search.text.trim().toLowerCase();
    if (query.isEmpty) return spells;
    return spells
        .where(
          (Spell spell) =>
              spell.name.toLowerCase().contains(query) ||
              spell.englishName.toLowerCase().contains(query),
        )
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final SpellCatalog catalog = ref.watch(spellCatalogProvider);
    final Set<int> filled =
        ref
            .watch(characterResourcesProvider(widget.resourceKey))
            .value
            ?.availableCells ??
        <int>{};
    final Character character = widget.character;
    final int? characterId = character.id;
    if (characterId != null) {
      ref.listen<AsyncValue<Set<String>>>(spellSelectionProvider(characterId), (
        AsyncValue<Set<String>>? previous,
        AsyncValue<Set<String>> next,
      ) {
        next.whenData((Set<String> value) {
          if (!mounted) return;
          setState(() {
            _selected = <String>{...value};
            _selectionSynced = true;
          });
        });
      });
      final AsyncValue<Set<String>> selectedAsync = ref.watch(
        spellSelectionProvider(characterId),
      );
      if (!_selectionSynced) {
        selectedAsync.whenData((Set<String> value) {
          _selected = <String>{...value};
          _selectionSynced = true;
        });
      }
    }
    final List<Spell> available = SpellProgression.available(
      catalog,
      character.dndClass,
      character.subclass,
      character.level,
      widget.spellSlots,
    );
    final List<Spell> always = SpellProgression.alwaysPrepared(
      character.dndClass,
      character.subclass,
      character.level,
    ).map((spell) => catalog.byId(spell.spellId)).whereType<Spell>().toList();
    final List<Spell> cantrips = _matching(
      available.where((Spell spell) => spell.isCantrip).toList(),
    );
    final List<Spell> spells = _matching(
      available.where((Spell spell) => !spell.isCantrip).toList(),
    );
    final Map<String, Spell> bookById = <String, Spell>{
      for (final Spell spell in always) spell.id: spell,
      for (final Spell spell in available)
        if (_selected.contains(spell.id)) spell.id: spell,
    };
    final List<Spell> book = _matching(
      bookById.values.toList()..sort(
        (Spell a, Spell b) => a.level == b.level
            ? a.name.compareTo(b.name)
            : a.level.compareTo(b.level),
      ),
    );
    final int count = _itemCount(cantrips, spells, book);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.88,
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
            _SpellbookHeader(
              character: character,
              available: available,
              selected: _selected,
              always: always,
            ),
            const SizedBox(height: AppSpacing.xs),
            _SlotStrip(slots: widget.spellSlots, filled: filled),
            const SizedBox(height: AppSpacing.xs),
            _Tabs(
              index: _tab,
              onChanged: (int value) => setState(() => _tab = value),
            ),
            const SizedBox(height: AppSpacing.xs),
            _SearchField(controller: _search),
            const SizedBox(height: AppSpacing.xs),
            Flexible(
              child: count == 0
                  ? const _EmptySpells()
                  : ListView.builder(
                      itemCount: count,
                      itemBuilder: (BuildContext context, int index) => _cardAt(
                        context,
                        index,
                        cantrips,
                        spells,
                        book,
                        available,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  int _itemCount(List<Spell> cantrips, List<Spell> spells, List<Spell> book) {
    return switch (_tab) {
      0 => cantrips.length,
      1 => spells.length,
      _ => book.length,
    };
  }

  Widget _cardAt(
    BuildContext context,
    int index,
    List<Spell> cantrips,
    List<Spell> spells,
    List<Spell> book,
    List<Spell> available,
  ) {
    if (_tab == 2) {
      final Spell spell = book[index];
      final bool isAlways = SpellProgression.alwaysPrepared(
        widget.character.dndClass,
        widget.character.subclass,
        widget.character.level,
      ).any((spellInfo) => spellInfo.spellId == spell.id);
      return _SpellCard(
        spell: spell,
        badge: isAlways ? 'Подкласс' : null,
        actionLabel: 'Использовать',
        onAction: () => _use(spell),
      );
    }

    final List<Spell> list = _tab == 0 ? cantrips : spells;
    final Spell spell = list[index];
    final (int cantripLimit, int spellLimit) = SpellProgression.limits(
      widget.character.dndClass,
      widget.character.level,
    );
    final int limit = _tab == 0 ? cantripLimit : spellLimit;
    final int cantripCount = available
        .where((Spell value) => value.isCantrip && _selected.contains(value.id))
        .length;
    final Set<String> alwaysIds = SpellProgression.alwaysPrepared(
      widget.character.dndClass,
      widget.character.subclass,
      widget.character.level,
    ).map((spell) => spell.spellId).toSet();
    final Set<String> cantripIds = available
        .where((Spell value) => value.isCantrip)
        .map((Spell value) => value.id)
        .toSet();
    final int used = _tab == 0
        ? cantripCount
        : _selected
              .where(
                (String id) =>
                    !cantripIds.contains(id) && !alwaysIds.contains(id),
              )
              .length;
    final bool isSelected = _selected.contains(spell.id);
    return _SpellCard(
      spell: spell,
      selected: isSelected,
      actionLabel: isSelected ? 'Снять' : 'Выбрать',
      disabled: !isSelected && used >= limit,
      onAction: () => _toggle(spell, used, limit),
    );
  }
}

class _SpellbookHeader extends StatelessWidget {
  const _SpellbookHeader({
    required this.character,
    required this.available,
    required this.selected,
    required this.always,
  });

  final Character character;
  final List<Spell> available;
  final Set<String> selected;
  final List<Spell> always;

  @override
  Widget build(BuildContext context) {
    final (int cantripLimit, int spellLimit) = SpellProgression.limits(
      character.dndClass,
      character.level,
    );
    final Set<String> cantripIds = available
        .where((Spell spell) => spell.isCantrip)
        .map((Spell spell) => spell.id)
        .toSet();
    final Set<String> alwaysIds = always.map((Spell spell) => spell.id).toSet();
    final int cantrips = selected.where(cantripIds.contains).length;
    final int spells = selected
        .where(
          (String id) => !cantripIds.contains(id) && !alwaysIds.contains(id),
        )
        .length;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text('Книга заклинаний', style: AppTypography.titleLarge),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                '${character.classLabel} · ${character.level} уровень',
                style: AppTypography.bodyMedium,
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xs,
              vertical: AppSpacing.xxs,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface1,
              borderRadius: AppRadii.allSm,
              border: Border.all(color: AppColors.divider, width: 0.5),
            ),
            child: Text(
              'ЗАГОВОРЫ $cantrips/$cantripLimit '
              '· ЗАКЛИНАНИЯ $spells/$spellLimit',
              style: AppTypography.labelSmall,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}

/// Остаток ячеек по кругам — обновляется сразу после нажатия «Использовать».
class _SlotStrip extends StatelessWidget {
  const _SlotStrip({required this.slots, required this.filled});

  final List<SpellSlotGroup> slots;
  final Set<int> filled;

  @override
  Widget build(BuildContext context) {
    if (slots.isEmpty) return const SizedBox.shrink();

    int first = 0;
    final List<Widget> chips = <Widget>[];
    for (final SpellSlotGroup group in slots) {
      int left = 0;
      for (int cell = 0; cell < group.count; cell++) {
        if (filled.contains(first + cell)) left++;
      }
      first += group.count;
      chips.add(
        _Chip(
          label: '${group.level} круг: $left/${group.count}',
          color: left == 0 ? AppColors.textMuted : AppColors.accent,
        ),
      );
    }
    return Wrap(
      spacing: AppSpacing.xxs,
      runSpacing: AppSpacing.xxs,
      children: chips,
    );
  }
}

class _Tabs extends StatelessWidget {
  const _Tabs({required this.index, required this.onChanged});

  final int index;
  final ValueChanged<int> onChanged;

  static const List<String> _labels = <String>[
    'Заговоры',
    'Заклинания',
    'Моя книга',
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        for (int i = 0; i < _labels.length; i++)
          Expanded(
            child: _TabButton(
              label: _labels[i],
              active: i == index,
              onTap: () => onChanged(i),
            ),
          ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: active ? AppColors.accent : AppColors.border,
                width: active ? 2 : 0.5,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: active
                ? AppTypography.titleMedium.copyWith(color: AppColors.accent)
                : AppTypography.bodyMedium,
          ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: AppTypography.bodyLarge,
      cursorColor: AppColors.accent,
      decoration: InputDecoration(
        hintText: 'Поиск заклинания',
        hintStyle: AppTypography.bodyMedium,
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: AppColors.textMuted,
        ),
        isDense: true,
        filled: true,
        fillColor: AppColors.surface1,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadii.allSm,
          borderSide: const BorderSide(color: AppColors.border, width: 0.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadii.allSm,
          borderSide: const BorderSide(color: AppColors.accent, width: 1),
        ),
      ),
    );
  }
}

class _SpellCard extends StatelessWidget {
  const _SpellCard({
    required this.spell,
    required this.actionLabel,
    required this.onAction,
    this.selected = false,
    this.disabled = false,
    this.badge,
  });

  final Spell spell;
  final String actionLabel;
  final VoidCallback onAction;
  final bool selected;
  final bool disabled;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.xs),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: selected ? AppColors.accentSoft : AppColors.surface1,
        borderRadius: AppRadii.allMd,
        border: Border.all(
          color: selected ? AppColors.accentLine : AppColors.divider,
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Text(spell.name, style: AppTypography.titleMedium),
              ),
              if (badge != null) _Chip(label: badge!, color: AppColors.accent),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            '${spell.circleLabel} · ${spell.school.label}',
            style: AppTypography.labelSmall,
          ),
          const SizedBox(height: AppSpacing.xs),
          _SpellDetails(spell: spell),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: AppSpacing.xxxl,
            child: FilledButton(
              onPressed: disabled ? null : onAction,
              style: FilledButton.styleFrom(
                backgroundColor: selected
                    ? AppColors.surface3
                    : AppColors.accent,
                foregroundColor: selected
                    ? AppColors.textPrimary
                    : AppColors.onAccent,
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadii.allSm,
                ),
              ),
              child: Text(actionLabel, style: AppTypography.labelLarge),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpellDetails extends StatelessWidget {
  const _SpellDetails({required this.spell});

  final Spell spell;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _Detail(label: 'Время', value: spell.castingTime),
        _Detail(label: 'Дистанция', value: spell.range),
        _Detail(label: 'Компоненты', value: spell.components),
        _Detail(label: 'Длительность', value: spell.duration),
        if (spell.concentration || spell.ritual)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xxs),
            child: Wrap(
              spacing: AppSpacing.xxs,
              children: <Widget>[
                if (spell.concentration) const _Chip(label: 'Концентрация'),
                if (spell.ritual) const _Chip(label: 'Ритуал'),
              ],
            ),
          ),
        const SizedBox(height: AppSpacing.xs),
        Text(spell.description, style: AppTypography.bodyMedium),
        if (spell.higherLevels.isNotEmpty) ...<Widget>[
          const SizedBox(height: AppSpacing.xs),
          Text(
            'На больших кругах: ${spell.higherLevels}',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
          ),
        ],
      ],
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
      child: RichText(
        text: TextSpan(
          children: <TextSpan>[
            TextSpan(text: '$label: ', style: AppTypography.labelSmall),
            TextSpan(text: value, style: AppTypography.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, this.color = AppColors.textMuted});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xxs,
        vertical: AppSpacing.xxs / 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface3,
        borderRadius: AppRadii.allPill,
      ),
      child: Text(
        label,
        style: AppTypography.labelSmall.copyWith(color: color),
      ),
    );
  }
}

class _EmptySpells extends StatelessWidget {
  const _EmptySpells();

  @override
  Widget build(BuildContext context) {
    final bool compact = MediaQuery.sizeOf(context).width < 360;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: compact ? AppSpacing.md : AppSpacing.xxl,
      ),
      child: Column(
        children: <Widget>[
          Icon(
            Icons.menu_book_outlined,
            size: compact ? AppSpacing.xl : AppSpacing.huge,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Здесь пока пусто. Выбери заклинания на вкладках выше.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium,
          ),
        ],
      ),
    );
  }
}
