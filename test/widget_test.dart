import 'dart:async';

import 'package:campus_companion_finals/campus_resource.dart';
import 'package:campus_companion_finals/community_profile.dart';
import 'package:campus_companion_finals/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

CommunityProfile generatedProfile(String name) => CommunityProfile(
  fullName: name,
  photo: Uri.https('example.com', '/portrait.jpg'),
  email: 'member@example.com',
  phone: '555-0101',
  city: 'Manila',
  country: 'Philippines',
  username: 'samplemember',
  uuid: 'a6e1a2fb-ad50-4eed-ac75-25be7ac33ee9',
);

void main() {
  testWidgets('Drawer moves from Home to About and back', (tester) async {
    await tester.pumpWidget(const CampusCompanionApp());
    expect(find.text('Connected Campus Hub'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('About Campus Companion'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Connected Campus Hub'), findsOneWidget);
  });

  testWidgets('Each resource sends its own data to its details', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 480));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const CampusCompanionApp());

    for (final resource in campusResources) {
      final title = find.text(resource.title);
      await tester.scrollUntilVisible(title, 140);
      await tester.tap(title);
      await tester.pumpAndSettle();
      expect(find.text('Resource Details'), findsOneWidget);
      expect(find.text(resource.title), findsOneWidget);
      expect(find.text('Resource ID: ${resource.id}'), findsOneWidget);
      expect(find.text('Rating: ${resource.ratingLabel}'), findsOneWidget);
      expect(find.text(resource.description), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('Profile loads, opens details, refreshes, retries, and pops', (
    tester,
  ) async {
    var pending = Completer<CommunityProfile>();
    await tester.pumpWidget(
      CampusCompanionApp(loadProfile: () => pending.future),
    );

    await tester.tap(find.text('Open Profile'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Loading profile…'), findsOneWidget);

    pending.complete(generatedProfile('Casey Rivera'));
    await tester.pumpAndSettle();
    expect(find.text('Casey Rivera'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);

    await tester.tap(find.text('Casey Rivera'));
    await tester.pumpAndSettle();
    expect(find.text('Community Member'), findsOneWidget);
    for (final field in [
      'Email',
      'Phone',
      'City / Country',
      'Username',
      'UUID',
    ]) {
      expect(find.text(field), findsOneWidget);
    }
    expect(find.text('member@example.com'), findsOneWidget);
    expect(find.text('samplemember'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    pending = Completer<CommunityProfile>();
    await tester.tap(find.text('Refresh'));
    await tester.pump();
    expect(find.text('Loading profile…'), findsOneWidget);
    pending.completeError(
      const CommunityProfileException('Connection unavailable.'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Connection unavailable.'), findsOneWidget);

    pending = Completer<CommunityProfile>();
    await tester.tap(find.text('Retry'));
    await tester.pump();
    pending.complete(generatedProfile('Riley Cruz'));
    await tester.pumpAndSettle();
    expect(find.text('Riley Cruz'), findsOneWidget);
    expect(find.text('Casey Rivera'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Connected Campus Hub'), findsOneWidget);
  });
}
