import 'package:flutter/material.dart';

import 'pages/about_page.dart';
import 'pages/contact_page.dart';
import 'pages/home_page.dart';

/// Holds the adaptive navigation (NavigationBar on mobile, NavigationRail on
/// wider screens), live theme controls, and the current page index.
/// The buttons inside the pages call [_goTo], so the buttons and navigation
/// destinations always stay in sync.
class MainShell extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final ValueChanged<ThemeMode> onSetThemeMode;
  final Color seedColor;
  final List<({String name, Color color})> seedOptions;
  final ValueChanged<Color> onSelectSeedColor;

  const MainShell({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
    required this.onSetThemeMode,
    required this.seedColor,
    required this.seedOptions,
    required this.onSelectSeedColor,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  int _sentMessagesCount = 0;

  void _goTo(int index) => setState(() => _currentIndex = index);

  void _incrementSentCount() => setState(() => _sentMessagesCount++);

  Widget _buildContactIcon({required bool selected}) {
    final icon = Icon(
      selected ? Icons.mail_rounded : Icons.mail_outline_rounded,
    );
    if (_sentMessagesCount == 0) return icon;
    return Badge.count(count: _sentMessagesCount, child: icon);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dividerColor =
        isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

    final pages = <Widget>[
      HomePage(
        onNext: () => _goTo(1),
        onOpenContact: () => _goTo(2),
        isDark: isDark,
        onToggleTheme: widget.onToggleTheme,
      ),
      AboutPage(
        onNext: () => _goTo(2),
        themeMode: widget.themeMode,
        onSetThemeMode: widget.onSetThemeMode,
        seedColor: widget.seedColor,
        seedOptions: widget.seedOptions,
        onSelectSeedColor: widget.onSelectSeedColor,
        isDark: isDark,
        onToggleTheme: widget.onToggleTheme,
      ),
      ContactPage(
        onMessageSent: _incrementSentCount,
        isDark: isDark,
        onToggleTheme: widget.onToggleTheme,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 640;

        if (isWide) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _currentIndex,
                  onDestinationSelected: _goTo,
                  labelType: NavigationRailLabelType.all,
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Icon(
                      Icons.layers_rounded,
                      color: Theme.of(context).colorScheme.primary,
                      size: 28,
                    ),
                  ),
                  trailing: Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: IconButton(
                          tooltip: isDark
                              ? 'Switch to Light Mode'
                              : 'Switch to Dark Mode',
                          onPressed: widget.onToggleTheme,
                          icon: Icon(
                            isDark
                                ? Icons.light_mode_outlined
                                : Icons.dark_mode_outlined,
                          ),
                        ),
                      ),
                    ),
                  ),
                  destinations: [
                    const NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home_rounded),
                      label: Text('Home'),
                    ),
                    const NavigationRailDestination(
                      icon: Icon(Icons.info_outline_rounded),
                      selectedIcon: Icon(Icons.info_rounded),
                      label: Text('About'),
                    ),
                    NavigationRailDestination(
                      icon: _buildContactIcon(selected: false),
                      selectedIcon: _buildContactIcon(selected: true),
                      label: const Text('Contact'),
                    ),
                  ],
                ),
                VerticalDivider(width: 1, color: dividerColor),
                Expanded(
                  child: IndexedStack(index: _currentIndex, children: pages),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          // IndexedStack keeps each page's state alive when switching.
          body: IndexedStack(index: _currentIndex, children: pages),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: dividerColor)),
            ),
            child: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: _goTo,
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.info_outline_rounded),
                  selectedIcon: Icon(Icons.info_rounded),
                  label: 'About',
                ),
                NavigationDestination(
                  icon: _buildContactIcon(selected: false),
                  selectedIcon: _buildContactIcon(selected: true),
                  label: 'Contact',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
