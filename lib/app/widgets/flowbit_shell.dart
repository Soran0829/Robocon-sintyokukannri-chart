import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FlowbitShell extends StatelessWidget {
  const FlowbitShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 860;

    return Scaffold(
      body: Row(
        children: [
          if (!isCompact)
            _FlowbitNavigationRail(
              selectedIndex: _selectedIndex(location),
              onDestinationSelected: (index) => _goToIndex(context, index),
            ),
          Expanded(child: child),
        ],
      ),
      bottomNavigationBar: isCompact
          ? NavigationBar(
              selectedIndex: _selectedIndex(location),
              onDestinationSelected: (index) => _goToIndex(context, index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: 'ホーム',
                ),
                NavigationDestination(
                  icon: Icon(Icons.account_tree_outlined),
                  selectedIcon: Icon(Icons.account_tree),
                  label: '依存関係',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: '設定',
                ),
              ],
            )
          : null,
    );
  }

  int _selectedIndex(String location) {
    if (location.startsWith('/dependency')) return 1;
    if (location.startsWith('/settings')) return 2;
    return 0;
  }

  void _goToIndex(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/');
        return;
      case 1:
        context.go('/dependency');
        return;
      case 2:
        context.go('/settings');
        return;
    }
  }
}

class _FlowbitNavigationRail extends StatelessWidget {
  const _FlowbitNavigationRail({
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 248,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.all_inclusive,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Flowbit', style: theme.textTheme.titleLarge),
                      Text(
                        'Keep Every Project in Orbit.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),
              _RailButton(
                selected: selectedIndex == 0,
                icon: Icons.dashboard_outlined,
                selectedIcon: Icons.dashboard,
                label: 'ホーム',
                onTap: () => onDestinationSelected(0),
              ),
              _RailButton(
                selected: selectedIndex == 1,
                icon: Icons.account_tree_outlined,
                selectedIcon: Icons.account_tree,
                label: '依存関係',
                onTap: () => onDestinationSelected(1),
              ),
              _RailButton(
                selected: selectedIndex == 2,
                icon: Icons.settings_outlined,
                selectedIcon: Icons.settings,
                label: '設定',
                onTap: () => onDestinationSelected(2),
              ),
              const Spacer(),
              Text(
                'RoboMaster 2025\n開発部',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RailButton extends StatelessWidget {
  const _RailButton({
    required this.selected,
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: selected ? const Color(0xFFEFF4FF) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Icon(
                  selected ? selectedIcon : icon,
                  color: selected
                      ? theme.colorScheme.primary
                      : const Color(0xFF64748B),
                ),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: selected
                        ? theme.colorScheme.primary
                        : const Color(0xFF475569),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
