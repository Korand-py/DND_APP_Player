import 'package:material_ui/material_ui.dart';

import '../screens/dice_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/specifications_screen.dart';
import '../theme/app_colors.dart';

/// Ширина, после которой нижняя навигация превращается в боковую панель.
const double _kRailBreakpoint = 720;

/// Максимальная ширина контента на широких экранах, чтобы листы не растягивались.
const double _kMaxContentWidth = 1100;

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  String? _rollLabel;
  int? _rollModifier;

  void _openRoll({required String label, required int modifier}) {
    setState(() {
      _rollLabel = label;
      _rollModifier = modifier;
      _index = 1;
    });
  }

  void _clearRoll() {
    setState(() {
      _rollLabel = null;
      _rollModifier = null;
    });
  }

  void _select(int value) => setState(() => _index = value);

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      SpecificationsScreen(onRollRequest: _openRoll),
      DiceScreen(
        embedded: true,
        rollLabel: _rollLabel,
        rollModifier: _rollModifier,
        onClearRollContext: _clearRoll,
      ),
      const SettingsScreen(),
    ];

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool useRail = constraints.maxWidth >= _kRailBreakpoint;
        final Widget content = Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _kMaxContentWidth),
            child: IndexedStack(index: _index, children: pages),
          ),
        );

        if (!useRail) {
          // Узкий экран: привычная нижняя навигация, контент на всю ширину.
          return Scaffold(
            body: content,
            bottomNavigationBar: Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.divider, width: 0.5),
                ),
              ),
              child: NavigationBar(
                selectedIndex: _index,
                onDestinationSelected: _select,
                destinations: const <NavigationDestination>[
                  NavigationDestination(
                    icon: Icon(Icons.person_add_outlined),
                    selectedIcon: Icon(Icons.person_add),
                    label: 'Создание персонажа',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.casino_outlined),
                    selectedIcon: Icon(Icons.casino),
                    label: 'Броски кубов',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.settings_outlined),
                    selectedIcon: Icon(Icons.settings),
                    label: 'Настройки',
                  ),
                ],
              ),
            ),
          );
        }

        // Планшет/десктоп: боковая панель слева, контент ограничен по ширине.
        return Scaffold(
          body: SafeArea(
            child: Row(
              children: <Widget>[
                Container(
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: AppColors.divider, width: 0.5),
                    ),
                  ),
                  child: NavigationRail(
                    selectedIndex: _index,
                    onDestinationSelected: _select,
                    backgroundColor: AppColors.void0,
                    indicatorColor: AppColors.accentSoft,
                    selectedIconTheme: const IconThemeData(
                      color: AppColors.accent,
                    ),
                    unselectedIconTheme: const IconThemeData(
                      color: AppColors.textMuted,
                    ),
                    selectedLabelTextStyle: const TextStyle(
                      color: AppColors.accent,
                    ),
                    unselectedLabelTextStyle: const TextStyle(
                      color: AppColors.textMuted,
                    ),
                    labelType: NavigationRailLabelType.all,
                    destinations: const <NavigationRailDestination>[
                      NavigationRailDestination(
                        icon: Icon(Icons.person_add_outlined),
                        selectedIcon: Icon(Icons.person_add),
                        label: Text('Персонаж'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.casino_outlined),
                        selectedIcon: Icon(Icons.casino),
                        label: Text('Кубы'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.settings_outlined),
                        selectedIcon: Icon(Icons.settings),
                        label: Text('Настройки'),
                      ),
                    ],
                  ),
                ),
                Expanded(child: content),
              ],
            ),
          ),
        );
      },
    );
  }
}
