
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/responsive.dart';

class AppShell extends StatefulWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final searchCtrl = TextEditingController();

  final nav = const [
    _NavItem('Dashboard', Icons.dashboard_outlined, '/'),
    _NavItem('Directory', Icons.medical_information_outlined, '/directory'),
    _NavItem('Appointments', Icons.event_outlined, '/appointments'),
    _NavItem('Meds', Icons.local_pharmacy_outlined, '/meds'),
    _NavItem('Journal', Icons.menu_book_outlined, '/journal'),
    _NavItem('Records', Icons.folder_open_outlined, '/records'),
    _NavItem('Chat', Icons.chat_bubble_outline, '/chat'),
    _NavItem('Admin', Icons.admin_panel_settings_outlined, '/admin'),
    _NavItem('Settings', Icons.settings_outlined, '/settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final isCompact = context.isCompact;
    final isExpanded = context.isExpanded;

    final rail = NavigationRail(
      labelType: isExpanded ? NavigationRailLabelType.all : NavigationRailLabelType.none,
      destinations: nav.map((n) => NavigationRailDestination(icon: Icon(n.icon), label: Text(n.label))).toList(),
      selectedIndex: _selectedIndex(context, nav),
      onDestinationSelected: (i) => context.go(nav[i].route),
    );

    final drawer = Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(child: Text('Wellness Enterprise')),
            ...nav.asMap().entries.map((e) => ListTile(
              selected: GoRouterState.of(context).uri.toString() == e.value.route,
              leading: Icon(e.value.icon), title: Text(e.value.label),
              onTap: () => context.go(e.value.route),
            ))
          ],
        ),
      ),
    );

    final topBar = AppBar(
      title: Row(children: [
        if (!isCompact) const Icon(Icons.spa_outlined),
        if (!isCompact) const SizedBox(width: 8),
        const Text('Wellness Enterprise'),
      ]),
      actions: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: SearchBar(
              hintText: 'Search doctors, meds, records',
              leading: const Icon(Icons.search),
              onSubmitted: (q) {
                // simple search route
                context.go('/directory?q=$q');
              },
            ),
          ),
        ),
        const SizedBox(width: 12),
        PopupMenuButton(
          icon: const CircleAvatar(child: Icon(Icons.person)),
          itemBuilder: (c) => [
            const PopupMenuItem(value: 'profile', child: Text('Profile')),
            const PopupMenuItem(value: 'logout', child: Text('Logout (local)')),
          ],
          onSelected: (v) {
            if (v == 'profile') context.go('/settings');
            if (v == 'logout') context.go('/auth');
          },
        ),
        const SizedBox(width: 8),
      ],
    );

    return Scaffold(
      appBar: topBar,
      drawer: isCompact ? drawer : null,
      body: Row(
        children: [
          if (!isCompact) rail,
          const VerticalDivider(width: 1),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Padding(padding: const EdgeInsets.all(16), child: widget.child),
              ),
            ),
          ),
        ],
      ),
    );
  }

  int _selectedIndex(BuildContext context, List<_NavItem> items) {
    final path = GoRouterState.of(context).uri.toString();
    final idx = items.indexWhere((n) => path == n.route);
    return idx < 0 ? 0 : idx;
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final String route;
  const _NavItem(this.label, this.icon, this.route);
}
