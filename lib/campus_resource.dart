import 'package:material_ui/material_ui.dart';

import 'widgets/campus_layout.dart';

class CampusResource {
  const CampusResource({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
    required this.icon,
  });

  final String id;
  final String title;
  final String description;
  final double rating;
  final IconData icon;

  String get ratingLabel => '${rating.toStringAsFixed(1)} / 5';
}

const campusResources = [
  CampusResource(
    id: 'LIB-01',
    title: 'University Library',
    description:
        'Borrow course references, find a quiet study area, or ask a librarian '
        'for help locating research materials for your next project.',
    rating: 4.8,
    icon: Icons.local_library_outlined,
  ),
  CampusResource(
    id: 'LAB-02',
    title: 'Computer Laboratory',
    description:
        'Use the lab workstations to complete programming exercises, test '
        'mobile applications, and work with your group during lab hours.',
    rating: 4.6,
    icon: Icons.computer_outlined,
  ),
  CampusResource(
    id: 'SVC-03',
    title: 'Student Services',
    description:
        'Get help with campus forms, student organization inquiries, and '
        'finding the office that can assist with your concern.',
    rating: 4.7,
    icon: Icons.support_agent_outlined,
  ),
];

class ResourceDetailScreen extends StatelessWidget {
  const ResourceDetailScreen({super.key, required this.resource});

  final CampusResource resource;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Resource Details')),
      body: CampusBody(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    resource.icon,
                    size: 32,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(resource.title, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  Text('Resource ID: ${resource.id}'),
                  const SizedBox(height: 6),
                  Text('Rating: ${resource.ratingLabel}'),
                  const Divider(height: 32),
                  Text('Description', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Text(resource.description, style: theme.textTheme.bodyLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
