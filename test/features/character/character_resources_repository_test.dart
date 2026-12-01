import 'package:dice_roller/features/character/data/app_database.dart';
import 'package:dice_roller/features/character/data/drift_character_resources_repository.dart';
import 'package:dice_roller/features/character/domain/character_resources.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ресурсы переживают переоткрытие репозитория', () async {
    final AppDatabase database = AppDatabase.forTesting(
      NativeDatabase.memory(),
    );
    final DriftCharacterResourcesRepository repository =
        DriftCharacterResourcesRepository(database);

    try {
      final CharacterResources resources =
          CharacterResources.fresh(7, cellCount: 6).copyWith(
            currentHp: 18,
            tempHp: 4,
            availableCells: const <int>{2, 4},
            rageUsed: 2,
            hitDiceSpent: 1,
            deathSuccesses: 1,
            deathFailures: 2,
            conditions: const <String>{Condition.poisoned},
            proficientSkills: const <String>{'arcana'},
          );

      await repository.save(resources);
      final CharacterResources loaded = await repository.read(7, cellCount: 6);

      expect(loaded.currentHp, 18);
      expect(loaded.tempHp, 4);
      expect(loaded.availableCells, <int>{2, 4});
      expect(loaded.cellCount, 6);
      expect(loaded.rageUsed, 2);
      expect(loaded.hitDiceSpent, 1);
      expect(loaded.deathSuccesses, 1);
      expect(loaded.deathFailures, 2);
      expect(loaded.conditions, <String>{Condition.poisoned});
      expect(loaded.proficientSkills, <String>{'arcana'});

      await repository.delete(7);
      final CharacterResources fresh = await repository.read(7, cellCount: 3);
      expect(fresh.currentHp, isNull);
      expect(fresh.availableCells, <int>{0, 1, 2});
      expect(fresh.cellCount, 3);
    } finally {
      await database.close();
    }
  });
}
