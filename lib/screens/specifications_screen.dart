import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/resource_providers.dart';
import '../features/character/domain/ability.dart';
import '../features/character/domain/character.dart';
import '../features/character/domain/character_resources.dart';
import '../features/character/domain/character_rules.dart';
import '../features/character/domain/class_features.dart';
import '../features/character/domain/combat_stats.dart';
import '../features/character/domain/mana_progression.dart';
import '../features/character/domain/rest_rules.dart';
import '../features/character/domain/skill.dart';
import '../features/character/presentation/active_character.dart';
import '../features/character/presentation/character_create_screen.dart';
import '../features/character/presentation/character_providers.dart';
import '../features/character/presentation/widgets/backstory_sheet.dart';
import '../features/character/presentation/widgets/confirm_delete.dart';
import '../features/character/presentation/widgets/spellbook_sheet.dart';
import '../features/inventory/presentation/inventory_sheet.dart';
import '../screens/dice_screen.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/roll_button.dart';
import '../widgets/section_label.dart';

/// Шесть иконок в шапке должны влезать в 320 px: 36×48 вместо 48×48.
const BoxConstraints _headerButtonBox = BoxConstraints.tightFor(
  width: AppSpacing.xxl + AppSpacing.xxs,
  height: AppSpacing.huge,
);

/// Вкладка персонажа: выбор (если несколько), затем лист с бросками.
class SpecificationsScreen extends ConsumerStatefulWidget {
  const SpecificationsScreen({super.key, this.onRollRequest});

  /// Если задан, бросок открывается во вкладке кубиков (меню остаётся видно).
  final void Function({required String label, required int modifier})?
  onRollRequest;

  @override
  ConsumerState<SpecificationsScreen> createState() =>
      _SpecificationsScreenState();
}

class _SpecificationsScreenState extends ConsumerState<SpecificationsScreen> {
  int? _pickedId;

  void _openCreate() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => const CharacterCreateScreen()),
    );
  }

  void _openEdit(Character character) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => CharacterCreateScreen(character: character),
      ),
    );
  }

  /// Правка истории прямо в листе: карандаш рядом с заголовком секции.
  Future<void> _editBackstory(Character character) async {
    final int? id = character.id;
    if (id == null) return;

    final String? text = await showBackstorySheet(
      context,
      initial: character.backstory,
    );
    if (text == null || !mounted) return;
    await ref.read(characterRepositoryProvider).setBackstory(id, text);
  }

  void _pick(Character character) {
    final int? id = character.id;
    if (id != null) {
      ref.read(activeCharacterIdProvider.notifier).select(id);
    }
    setState(() => _pickedId = id);
  }

  /// Удаление с главного экрана: подтверждение, запись в базу, сброс выбора.
  ///
  /// `activeCharacterProvider` сам подменит удалённого следующего, но локальный
  /// `_pickedId` надо сбросить явно — иначе он продолжит ссылаться на пустоту.
  Future<void> _delete(Character character) async {
    final int? id = character.id;
    if (id == null) return;

    final bool confirmed = await confirmDelete(context, character.name);
    if (!confirmed || !mounted) return;

    await ref.read(characterRepositoryProvider).delete(id);
    if (!mounted) return;

    if (_pickedId == id) {
      ref.read(activeCharacterIdProvider.notifier).clear();
      setState(() => _pickedId = null);
    }
  }

  /// Инвентарь привязан к текущему персонажу: сила задаёт лимит в фунтах.
  void _openInventory(Character character) {
    final int? id = character.id;
    if (id == null) return;
    showInventorySheet(
      context,
      characterId: id,
      strength: character.scores.strength,
    );
  }

  /// Уровень хранится в базе: хиты и ячейки маны вычисляются из него.
  Future<void> _setLevel(Character character, int level) async {
    final int? id = character.id;
    if (id == null) return;
    await ref.read(characterRepositoryProvider).setLevel(id, level);
  }

  Future<void> _setCoins(
    Character character, {
    required int copper,
    required int silver,
    required int electrum,
    required int gold,
    required int platinum,
  }) async {
    final int? id = character.id;
    if (id == null) return;
    await ref
        .read(characterRepositoryProvider)
        .setCoins(
          id,
          copper: copper,
          silver: silver,
          electrum: electrum,
          gold: gold,
          platinum: platinum,
        );
  }

  void _openRoll({required String label, required int modifier}) {
    final void Function({required String label, required int modifier})?
    onRollRequest = widget.onRollRequest;
    if (onRollRequest != null) {
      onRollRequest(label: label, modifier: modifier);
      return;
    }
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DiceScreen(rollLabel: label, rollModifier: modifier),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<Character>> characters = ref.watch(
      charactersProvider,
    );

    return SafeArea(
      child: characters.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.accent),
        ),
        error: (Object error, StackTrace stack) => _TabMessage(
          title: 'Не удалось загрузить персонажей',
          message: '$error',
          actionLabel: 'Повторить',
          onAction: () => ref.invalidate(charactersProvider),
        ),
        data: (List<Character> items) {
          if (items.isEmpty) {
            return _EmptyCharacterState(onCreate: _openCreate);
          }

          final Character? active = ref.watch(activeCharacterProvider);
          final bool mustPick = items.length > 1 && _pickedId == null;
          final Character? shown = mustPick
              ? null
              : _resolveShown(items, active, _pickedId);

          if (shown == null) {
            return _CharacterPicker(
              items: items,
              onPick: _pick,
              onCreate: _openCreate,
            );
          }

          return _CharacterSheetTab(
            character: shown,
            hasMany: items.length > 1,
            onChangeCharacter: () => setState(() => _pickedId = null),
            onCreate: _openCreate,
            onEdit: () => _openEdit(shown),
            onEditBackstory: () => _editBackstory(shown),
            onOpenInventory: () => _openInventory(shown),
            onDelete: () => _delete(shown),
            onRoll: _openRoll,
            onLevelChanged: (int level) => _setLevel(shown, level),
            onCoinsChanged:
                ({
                  required int copper,
                  required int silver,
                  required int electrum,
                  required int gold,
                  required int platinum,
                }) => _setCoins(
                  shown,
                  copper: copper,
                  silver: silver,
                  electrum: electrum,
                  gold: gold,
                  platinum: platinum,
                ),
          );
        },
      ),
    );
  }

  Character? _resolveShown(
    List<Character> items,
    Character? active,
    int? pickedId,
  ) {
    if (pickedId != null) {
      for (final Character c in items) {
        if (c.id == pickedId) return c;
      }
    }
    return active ?? items.first;
  }
}

