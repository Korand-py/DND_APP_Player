# AGENTS.md — DND_APP

## Язык

Все ответы, комментарии в коде и commit-сообщения — на русском.

## Архитектура

- Clean Architecture: `features/<feature>/{data,domain,presentation}`.
- `domain` не импортирует Flutter, `presentation` не импортирует `data` напрямую.
- Material: только `package:material_ui/material_ui.dart` (legacy-мост — `lib/catalog/main.dart`).
- Offline-first, без Firebase. Локальное хранилище — Drift.
- Состояние — Riverpod. Не смешивать `setState`, `Provider`, `Bloc`.
- `BuildContext` после `await` — только с проверкой `mounted`.
- `flutter analyze` — 0 issues. Тесты на правила и парсинг SRD обязательны.
- Дизайн-токены только из `lib/theme/`; хардкод цветов/отступов/размеров шрифта в виджетах запрещён.

## Карта кода: два уровня

### 1. Общая карта проекта — Graphify

Готовый граф лежит в `graphify-out/`: интерактивная карта `graph.html`, дерево `GRAPH_TREE.html`, машиночитаемый `graph.json` и отчёт `GRAPH_REPORT.md`.

- Для вопроса по архитектуре или связям запускай `/graphify` — скилл в `.opencode/skills/graphify/SKILL.md`.
- Быстрый поиск: `graphify query "<вопрос>"`, `graphify path "<A>" "<B>"`, `graphify explain "<символ>"`.
- После изменения Dart-кода обновляй граф: `graphify update .` (только AST, без LLM и API).
- В `graph.json` хранятся `source_file` и `source_location`, но не текст метода. Для чтения реализации используй второй уровень.

### 2. Связи и исходный код — Code Graph View (VS Code)

Настройки уже выставлены в `.vscode/settings.json`: глубина 3, тесты видны, конструкторы скрыты, секреты маскируются.

- Открой любой `.dart` → `Code Graph: Open Graph for Active File` (иконка в шапке редактора).
- Клик по методу подсвечивает вызывающих и вызываемых; `Space` открывает метод в редакторе, `Alt+S` показывает сигнатуру и типы.
- `+ Add Trace` → режим `Full` передаёт ИИ тело метода вместе с путём вызова.
- Граф строится через Dart Language Server (`dart-code.dart-code`), без фонового индексатора.
- Ограничение: граф укоренён в активном файле; для целого проекта используй Graphify.

Граф — побочный артефакт: его можно пересобрать в любой момент из исходников.
