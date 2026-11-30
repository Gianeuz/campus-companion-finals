# Campus Companion · Connected Campus Hub

UrbanScope's DCIT 26 finals app connects the campus resource directory to a
student profile and a live Random User API demo. The app uses Flutter's Drawer
and Navigator for Home, About, Profile, and detail screens.

GitHub repository: [Gianeuz/campus-companion-finals](https://github.com/Gianeuz/campus-companion-finals)

## Contributors and coding assignments

| Member | Assigned feature | Main files |
| --- | --- | --- |
| Jeewell Nosa | Home, About, Drawer, and stack navigation | `lib/main.dart`, `lib/screens/campus_screens.dart`, `lib/widgets/campus_layout.dart` |
| BINATO, RICA MAE A. | Resource model, selectable list, and resource detail | `lib/campus_resource.dart`, `lib/screens/campus_screens.dart` |
| Gian Ticaya | Random User request, JSON parsing, and API error handling | `lib/community_profile.dart`, `test/community_profile_test.dart` |
| Shazaanee Pucan | Community profile, details, refresh, and retry | `lib/screens/profile_screen.dart`, `test/widget_test.dart` |

## Run on Android

Use Flutter 3.50 / Dart 3.14 or a compatible Flutter SDK. In the project
directory, connect an Android phone with USB debugging enabled or start an
emulator, then run:

```sh
flutter pub get
flutter devices
flutter run -d DEVICE_ID
```

Replace `DEVICE_ID` with the Android ID listed by Flutter. The community
profile and its portrait require an internet connection. Chrome is available
as a preview target with `flutter run -d chrome`. Run `flutter analyze` and
`flutter test` for static analysis and automated checks.

## Demonstrate the app

1. Use the Drawer to visit **About**, then return to **Home** through the Drawer.
2. Tap two different resources. Show how the selected resource determines the
   title, ID, description, and rating on the detail screen.
3. From Home, tap **Open Profile**. Let the generated profile load, then open its
   details and show email, phone, city and country, username, and UUID.
4. Go back to Profile and tap **Refresh**. With the phone offline, refresh to
   demonstrate the error message. Reconnect and tap **Retry**.
5. Use the app-bar back arrow to return to Home. Show the GitHub commit history
   and explain the changes in the relevant commits.

## Code walkthrough

- **Navigation.** Home opens the profile with `Navigator.of(context).pushNamed('/profile')`.
  The Profile app bar pops that route so the user returns to Home. The Drawer
  closes before opening About or returning to Home.
- **Resource details.** Each list item passes its selected `CampusResource` to
  `ResourceDetailScreen(resource: resource)`. The detail screen reads the ID,
  title, description, and rating from that object.
- **Community profile.** The Profile screen calls `widget.loadProfile()` and
  gives the resulting future to `FutureBuilder<CommunityProfile>`. Refresh
  and Retry replace the future, so the same builder shows loading, the new
  profile, or a readable error.

See the [Random User API documentation](https://randomuser.me/documentation)
for its response format. The app retains only the profile fields it displays.
