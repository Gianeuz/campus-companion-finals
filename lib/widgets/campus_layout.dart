import 'package:material_ui/material_ui.dart';

class CampusBody extends StatelessWidget {
  const CampusBody({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: children,
          ),
        ),
      ),
    );
  }
}

class CampusDrawer extends StatelessWidget {
  const CampusDrawer({super.key, required this.onAbout});

  final bool onAbout;

  @override
  Widget build(BuildContext context) {
    return NavigationDrawer(
      selectedIndex: onAbout ? 1 : 0,
      onDestinationSelected: (index) {
        final navigator = Navigator.of(context);
        navigator.pop(); // Close the drawer before changing routes.
        if (index == 0 && onAbout) {
          navigator.popUntil((route) => route.isFirst);
        } else if (index == 1 && !onAbout) {
          navigator.pushNamed('/about');
        }
      },
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 24, 24, 16),
          child: Text(
            'Campus Companion',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.home_outlined),
          label: Text('Home'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.info_outline),
          label: Text('About'),
        ),
      ],
    );
  }
}
