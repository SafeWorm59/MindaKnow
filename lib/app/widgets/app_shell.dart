import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';

// Tribe data for drawer
final _moroTribes = [
  'Maranao', 'Maguindanao', 'Iranun (Ilanun)', 'Tausug',
  'Sama', 'Badjao (Sama Dilaut)', 'Jamap Mapun', 'Yakan',
  'Kagan', 'Sangil', 'Kalibugan',
];

final _lumadTribes = [
  'Higaonon', 'Bukidnon', 'Matigsalug', 'Tigwahanon', 'Umayamnon',
  'Western Bukidnon Manobo', 'Talaandig', 'Banwaon', 'Ata Manobo',
  'Dulangan Manobo', 'Arumanen Manobo', 'Kamigin',
  'Bagobo-Tagabawa', 'Bagobo-Klata', 'Bagobo-Obo',
  'Mandaya', 'Subanon', "T'boli", "B'laan", 'Teduray',
  'Lambangian', 'Mamanwa', 'Tagakaulo',
];

class AppShell extends StatelessWidget {
  final Widget child;
  final String? title;
  final String variant; // 'maroon', 'jalapeno', 'lumad'
  final String pattern; // 'floral', 'diamonds', 'none'
  final bool showBack;
  final bool showBottomNav;
  final bool showTopBar;
  final VoidCallback? onBackPressed;

  const AppShell({
    super.key,
    required this.child,
    this.title,
    this.variant = 'maroon',
    this.pattern = 'none',
    this.showBack = false,
    this.showBottomNav = true,
    this.showTopBar = true,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: showTopBar
          ? TopBar(
              title: title,
              variant: variant,
              pattern: pattern,
              showBack: showBack,
              onBackPressed: onBackPressed,
            )
          : null,
      drawer: const AppDrawer(),
      body: SafeArea(
        top: showTopBar ? false : true,
        bottom: false,
        child: child,
      ),
      bottomNavigationBar: showBottomNav ? const BottomNav() : null,
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.primary,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo section
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: AppTheme.maroonGradient,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.language_rounded,
                    size: 48,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'MindaKnow',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Discover Mindanao Tribes',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            // Menu items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  // Moro tribes dropdown
                  _DrawerDropdown(
                    title: 'Moro Tribes',
                    icon: Icons.arrow_drop_down_rounded,
                    tribes: _moroTribes,
                  ),
                  // Lumad tribes dropdown
                  _DrawerDropdown(
                    title: 'Lumad Tribes',
                    icon: Icons.arrow_drop_down_rounded,
                    tribes: _lumadTribes,
                  ),
                  const Divider(color: Colors.white24),
                  // Menu items
                  _DrawerItem(
                    icon: Icons.info_outline_rounded,
                    title: 'Dev Info',
                  ),
                  _DrawerItem(
                    icon: Icons.star_outline_rounded,
                    title: 'Rate App',
                  ),
                  _DrawerItem(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerDropdown extends StatefulWidget {
  final String title;
  final IconData icon;
  final List<String> tribes;

  const _DrawerDropdown({
    required this.title,
    required this.icon,
    required this.tribes,
  });

  @override
  State<_DrawerDropdown> createState() => _DrawerDropdownState();
}

class _DrawerDropdownState extends State<_DrawerDropdown> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => _isExpanded = !_isExpanded),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  _isExpanded
                      ? Icons.arrow_drop_down_rounded
                      : Icons.arrow_right_rounded,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${widget.tribes.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_isExpanded)
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              children: widget.tribes
                  .map((tribe) => InkWell(
                        onTap: () {
                          final tribeId = tribe.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '-');
                          Navigator.pop(context);
                          context.push('/tribe/$tribeId');
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          child: Row(
                            children: [
                              const SizedBox(width: 32),
                              const Icon(
                                Icons.circle,
                                size: 6,
                                color: Colors.white70,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  tribe,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),
      ],
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _DrawerItem({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        // TODO: Add navigation for each item
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final String variant;
  final String pattern;
  final bool showBack;
  final VoidCallback? onBackPressed;

  const TopBar({
    super.key,
    this.title,
    this.variant = 'maroon',
    this.pattern = 'none',
    this.showBack = false,
    this.onBackPressed,
  });

  Color _getBackgroundColor() {
    switch (variant) {
      case 'jalapeno':
        return AppTheme.jalapeno;
      case 'lumad':
        return AppTheme.lumadBright;
      default:
        return AppTheme.primary;
    }
  }

@override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: variant == 'jalapeno'
            ? AppTheme.jalapenovGradient
            : variant == 'lumad'
                ? AppTheme.lumadGradient
                : AppTheme.maroonGradient,
        boxShadow: [AppTheme.tribalShadow],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          child: Row(
            children: [
              // Menu button (left side)
              IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: () => Scaffold.of(context).openDrawer(),
                color: Colors.white,
                tooltip: 'Menu',
              ),
              if (showBack)
                IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: () {
                    final router = GoRouter.of(context);
                    if (router.canPop()) {
                      router.pop();
                    } else if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    } else if (onBackPressed != null) {
                      onBackPressed!.call();
                    }
                  },
                  color: Colors.white,
                  tooltip: 'Back',
                )
              else if (!showBack && title != null)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.language_rounded,
                    size: 28,
                    color: Colors.white,
                  ),
                ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text(
                    title ?? 'MindaKnow',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 16);
}

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardBackground.withValues(alpha: 0.95),
        border: const Border(
          top: BorderSide(color: AppTheme.border, width: 0.5),
        ),
        boxShadow: [AppTheme.tribalShadow],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                route: '/home',
              ),
              _NavItem(
                icon: Icons.menu_book_rounded,
                label: 'Quizzes',
                route: '/quizzes',
              ),
              _NavItem(
                icon: Icons.person_rounded,
                label: 'Profile',
                route: '/profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String route;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = _isCurrentRoute(context, route);

    return Material(
      color: Colors.transparent,
      child: InkWell(
onTap: () {
          if (!isActive) {
            context.go(route);
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isActive ? AppTheme.primary : AppTheme.mutedForeground,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isActive ? AppTheme.primary : AppTheme.mutedForeground,
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _isCurrentRoute(BuildContext context, String route) {
    final location = GoRouterState.of(context).uri.path;
    return location == route;
  }
}
