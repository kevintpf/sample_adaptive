import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sample_app/app/ui/breakpoints.dart';

/// The main page of the app, acting as a shell for showing the pages selected by the
/// navigation components.
///
/// This shell is adaptive:
/// - **Small screens**: Uses a [NavigationBar] at the bottom.
/// - **Medium/Large screens**: Uses a [NavigationRail] on the left.
class AdaptiveNavigationShell extends StatelessWidget {
  const AdaptiveNavigationShell({required this.navigationShell, super.key});

  static const routeName = 'main';

  final StatefulNavigationShell navigationShell;

  void handleDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSmall = Breakpoints.isSmall(context);

    if (isSmall) {
      return Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          onDestinationSelected: handleDestinationSelected,
          selectedIndex: navigationShell.currentIndex,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.grid_view_outlined), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.search), label: 'Example'),
          ],
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            onDestinationSelected: handleDestinationSelected,
            selectedIndex: navigationShell.currentIndex,
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.grid_view_outlined),
                label: Text('Home'),
              ),
              NavigationRailDestination(icon: Icon(Icons.search), label: Text('Example')),
            ],
          ),
          Expanded(child: navigationShell),
        ],
      ),
    );
  }
}

class NavigationDestinationIconSvg extends StatelessWidget {
  const NavigationDestinationIconSvg({
    required this.svgPath,
    required this.isSeletected,
    super.key,
  });

  final String svgPath;
  final bool isSeletected;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      svgPath,
      height: 30,
      colorFilter: ColorFilter.mode(
        isSeletected //
            ? Theme.of(context).navigationBarTheme.backgroundColor!
            : Theme.of(context).colorScheme.onSurface,
        BlendMode.srcIn,
      ),
    );
  }
}

/// The home page that's shown inside the [NavigationBar].
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const routeName = 'home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(child: Text('Welcome!')),
    );
  }
}
