import 'package:material_ui/material_ui.dart';

import '../community_profile.dart';
import '../widgets/campus_layout.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.loadProfile});

  final Future<CommunityProfile> Function() loadProfile;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<CommunityProfile> _profile;

  @override
  void initState() {
    super.initState();
    _profile = widget.loadProfile();
  }

  void _refresh() {
    setState(() {
      _profile = widget.loadProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: CampusBody(
        children: [
          const Card(
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              leading: CircleAvatar(child: Icon(Icons.school_outlined)),
              title: Text('Alex Santos'),
              subtitle: Text('BS Computer Science · 3rd Year · Section 1'),
            ),
          ),
          const SizedBox(height: 24),
          Text('Community Profile', style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          const Text('Meet a randomly generated community member.'),
          const SizedBox(height: 12),
          FutureBuilder<CommunityProfile>(
            future: _profile,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 12),
                        Text('Loading profile…'),
                      ],
                    ),
                  ),
                );
              }

              final profile = snapshot.data;
              if (profile == null) {
                final error = snapshot.error;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          error is CommunityProfileException
                              ? error.message
                              : 'Unable to load a profile. Please try again.',
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: _refresh,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      leading: _ProfilePhoto(profile: profile, size: 50),
                      title: Text(profile.fullName),
                      subtitle: Text('${profile.city}, ${profile.country}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              CommunityDetailScreen(profile: profile),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _refresh,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh'),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class CommunityDetailScreen extends StatelessWidget {
  const CommunityDetailScreen({super.key, required this.profile});

  final CommunityProfile profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fields = [
      ('Email', profile.email),
      ('Phone', profile.phone),
      ('City / Country', '${profile.city}, ${profile.country}'),
      ('Username', profile.username),
      ('UUID', profile.uuid),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Community Member')),
      body: CampusBody(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ProfilePhoto(profile: profile, size: 84),
                  const SizedBox(height: 14),
                  Text(profile.fullName, style: theme.textTheme.headlineSmall),
                  const Divider(height: 32),
                  for (final (label, value) in fields)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            label,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          SelectableText(value),
                        ],
                      ),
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

class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto({required this.profile, required this.size});

  final CommunityProfile profile;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size / 2,
      child: ClipOval(
        child: Image.network(
          profile.photo.toString(),
          width: size,
          height: size,
          fit: BoxFit.cover,
          webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
          semanticLabel: 'Profile photo of ${profile.fullName}',
          errorBuilder: (_, _, _) => const Icon(Icons.person_outline),
        ),
      ),
    );
  }
}
