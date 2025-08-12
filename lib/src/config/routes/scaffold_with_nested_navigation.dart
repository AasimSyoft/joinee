import 'package:flutter_svg/svg.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

import '../../../common_libs.dart';
import '../../../gen/assets.gen.dart';
import '../../features/home/presentation/screens/train_your_ai_screen.dart';
import '../../features/home/presentation/widgets/drawer_widget.dart';

class ScaffoldWithNestedNavigation extends ConsumerWidget {
  const ScaffoldWithNestedNavigation({required this.navigationShell, Key? key})
    : super(key: key ?? const ValueKey('scaffold_with_nested_navigation'));

  final StatefulNavigationShell navigationShell;

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navItems = <NavItem>[
      NavItem(
        label: 'Home',
        // icon: HugeIcons.strokeRoundedHome11,
        icon: Assets.svg.homeInactive.path,
        activeIcon: Assets.svg.homeActive.path,
      ),
      NavItem(
        label: 'Matches',
        icon: Assets.svg.sparklesInactive.path,
        activeIcon: Assets.svg.sparklesActive.path,
      ),
      NavItem(
        label: 'Inbox',
        icon: Assets.svg.inboxInactive.path,
        activeIcon: Assets.svg.inboxActive.path,
      ),
      NavItem(
        label: 'Chat',
        icon: Assets.svg.chatInactive.path,
        activeIcon: Assets.svg.chatActive.path,
      ),
      // const NavItem(label: 'Account', icon: HugeIcons.strokeRoundedUserCircle),
    ];
    final size = MediaQuery.sizeOf(context);
    Widget widget = ScaffoldWithNavigationBar(
      body: navigationShell,
      currentIndex: navigationShell.currentIndex,
      onDestinationSelected: _goBranch,
      navItems: navItems,
    );
    if (size.width < 450) {
      widget = ScaffoldWithNavigationBar(
        body: navigationShell,
        currentIndex: navigationShell.currentIndex,
        onDestinationSelected: _goBranch,
        navItems: navItems,
      );
    } else {
      widget = ScaffoldWithNavigationRail(
        body: navigationShell,
        currentIndex: navigationShell.currentIndex,
        onDestinationSelected: _goBranch,
        navItems: navItems,
      );
    }
    return StatusBarStyleModifier(child: widget);
  }
}

class ScaffoldWithNavigationBar extends StatelessWidget {
  const ScaffoldWithNavigationBar({
    required this.body,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.navItems,
    super.key,
  });

  final Widget body;
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavItem> navItems;

  static final GlobalKey<ScaffoldState> scaffoldKey =
      GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final isDark = context.colorScheme.brightness == Brightness.dark;
    return Scaffold(
      key: scaffoldKey,
      drawer: const DrawerWidget(),
      body: body,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context, rootNavigator: true).push(
            MaterialPageRoute<void>(
              fullscreenDialog: true,
              builder: (context) => const TrainYourAiScreen(),
            ),
          );
        },
        shape: const CircleBorder(),
        child: Image.asset(
          isDark ? Assets.images.logo.path : Assets.images.logoWhite.path,
          width: 24,
          height: 24,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: StylishBottomBar(
        currentIndex: currentIndex,
        onTap: onDestinationSelected,
        fabLocation: StylishBarFabLocation.center,
        option: AnimatedBarOptions(),
        notchStyle: NotchStyle.circle,
        backgroundColor: context.colorScheme.surface,
        items: navItems
            .map(
              (item) => BottomBarItem(
                icon: SvgPicture.asset(
                  item.icon,
                  colorFilter: isDark
                      ? ColorFilter.mode(
                          context.colorScheme.onSurface,
                          BlendMode.srcIn,
                        )
                      : null,
                ),
                selectedIcon: SvgPicture.asset(
                  item.activeIcon,
                  colorFilter: isDark
                      ? ColorFilter.mode(
                          context.colorScheme.onSurface,
                          BlendMode.srcIn,
                        )
                      : null,
                ),
                title: Text(item.label),
                selectedColor: context.colorScheme.primary,
                showBadge: item.label == 'Inbox',
                badge: const Text('9+'),
                badgeColor: context.colorScheme.primary,
              ),
            )
            .toList(),
      ),
    );
  }
}

class ScaffoldWithNavigationRail extends StatelessWidget {
  const ScaffoldWithNavigationRail({
    required this.body,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.navItems,
    super.key,
  });

  final Widget body;
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavItem> navItems;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: currentIndex,
            onDestinationSelected: onDestinationSelected,
            labelType: NavigationRailLabelType.all,
            destinations: navItems
                .map(
                  (item) => NavigationRailDestination(
                    icon: SvgPicture.asset(item.icon),
                    label: Text(item.label),
                  ),
                )
                .toList(),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: body),
        ],
      ),
    );
  }
}

class NavItem {
  const NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final String icon;
  final String activeIcon;
}

class NavBarItem {
  const NavBarItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final String icon;
  final String activeIcon;
}