class _CharacterPicker extends StatelessWidget {
  const _CharacterPicker({
    required this.items,
    required this.onPick,
    required this.onCreate,
  });

  final List<Character> items;
  final ValueChanged<Character> onPick;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text('Выберите персонажа', style: AppTypography.headlineMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Сначала выберите героя, затем откроется его лист.',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (BuildContext context, int index) =>
                  const SizedBox(height: AppSpacing.sm),
              itemBuilder: (BuildContext context, int index) {
                final Character character = items[index];
                return _PickTile(
                  character: character,
                  onTap: () => onPick(character),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          RollButton(label: 'Создать персонажа', onPressed: onCreate),
        ],
      ),
    );
  }
}

class _PickTile extends StatelessWidget {
  const _PickTile({required this.character, required this.onTap});

  final Character character;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface1,
      borderRadius: AppRadii.allMd,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadii.allMd,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: AppRadii.allMd,
            border: Border.all(color: AppColors.divider, width: 0.5),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      character.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      '${character.classLabel} · ${character.originLabel}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

typedef CoinsChanged = void Function({
  required int copper,
  required int silver,
  required int electrum,
  required int gold,
  required int platinum,
});

class _CharacterSheetTab extends ConsumerStatefulWidget {
  const _CharacterSheetTab({
    required this.character,
    required this.hasMany,
    required this.onChangeCharacter,
    required this.onCreate,
    required this.onEdit,
    required this.onEditBackstory,
    required this.onOpenInventory,
    required this.onDelete,
    required this.onRoll,
    required this.onLevelChanged,
    required this.onCoinsChanged,
  });

  final Character character;
  final bool hasMany;
  final VoidCallback onChangeCharacter;
  final VoidCallback onCreate;
  final VoidCallback onEdit;
  final VoidCallback onEditBackstory;
  final VoidCallback onOpenInventory;
  final VoidCallback onDelete;
  final void Function({required String label, required int modifier}) onRoll;
  final ValueChanged<int> onLevelChanged;
  final CoinsChanged onCoinsChanged;

  @override
  ConsumerState<_CharacterSheetTab> createState() => _CharacterSheetTabState();
}

class _CharacterSheetTabState extends ConsumerState<_CharacterSheetTab> {
  late int _level;

  /// Уровень держим локально между тапами: DB-стрим придёт кадром позже,
  /// а два быстрых нажатия «+» должны дать 3-й уровень, а не дважды 2-й.
  int get _cellCount => ManaProgression.totalCells(
    ManaProgression.slotsFor(widget.character.dndClass.manaKind, _level),
  );

  List<SpellSlotGroup> get _spellSlots =>
      ManaProgression.slotsFor(widget.character.dndClass.manaKind, _level);

  @override
  void initState() {
    super.initState();
    _level = widget.character.level;
  }

  @override
  void didUpdateWidget(covariant _CharacterSheetTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.character.id != widget.character.id ||
        oldWidget.character.level != widget.character.level) {
      _level = widget.character.level;
    }
  }

  CharacterResourceKey? get _resourceKey {
    final int? id = widget.character.id;
    return id == null ? null : (characterId: id, cellCount: _cellCount);
  }

  CharacterResources _readResources() {
    final CharacterResourceKey? key = _resourceKey;
    if (key == null) return CharacterResources.fresh(0);
    return ref.read(characterResourcesProvider(key)).value ??
        CharacterResources.fresh(key.characterId, cellCount: key.cellCount);
  }

  /// Все изменения идут через один notifier: быстрое нажатие считается от
  /// актуального состояния, а не от кадра, который ещё не пришёл из базы.
  Future<void> _apply(
    CharacterResources Function(CharacterResources) change,
  ) async {
    final CharacterResourceKey? key = _resourceKey;
    if (key == null) return;
    await ref.read(characterResourcesProvider(key).notifier).apply(change);
  }

  void _changeHp(int delta) {
    final int max = widget.character.maxHitPoints;
    _apply(
      (CharacterResources r) =>
          r.copyWith(currentHp: (r.hpOr(max) + delta).clamp(0, max)),
    );
  }

  void _changeLevel(int delta) {
    final int next = (_level + delta).clamp(
      ManaProgression.minLevel,
      ManaProgression.maxLevel,
    );
    if (next == _level) return;
    setState(() => _level = next);
    widget.onLevelChanged(next);
  }

  /// Пилюли ±10 возвращают первую доступную ячейку или тратят последнюю.
  void _changeMana(int delta) {
    _apply((CharacterResources r) {
      final Set<int> next = <int>{...r.availableCells};
      if (delta > 0) {
        for (int i = 0; i < _cellCount; i++) {
          if (!next.contains(i)) {
            next.add(i);
            break;
          }
        }
      } else {
        for (int i = _cellCount - 1; i >= 0; i--) {
          if (next.remove(i)) break;
        }
      }
      return r.copyWith(availableCells: next);
    });
  }

