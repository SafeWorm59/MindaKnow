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
  final String variant;
  final String pattern;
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
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/images/App Icon.png',
                      width: 56,
                      height: 56,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Image.asset(
                    'assets/images/MindaKnow Vector.png',
                    width: 140,
                    height: 40,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 6),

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

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  _DrawerDropdown(
                    title: 'Moro Tribes',
                    icon: Icons.arrow_drop_down_rounded,
                    tribes: _moroTribes,
                  ),
                  _DrawerDropdown(
                    title: 'Lumad Tribes',
                    icon: Icons.arrow_drop_down_rounded,
                    tribes: _lumadTribes,
                  ),
                  const Divider(color: Colors.white24),
                  _DrawerItem(icon: Icons.info_outline_rounded, title: 'Dev Info'),
                  _DrawerItem(icon: Icons.star_outline_rounded, title: 'Rate App'),
                  _DrawerItem(icon: Icons.settings_outlined, title: 'Settings'),
                ],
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
        child: SizedBox(
          height: 72, // 🔥 increased from kToolbarHeight+16
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: () => Scaffold.of(context).openDrawer(),
                color: Colors.white,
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
                )
              else if (!showBack && title != null)
                Expanded(
                  child: Center(
                    child: Image.asset(
                      'assets/images/MindaKnow Logotype Inverted.png',
                      height: 56, // 🔥 increased from 40
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

              const SizedBox(width: 48),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardBackground.withValues(alpha: 0.95),
        border: const Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(icon: Icons.home_rounded, label: 'Home', route: '/home'),
            _NavItem(icon: Icons.menu_book_rounded, label: 'Quizzes', route: '/quizzes'),
            _NavItem(icon: Icons.person_rounded, label: 'Profile', route: '/profile'),
          ],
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
    final isActive = GoRouterState.of(context).uri.path == route;

    return InkWell(
      onTap: () {
        if (!isActive) context.go(route);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? AppTheme.primary : AppTheme.mutedForeground,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                color: isActive ? AppTheme.primary : AppTheme.mutedForeground,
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
        ListTile(
          leading: Icon(Icons.arrow_drop_down, color: Colors.white),
          title: Text(widget.title, style: const TextStyle(color: Colors.white)),
          trailing: Text('${widget.tribes.length}', style: const TextStyle(color: Colors.white70)),
          onTap: () => setState(() => _isExpanded = !_isExpanded),
        ),
        if (_isExpanded)
          ...widget.tribes.map(
            (tribe) => ListTile(
              dense: true,
              leading: const Icon(Icons.circle, size: 6, color: Colors.white70),
              title: Text(tribe, style: const TextStyle(color: Colors.white70)),
              onTap: () {
                final tribeId =
                    tribe.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '-');
                Navigator.pop(context);
                context.push('/tribe/$tribeId');
              },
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
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: () => Navigator.pop(context),
    );
  }
}