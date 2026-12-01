import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  final VoidCallback onNext;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onSetThemeMode;
  final Color seedColor;
  final List<({String name, Color color})> seedOptions;
  final ValueChanged<Color> onSelectSeedColor;
  final bool isDark;
  final VoidCallback onToggleTheme;

  const AboutPage({
    super.key,
    required this.onNext,
    required this.themeMode,
    required this.onSetThemeMode,
    required this.seedColor,
    required this.seedOptions,
    required this.onSelectSeedColor,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
            onPressed: onToggleTheme,
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'About Page',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: colorScheme.primaryContainer,
                          child: Icon(
                            Icons.info_outline_rounded,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Overview',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'This is a simple Flutter app demonstrating pages, '
                                'navigation, images, icons, and theming.',
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Appearance & Theme',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Customize brightness and accent color live across all pages.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.light,
                              icon: Icon(Icons.light_mode_outlined),
                              label: Text('Light'),
                            ),
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.dark,
                              icon: Icon(Icons.dark_mode_outlined),
                              label: Text('Dark'),
                            ),
                          ],
                          selected: {
                            themeMode == ThemeMode.dark
                                ? ThemeMode.dark
                                : ThemeMode.light,
                          },
                          onSelectionChanged: (selection) {
                            onSetThemeMode(selection.first);
                          },
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: seedOptions.map((option) {
                            final isSelected = option.color == seedColor;
                            return ChoiceChip(
                              avatar: CircleAvatar(
                                backgroundColor: option.color,
                                radius: 10,
                                child: isSelected
                                    ? const Icon(
                                        Icons.check,
                                        size: 12,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                              label: Text(option.name),
                              selected: isSelected,
                              onSelected: (_) =>
                                  onSelectSeedColor(option.color),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      const ExpansionTile(
                        leading: Icon(Icons.devices_rounded),
                        title: Text('How does adaptive layout work?'),
                        childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                        children: [
                          Text(
                            'MainShell uses LayoutBuilder to show a NavigationRail on screens 640px and wider, and a bottom NavigationBar on compact viewports.',
                          ),
                        ],
                      ),
                      Divider(height: 1, color: colorScheme.outlineVariant),
                      const ExpansionTile(
                        leading: Icon(Icons.layers_outlined),
                        title: Text('How is page state preserved?'),
                        childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                        children: [
                          Text(
                            'An IndexedStack keeps Home, About, and Contact mounted so your gallery selection, scroll position, and contact draft remain intact.',
                          ),
                        ],
                      ),
                      Divider(height: 1, color: colorScheme.outlineVariant),
                      const ExpansionTile(
                        leading: Icon(Icons.sync_alt_rounded),
                        title: Text('Why do buttons and tabs stay synced?'),
                        childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                        children: [
                          Text(
                            'Both in-page action buttons and navigation destinations call the same _goTo(index) state handler inside MainShell.',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: onNext,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text('Go to Contact Page'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