  void _changeRage(int delta) {
    final int max = widget.character.rageMax;
    if (max <= 0) return;
    _apply(
      (CharacterResources r) =>
          r.copyWith(rageUsed: (r.rageUsed - delta).clamp(0, max)),
    );
  }

  /// Тап переключает только нажатый сегмент, остальные не трогает.
  void _toggleCell(int flatIndex) {
    _apply((CharacterResources r) {
      final Set<int> next = <int>{...r.availableCells};
      if (!next.remove(flatIndex)) next.add(flatIndex);
      return r.copyWith(availableCells: next);
    });
  }

  /// Правило SRD: можно использовать ячейку того же или высшего круга.
  /// Возвращаем плоский индекс, чтобы книжка показала сообщение.
  int? _spendSlot(int spellLevel) {
    if (spellLevel == 0) return -1;

    final Set<int> available = _readResources().availableCells;
    int first = 0;
    for (final SpellSlotGroup group in _spellSlots) {
      if (group.level >= spellLevel) {
        for (int cell = 0; cell < group.count; cell++) {
          final int flat = first + cell;
          if (available.contains(flat)) {
            _apply(
              (CharacterResources r) => r.copyWith(
                availableCells: <int>{...r.availableCells}..remove(flat),
              ),
            );
            return flat;
          }
        }
      }
      first += group.count;
    }
    return null;
  }

  Future<void> _openSpellbook() async {
    final CharacterResourceKey? key = _resourceKey;
    if (key == null) return;
    await showSpellbookSheet(
      context,
      character: widget.character,
      spellSlots: _spellSlots,
      resourceKey: key,
      onSpendSlot: _spendSlot,
    );
  }

