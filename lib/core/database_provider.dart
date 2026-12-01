import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/character/data/app_database.dart';

/// Одна база на приложение: живёт столько же, сколько `ProviderScope`.
///
/// Лежит в `core`, а не в `features/character`: база общая для персонажей и
/// инвентаря, поэтому фичи не должны ссылаться друг на друга ради неё.
final Provider<AppDatabase> appDatabaseProvider = Provider<AppDatabase>((ref) {
  final AppDatabase database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});
