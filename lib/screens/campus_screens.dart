import 'package:material_ui/material_ui.dart';

import '../campus_resource.dart';
import '../widgets/campus_layout.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Companion')),
      drawer: const CampusDrawer(onAbout: false),
      body: CampusBody(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xFF173C2B),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.school_outlined, color: Color(0xFFBCE3C5)),
                  const SizedBox(height: 12),
                  Text(
                    'Connected Campus Hub',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Welcome back, Alex.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFFD1E8D6),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.tonalIcon(
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/profile'),
                    icon: const Icon(Icons.person_outline),
                    label: const Text('Open Profile'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Campus Resources', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          for (final resource in campusResources)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.primaryContainer,
                    foregroundColor: theme.colorScheme.onPrimaryContainer,
                    child: Icon(resource.icon),
                  ),
                  title: Text(resource.title),
                  subtitle: Text('${resource.id} · ${resource.ratingLabel}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ResourceDetailScreen(resource: resource),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      drawer: const CampusDrawer(onAbout: true),
      body: CampusBody(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.school_outlined,
                    color: theme.colorScheme.primary,
                    size: 32,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'About Campus Companion',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Explore campus resources, review your student profile, '
                    'and try a generated community profile from Random User.',
                  ),
                  const Divider(height: 36),
                  Text('UrbanScope', style: theme.textTheme.titleMedium),
                  Text(
                    'DCIT 26 · Finals Practical Examination',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