  /// Короткий отдых ничего не лечит. Длинный требует подтверждения: он
  /// возвращает хиты, ячейки и сбрасывает состояния.
  Future<void> _rest({required bool long}) async {
    if (!long) {
      await _apply(
        (CharacterResources r) => RestRules.shortRest(widget.character, r),
      );
      return;
    }
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface2,
        title: const Text('Длинный отдых?'),
        content: const Text(
          'Хиты и ячейки восстановятся полностью, состояния сбросятся. '
          'Вернётся половина потраченных костей хитов.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Отдых'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await _apply(
      (CharacterResources r) => RestRules.longRest(widget.character, r),
    );
  }

  void _spendHitDie() {
    _apply(
      (CharacterResources r) => RestRules.spendHitDie(widget.character, r),
    );
  }

  void _toggleCondition(String id) {
    _apply((CharacterResources r) {
      final Set<String> next = <String>{...r.conditions};
      if (!next.remove(id)) next.add(id);
      return r.copyWith(conditions: next);
    });
  }

  /// Владениями класса из SRD управлять нельзя — только выбор «выбери N».
  void _toggleSkill(String id) {
    if (Skills.baseProficiencies(widget.character.dndClass).contains(id)) {
      return;
    }
    final int limit = Skills.choices(widget.character.dndClass.id);
    if (limit == 0) return;
    _apply((CharacterResources r) {
      final Set<String> next = <String>{...r.proficientSkills};
      if (!next.remove(id) && next.length >= limit) return r;
      return r.copyWith(proficientSkills: next);
    });
  }

  void _changeDeathSave({required bool success, required int delta}) {
    _apply(
      (CharacterResources r) => r.copyWith(
        deathSuccesses: success
            ? (r.deathSuccesses + delta).clamp(0, 3)
            : r.deathSuccesses,
        deathFailures: success
            ? r.deathFailures
            : (r.deathFailures + delta).clamp(0, 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Character character = widget.character;
    final CharacterResourceKey? key = _resourceKey;
    final CharacterResources resources = key == null
        ? CharacterResources.fresh(0)
        : ref.watch(characterResourcesProvider(key)).value ??
              CharacterResources.fresh(
                key.characterId,
                cellCount: key.cellCount,
              );
    final CharacterResources fitted = resources.withCellCount(_cellCount);
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.sm,
            AppSpacing.xs,
            AppSpacing.sm,
            0,
          ),
          child: Row(
            children: <Widget>[
              if (widget.hasMany)
                IconButton(
                  onPressed: widget.onChangeCharacter,
                  tooltip: 'Выбрать персонажа',
                  iconSize: AppSpacing.lg,
                  padding: EdgeInsets.zero,
                  constraints: _headerButtonBox,
                  icon: const Icon(Icons.switch_account_outlined),
                ),
              Expanded(
                child: Text(
                  'Лист персонажа',
                  textAlign: TextAlign.center,
                  style: AppTypography.labelSmall,
                ),
              ),
              IconButton(
                onPressed: _openSpellbook,
                tooltip: 'Заклинания',
                iconSize: AppSpacing.lg,
                padding: EdgeInsets.zero,
                constraints: _headerButtonBox,
                icon: const Icon(Icons.menu_book_outlined),
              ),
              IconButton(
                onPressed: widget.onOpenInventory,
                tooltip: 'Инвентарь',
                iconSize: AppSpacing.lg,
                padding: EdgeInsets.zero,
                constraints: _headerButtonBox,
                icon: const Icon(Icons.backpack_outlined),
              ),
              IconButton(
                onPressed: widget.onEdit,
                tooltip: 'Редактировать персонажа',
                iconSize: AppSpacing.lg,
                padding: EdgeInsets.zero,
                constraints: _headerButtonBox,
                icon: const Icon(Icons.edit_note_outlined),
              ),
              IconButton(
                onPressed: widget.onDelete,
                tooltip: 'Удалить персонажа',
                iconSize: AppSpacing.lg,
                padding: EdgeInsets.zero,
                constraints: _headerButtonBox,
                icon: const Icon(Icons.delete_outline_rounded),
              ),
              IconButton(
                onPressed: widget.onCreate,
                tooltip: 'Создать персонажа',
                iconSize: AppSpacing.lg,
                padding: EdgeInsets.zero,
                constraints: _headerButtonBox,
                icon: const Icon(Icons.person_add_outlined),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xl,
            ),
            children: <Widget>[
              _SheetHeader(
                character: character,
                level: _level,
                hp: fitted.hpOr(character.maxHitPoints),
                hpMax: character.maxHitPoints,
                mana:
                    fitted.availableCells.length * ManaProgression.manaPerCell,
                manaMax: _cellCount * ManaProgression.manaPerCell,
                filledCells: fitted.availableCells,
                spellSlots: _spellSlots,
                rageUsed: fitted.rageUsed,
                onHpMinus: () => _changeHp(-1),
                onHpPlus: () => _changeHp(1),
                onManaMinus: () => _changeMana(-ManaProgression.manaPerCell),
                onManaPlus: () => _changeMana(ManaProgression.manaPerCell),
                onCellTap: _toggleCell,
                onRageMinus: () => _changeRage(-1),
                onRagePlus: () => _changeRage(1),
                onLevelMinus: () => _changeLevel(-1),
                onLevelPlus: () => _changeLevel(1),
              ),
              const SizedBox(height: AppSpacing.sm),
              SectionLabel(
                'Предыстория',
                trailing: IconButton(
                  onPressed: widget.onEditBackstory,
                  tooltip: 'Редактировать историю',
                  icon: const Icon(Icons.edit_outlined, size: 20),
                ),
              ),
              _Card(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Text(
                      character.backstory.isEmpty
                          ? 'Не указана'
                          : character.backstory,
                      style: AppTypography.bodyLarge.copyWith(
                        color: character.backstory.isEmpty
                            ? AppColors.textMuted
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              _RestActions(
                character: character,
                resources: fitted,
                onShortRest: () => _rest(long: false),
                onLongRest: () => _rest(long: true),
                onSpendHitDie: _spendHitDie,
              ),
              const SizedBox(height: AppSpacing.xl),
              const SectionLabel('Состояния'),
              _ConditionsCard(
                resources: fitted,
                onToggle: _toggleCondition,
                onDeathSave: _changeDeathSave,
              ),
              const SizedBox(height: AppSpacing.xl),
              const SectionLabel('Кошелёк'),
              _CoinsCard(
                character: character,
                onChanged: widget.onCoinsChanged,
              ),
              const SizedBox(height: AppSpacing.xl),
              if (ClassFeatures.forClass(
                character.dndClass,
                subclassId: character.subclass?.id,
                level: _level,
              ).isNotEmpty) ...<Widget>[
                const SizedBox(height: AppSpacing.xl),
                const SectionLabel('Умения класса'),
                _FeaturesCard(
                  features: ClassFeatures.forClass(
                    character.dndClass,
                    subclassId: character.subclass?.id,
                    level: _level,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              const SectionLabel('Характеристики'),
              _StatsCard(character: character, onRoll: widget.onRoll),
              const SizedBox(height: AppSpacing.xl),
              const SectionLabel('Спасброски'),
              _SavesCard(character: character, onRoll: widget.onRoll),
              const SizedBox(height: AppSpacing.xl),
              const SectionLabel('Бой'),
              _CombatCard(
                stats: CombatStats.of(
                  character,
                  proficientSkills: fitted.proficientSkills,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              const SectionLabel('Навыки'),
              _SkillsCard(
                character: character,
                proficientSkills: fitted.proficientSkills,
                onToggle: _toggleSkill,
                onRoll: widget.onRoll,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Нажмите на характеристику, спасбросок или навык, '
                'чтобы бросить куб с модификатором.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader({
    required this.character,
    required this.level,
    required this.hp,
    required this.hpMax,
    required this.mana,
    required this.manaMax,
    required this.filledCells,
    required this.spellSlots,
    required this.rageUsed,
    required this.onHpMinus,
    required this.onHpPlus,
    required this.onManaMinus,
    required this.onManaPlus,
    required this.onCellTap,
    required this.onRageMinus,
    required this.onRagePlus,
    required this.onLevelMinus,
    required this.onLevelPlus,
  });

  final Character character;
  final int level;
  final int hp;
  final int hpMax;
  final int mana;
  final int manaMax;
  final Set<int> filledCells;
  final List<SpellSlotGroup> spellSlots;
  final int rageUsed;
  final VoidCallback onHpMinus;
  final VoidCallback onHpPlus;
  final VoidCallback onManaMinus;
  final VoidCallback onManaPlus;
  final ValueChanged<int> onCellTap;
  final VoidCallback onRageMinus;
  final VoidCallback onRagePlus;
  final VoidCallback onLevelMinus;
  final VoidCallback onLevelPlus;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: AppRadii.allMd,
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            character.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            '${character.classLabel} · ${character.originLabel}',
            maxLines: 2,
            style: AppTypography.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          _ResourceBar(
            label: 'HP',
            value: hp,
            max: hpMax,
            color: AppColors.error,
            onMinus: onHpMinus,
            onPlus: onHpPlus,
          ),
          const SizedBox(height: AppSpacing.sm),
          if (character.hasRage)
            _RageMeter(
              used: rageUsed,
              max: character.rageMax,
              unlimited: character.rageUnlimited,
              damageBonus: character.rageDamageBonus,
              onMinus: onRageMinus,
              onPlus: onRagePlus,
            )
          else
            _ManaMeter(
              groups: spellSlots,
              value: mana,
              max: manaMax,
              filledCells: filledCells,
              onMinus: onManaMinus,
              onPlus: onManaPlus,
              onCellTap: onCellTap,
            ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.xl,
            runSpacing: AppSpacing.sm,
            children: <Widget>[
              _LevelMetric(
                level: level,
                onMinus: onLevelMinus,
                onPlus: onLevelPlus,
              ),
              _HeaderMetric(label: 'КОСТЬ', value: character.hitDiceLabel),
              _HeaderMetric(
                label: 'МАСТЕРСТВО',
                value: CharacterRules.signed(character.proficiencyBonus),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ResourceBar extends StatelessWidget {
  const _ResourceBar({
    required this.label,
    required this.value,
    required this.max,
    required this.color,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final int value;
  final int max;
  final Color color;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    final double progress = max <= 0 ? 0 : (value / max).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(label, style: AppTypography.labelSmall),
            const Spacer(),
            IconButton(
              onPressed: onMinus,
              tooltip: 'Уменьшить $label',
              icon: const Icon(Icons.remove_rounded, size: 18),
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints.tightFor(
                width: AppSpacing.xxl,
                height: AppSpacing.xxl,
              ),
              padding: EdgeInsets.zero,
            ),
            SizedBox(
              width: AppSpacing.massive,
              child: Text(
                '$value / $max',
                textAlign: TextAlign.center,
                style: AppTypography.titleMedium,
              ),
            ),
            IconButton(
              onPressed: onPlus,
              tooltip: 'Увеличить $label',
              icon: const Icon(Icons.add_rounded, size: 18),
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints.tightFor(
                width: AppSpacing.xxl,
                height: AppSpacing.xxl,
              ),
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxs),
        ClipRRect(
          borderRadius: AppRadii.allSm,
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: AppColors.surface3,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

class _HeaderMetric extends StatelessWidget {
  const _HeaderMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTypography.labelSmall,
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          value,
          textAlign: TextAlign.center,
          style: AppTypography.titleLarge,
        ),
      ],
    );
  }
}

/// Маленькая кнопка шага: HP ±1, мана ±10, уровень ±1.
class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: 18),
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints.tightFor(
        width: AppSpacing.xxl,
        height: AppSpacing.xxl,
      ),
      padding: EdgeInsets.zero,
    );
  }
}

class _LevelMetric extends StatelessWidget {
  const _LevelMetric({
    required this.level,
    required this.onMinus,
    required this.onPlus,
  });

  final int level;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _StepButton(
          icon: Icons.remove_rounded,
          tooltip: 'Понизить уровень',
          onPressed: onMinus,
        ),
        _HeaderMetric(label: 'УРОВЕНЬ', value: '$level'),
        _StepButton(
          icon: Icons.add_rounded,
          tooltip: 'Повысить уровень',
          onPressed: onPlus,
        ),
      ],
    );
  }
}

const List<String> _romanNumerals = <String>[
  'I',
  'II',
  'III',
  'IV',
  'V',
  'VI',
  'VII',
  'VIII',
  'IX',
];

String _roman(int value) => value >= 1 && value <= _romanNumerals.length
    ? _romanNumerals[value - 1]
    : '$value';

/// Мана одной шкалой: сегмент = 10 маны, увеличенный зазор разделяет круги.
/// Тап переключает только нажатый сегмент, пилюли дают точный шаг ±10.
class _ManaMeter extends StatelessWidget {
  const _ManaMeter({
    required this.groups,
    required this.value,
    required this.max,
    required this.filledCells,
    required this.onMinus,
    required this.onPlus,
    required this.onCellTap,
  });

  final List<SpellSlotGroup> groups;
  final int value;
  final int max;
  final Set<int> filledCells;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  final ValueChanged<int> onCellTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text('МАНА', style: AppTypography.labelSmall),
            const Spacer(),
            _ManaStep(
              label: '−10',
              tooltip: 'Уменьшить ману',
              onPressed: onMinus,
            ),
            const SizedBox(width: AppSpacing.xs),
            SizedBox(
              width: AppSpacing.massive,
              child: Text(
                '$value / $max',
                textAlign: TextAlign.center,
                style: AppTypography.titleMedium,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            _ManaStep(
              label: '+10',
              tooltip: 'Увеличить ману',
              onPressed: onPlus,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        if (groups.isEmpty)
          Text(
            'Нет ячеек заклинаний',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _groups(),
          ),
      ],
    );
  }

  /// Каждый круг — один `Expanded` с `flex` по числу ячеек. Римская цифра
  /// живёт внутри той же группы, поэтому физически не может съехать с неё.
  List<Widget> _groups() {
    final List<Widget> result = <Widget>[];
    int first = 0;
    for (int circle = 0; circle < groups.length; circle++) {
      final SpellSlotGroup group = groups[circle];
      if (circle > 0) {
        result.add(const SizedBox(width: AppSpacing.xs));
      }
      final int start = first;
      first += group.count;
      result.add(
        Expanded(
          flex: group.count,
          child: _ManaGroup(
            label: _roman(group.level),
            segments: _segments(group, start),
          ),
        ),
      );
    }
    return result;
  }

  /// Плоский индекс сегмента нужен, чтобы тап знал, какие 10 маны переключить.
  List<Widget> _segments(SpellSlotGroup group, int start) {
    return <Widget>[
      for (int i = 0; i < group.count; i++) ...<Widget>[
        if (i > 0) const SizedBox(width: AppSpacing.xxs),
        Expanded(
          child: _ManaSegment(
            circle: group.level,
            cell: i + 1,
            index: start + i,
            filled: filledCells.contains(start + i),
            isFirst: i == 0,
            isLast: i == group.count - 1,
            onTap: () => onCellTap(start + i),
          ),
        ),
      ],
    ];
  }
}

/// Сегменты круга и его подпись в одном виджете: цифра выровнена по центру
/// группы, а `FittedBox` не даёт «VIII» вылезти за узкую одноклеточную группу.
class _ManaGroup extends StatelessWidget {
  const _ManaGroup({required this.label, required this.segments});

  final String label;
  final List<Widget> segments;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          height: AppSpacing.xxl,
          child: Row(children: segments),
        ),
        const SizedBox(height: AppSpacing.xxs),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}

class _ManaStep extends StatelessWidget {
  const _ManaStep({
    required this.label,
    required this.tooltip,
    required this.onPressed,
  });

  final String label;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        borderRadius: AppRadii.allPill,
        child: InkWell(
          onTap: onPressed,
          borderRadius: AppRadii.allPill,
          child: Container(
            height: AppSpacing.xxl,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: AppRadii.allPill,
              border: Border.all(color: AppColors.divider, width: 0.5),
            ),
            child: Text(
              label,
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ManaSegment extends StatelessWidget {
  const _ManaSegment({
    required this.circle,
    required this.cell,
    required this.index,
    required this.filled,
    required this.isFirst,
    required this.isLast,
    required this.onTap,
  });

  final int circle;
  final int cell;
  final int index;
  final bool filled;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.only(
      topLeft: Radius.circular(isFirst ? AppRadii.xs : 0),
      bottomLeft: Radius.circular(isFirst ? AppRadii.xs : 0),
      topRight: Radius.circular(isLast ? AppRadii.xs : 0),
      bottomRight: Radius.circular(isLast ? AppRadii.xs : 0),
    );

    return Semantics(
      button: true,
      selected: filled,
      label: 'Круг $circle, ячейка $cell',
      child: Material(
        color: filled ? AppColors.accent : AppColors.surface3,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: const SizedBox(height: AppSpacing.xxl),
        ),
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.character, required this.onRoll});

  final Character character;
  final void Function({required String label, required int modifier}) onRoll;

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: <Widget>[
        for (final Ability ability in Ability.values)
          _StatRow(
            label: ability.label,
            value: '${character.scores[ability]}',
            modifier: CharacterRules.signed(character.modifier(ability)),
            onTap: () => onRoll(
              label: '${ability.label} · проверка',
              modifier: character.modifier(ability),
            ),
          ),
      ],
    );
  }
}

class _SavesCard extends StatelessWidget {
  const _SavesCard({required this.character, required this.onRoll});

  final Character character;
  final void Function({required String label, required int modifier}) onRoll;

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: <Widget>[
        for (final Ability ability in Ability.values)
          _StatRow(
            label: ability.label,
            modifier: CharacterRules.signed(character.savingThrow(ability)),
            proficient: character.dndClass.hasSavingThrowProficiency(ability),
            onTap: () => onRoll(
              label: '${ability.label} · спасбросок',
              modifier: character.savingThrow(ability),
            ),
          ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final List<Widget> rows = <Widget>[];

    for (int index = 0; index < children.length; index++) {
      if (index > 0) {
        rows.add(
          const Divider(color: AppColors.divider, height: 0.5, thickness: 0.5),
        );
      }
      rows.add(children[index]);
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: AppRadii.allMd,
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: rows),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.label,
    required this.modifier,
    required this.onTap,
    this.value,
    this.proficient = false,
  });

  final String label;
  final String modifier;
  final String? value;
  final bool proficient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String? score = value;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            if (proficient)
              Text(
                'владение',
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.accent,
                ),
              ),
            if (proficient) const SizedBox(width: AppSpacing.sm),
            if (score != null) ...<Widget>[
              Text(score, style: AppTypography.titleMedium),
              const SizedBox(width: AppSpacing.sm),
            ],
            SizedBox(
              width: AppSpacing.huge,
              child: Text(
                modifier,
                textAlign: TextAlign.end,
                style: AppTypography.titleMedium.copyWith(
                  color: AppColors.accent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyCharacterState extends StatelessWidget {
  const _EmptyCharacterState({required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const Icon(
            Icons.person_add_alt_1_outlined,
            size: AppSpacing.huge,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Нет персонажей',
            textAlign: TextAlign.center,
            style: AppTypography.titleLarge,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Создайте персонажа, чтобы открыть его лист и бросать кубы с модификаторами.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          RollButton(label: 'Создать персонажа', onPressed: onCreate),
        ],
      ),
    );
  }
}

class _TabMessage extends StatelessWidget {
  const _TabMessage({
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTypography.titleLarge,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          RollButton(label: actionLabel, onPressed: onAction),
        ],
      ),
    );
  }
}

class _RageMeter extends StatelessWidget {
  const _RageMeter({
    required this.used,
    required this.max,
    required this.unlimited,
    required this.damageBonus,
    required this.onMinus,
    required this.onPlus,
  });

  final int used;
  final int max;
  final bool unlimited;
  final int damageBonus;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    final int left = unlimited ? 0 : (max - used).clamp(0, max);
    final String valueLabel = unlimited ? '∞' : '$left / $max';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text('ЯРОСТЬ', style: AppTypography.labelSmall),
            const Spacer(),
            if (!unlimited) ...<Widget>[
              _ManaStep(
                label: '-1',
                tooltip: 'Потратить ярость',
                onPressed: onMinus,
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
            SizedBox(
              width: AppSpacing.massive,
              child: Text(
                valueLabel,
                textAlign: TextAlign.center,
                style: AppTypography.titleMedium,
              ),
            ),
            if (!unlimited) ...<Widget>[
              const SizedBox(width: AppSpacing.xs),
              _ManaStep(
                label: '+1',
                tooltip: 'Восстановить ярость',
                onPressed: onPlus,
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          'Бонус урона +$damageBonus',
          style: AppTypography.bodyMedium.copyWith(color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class _FeaturesCard extends StatelessWidget {
  const _FeaturesCard({required this.features});

  final List<ClassFeature> features;

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: <Widget>[
        for (final ClassFeature feature in features)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        feature.name,
                        style: AppTypography.titleMedium,
                      ),
                    ),
                    Text(
                      'УР. ${feature.level}',
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  feature.description,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _CoinsCard extends StatefulWidget {
  const _CoinsCard({required this.character, required this.onChanged});

  final Character character;
  final CoinsChanged onChanged;

  @override
  State<_CoinsCard> createState() => _CoinsCardState();
}

class _CoinsCardState extends State<_CoinsCard> {
  late int _cp;
  late int _sp;
  late int _ep;
  late int _gp;
  late int _pp;

  @override
  void initState() {
    super.initState();
    _syncFromCharacter();
  }

  @override
  void didUpdateWidget(covariant _CoinsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.character.id != widget.character.id ||
        oldWidget.character.copper != widget.character.copper ||
        oldWidget.character.silver != widget.character.silver ||
        oldWidget.character.electrum != widget.character.electrum ||
        oldWidget.character.gold != widget.character.gold ||
        oldWidget.character.platinum != widget.character.platinum) {
      _syncFromCharacter();
    }
  }

  void _syncFromCharacter() {
    _cp = widget.character.copper;
    _sp = widget.character.silver;
    _ep = widget.character.electrum;
    _gp = widget.character.gold;
    _pp = widget.character.platinum;
  }

  void _change(String kind, int delta) {
    setState(() {
      switch (kind) {
        case 'cp':
          _cp = (_cp + delta).clamp(0, 999999);
        case 'sp':
          _sp = (_sp + delta).clamp(0, 999999);
        case 'ep':
          _ep = (_ep + delta).clamp(0, 999999);
        case 'gp':
          _gp = (_gp + delta).clamp(0, 999999);
        case 'pp':
          _pp = (_pp + delta).clamp(0, 999999);
      }
    });
    widget.onChanged(
      copper: _cp,
      silver: _sp,
      electrum: _ep,
      gold: _gp,
      platinum: _pp,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: <Widget>[
              _CoinPill(
                label: 'ММ',
                value: _cp,
                onMinus: () => _change('cp', -1),
                onPlus: () => _change('cp', 1),
              ),
              _CoinPill(
                label: 'СМ',
                value: _sp,
                onMinus: () => _change('sp', -1),
                onPlus: () => _change('sp', 1),
              ),
              _CoinPill(
                label: 'ЭМ',
                value: _ep,
                onMinus: () => _change('ep', -1),
                onPlus: () => _change('ep', 1),
              ),
              _CoinPill(
                label: 'ЗМ',
                value: _gp,
                onMinus: () => _change('gp', -1),
                onPlus: () => _change('gp', 1),
              ),
              _CoinPill(
                label: 'ПМ',
                value: _pp,
                onMinus: () => _change('pp', -1),
                onPlus: () => _change('pp', 1),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CoinPill extends StatelessWidget {
  const _CoinPill({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final int value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: AppRadii.allSm,
        border: Border.all(color: AppColors.divider, width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          _StepButton(
            icon: Icons.remove_rounded,
            tooltip: 'Уменьшить $label',
            onPressed: onMinus,
          ),
          SizedBox(
            width: AppSpacing.xxl,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: AppTypography.titleMedium,
            ),
          ),
          _StepButton(
            icon: Icons.add_rounded,
            tooltip: 'Увеличить $label',
            onPressed: onPlus,
          ),
        ],
      ),
    );
  }
}

/// Отдых и трата кости хитов. Короткий отдых не лечит — это правило SRD,
/// а не неудобство интерфейса, поэтому подписи не обещают восстановление HP.
class _RestActions extends StatelessWidget {
  const _RestActions({
    required this.character,
    required this.resources,
    required this.onShortRest,
    required this.onLongRest,
    required this.onSpendHitDie,
  });

  final Character character;
  final CharacterResources resources;
  final VoidCallback onShortRest;
  final VoidCallback onLongRest;
  final VoidCallback onSpendHitDie;

  @override
  Widget build(BuildContext context) {
    final int left = character.level - resources.hitDiceSpent;
    return _Card(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: <Widget>[
              _RestButton(
                label: 'Короткий',
                icon: Icons.local_fire_department_outlined,
                onPressed: onShortRest,
              ),
              _RestButton(
                label: 'Длинный',
                icon: Icons.nightlight_outlined,
                onPressed: onLongRest,
              ),
              _RestButton(
                label: 'Кость ${character.hitDiceLabel}',
                icon: Icons.healing_outlined,
                onPressed: left > 0 ? onSpendHitDie : null,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            0,
            AppSpacing.md,
            AppSpacing.md,
          ),
          child: Text(
            'Кости хитов: $left / ${character.level} · '
            '+${RestRules.hitDieAverage(character)} HP за кость',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}

class _RestButton extends StatelessWidget {
  const _RestButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: AppSpacing.lg),
      label: Text(
        label,
        style: AppTypography.labelLarge.copyWith(color: AppColors.white),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.white,
        side: const BorderSide(color: AppColors.divider, width: 0.5),
        shape: const RoundedRectangleBorder(borderRadius: AppRadii.allSm),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
      ),
    );
  }
}

/// Состояния SRD плюс счётчики спасбросков при смерти.
class _ConditionsCard extends StatelessWidget {
  const _ConditionsCard({
    required this.resources,
    required this.onToggle,
    required this.onDeathSave,
  });

  final CharacterResources resources;
  final ValueChanged<String> onToggle;
  final void Function({required bool success, required int delta}) onDeathSave;

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: <Widget>[
              for (final (String id, String label) in Condition.options)
                _ConditionChip(
                  id: id,
                  label: label,
                  active: resources.conditions.contains(id),
                  onTap: () => onToggle(id),
                ),
            ],
          ),
        ),
        const Divider(color: AppColors.divider, height: 0.5, thickness: 0.5),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              Text('Спасброски', style: AppTypography.titleMedium),
              _DeathCounter(
                label: 'Успех',
                value: resources.deathSuccesses,
                color: AppColors.accent,
                onMinus: () => onDeathSave(success: true, delta: -1),
                onPlus: () => onDeathSave(success: true, delta: 1),
              ),
              _DeathCounter(
                label: 'Провал',
                value: resources.deathFailures,
                color: AppColors.error,
                onMinus: () => onDeathSave(success: false, delta: -1),
                onPlus: () => onDeathSave(success: false, delta: 1),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ConditionChip extends StatelessWidget {
  const _ConditionChip({
    required this.id,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String id;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: ConditionRules.hint(id),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadii.allSm,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: active ? AppColors.accentSoft : AppColors.surface2,
            borderRadius: AppRadii.allSm,
            border: Border.all(
              color: active ? AppColors.accentLine : AppColors.divider,
              width: 0.5,
            ),
          ),
          child: Text(
            label,
            style: AppTypography.labelLarge.copyWith(
              color: active ? AppColors.accent : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _DeathCounter extends StatelessWidget {
  const _DeathCounter({
    required this.label,
    required this.value,
    required this.color,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final int value;
  final Color color;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(label, style: AppTypography.labelSmall),
        _StepButton(
          icon: Icons.remove_rounded,
          tooltip: 'Уменьшить',
          onPressed: onMinus,
        ),
        SizedBox(
          width: AppSpacing.lg,
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            style: AppTypography.titleMedium.copyWith(color: color),
          ),
        ),
        _StepButton(
          icon: Icons.add_rounded,
          tooltip: 'Увеличить',
          onPressed: onPlus,
        ),
      ],
    );
  }
}

/// Вычисляемые боевые числа. Нет ручного КД: без системы доспехов в модели
/// авто-значение честнее, чем поддельный «override», который забудут сбросить.
class _CombatCard extends StatelessWidget {
  const _CombatCard({required this.stats});

  final CombatStats stats;

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Wrap(
            alignment: WrapAlignment.spaceAround,
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.md,
            children: <Widget>[
              _HeaderMetric(label: 'КД', value: '${stats.armorClass}'),
              _HeaderMetric(
                label: 'ИНИЦИАТИВА',
                value: CharacterRules.signed(stats.initiative),
              ),
              _HeaderMetric(label: 'СКОРОСТЬ', value: '${stats.speed} фт'),
              _HeaderMetric(
                label: 'ПАСС. ВНИМ.',
                value: '${stats.passivePerception}',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 18 навыков SRD. Владения класса фиксированы; у классов с «выбери N»
/// игрок отмечает свои собственные, остальные строки доступны только для броска.
class _SkillsCard extends StatelessWidget {
  const _SkillsCard({
    required this.character,
    required this.proficientSkills,
    required this.onToggle,
    required this.onRoll,
  });

  final Character character;
  final Set<String> proficientSkills;
  final ValueChanged<String> onToggle;
  final void Function({required String label, required int modifier}) onRoll;

  @override
  Widget build(BuildContext context) {
    final int choices = Skills.choices(character.dndClass.id);
    final Set<String> base = Skills.baseProficiencies(character.dndClass);
    return _Card(
      children: <Widget>[
        if (choices > 0)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Text(
              'Выберите $choices навыка. Владения класса уже учтены.',
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ),
        for (final Skill skill in Skills.all)
          _SkillRow(
            skill: skill,
            modifier: Skills.modifier(
              character,
              skill,
              proficientSkills: proficientSkills,
            ),
            proficient:
                proficientSkills.contains(skill.id) || base.contains(skill.id),
            canToggle: choices > 0 && !base.contains(skill.id),
            onToggle: () => onToggle(skill.id),
            onRoll: onRoll,
          ),
      ],
    );
  }
}

class _SkillRow extends StatelessWidget {
  const _SkillRow({
    required this.skill,
    required this.modifier,
    required this.proficient,
    required this.canToggle,
    required this.onToggle,
    required this.onRoll,
  });

  final Skill skill;
  final int modifier;
  final bool proficient;
  final bool canToggle;
  final VoidCallback onToggle;
  final void Function({required String label, required int modifier}) onRoll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xxs,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(skill.label, style: AppTypography.bodyLarge),
                if (proficient)
                  Text(
                    'владение навыком',
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.accent,
                    ),
                  ),
              ],
            ),
          ),
          Text(
            CharacterRules.signed(modifier),
            style: AppTypography.titleMedium,
          ),
          if (canToggle)
            IconButton(
              onPressed: onToggle,
              tooltip: 'Изменить владение',
              iconSize: AppSpacing.lg,
              padding: EdgeInsets.zero,
              constraints: _headerButtonBox,
              icon: Icon(
                proficient ? Icons.check_circle : Icons.circle_outlined,
                color: proficient ? AppColors.accent : AppColors.textMuted,
              ),
            ),
          IconButton(
            onPressed: () =>
                onRoll(label: '${skill.label} · проверка', modifier: modifier),
            tooltip: 'Бросить куб',
            iconSize: AppSpacing.lg,
            padding: EdgeInsets.zero,
            constraints: _headerButtonBox,
            icon: const Icon(Icons.casino_outlined),
          ),
        ],
      ),
    );
  }
}
