import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class CommunityProfile {
  const CommunityProfile({
    required this.fullName,
    required this.photo,
    required this.email,
    required this.phone,
    required this.city,
    required this.country,
    required this.username,
    required this.uuid,
  });

  final String fullName;
  final Uri photo;
  final String email;
  final String phone;
  final String city;
  final String country;
  final String username;
  final String uuid;

  factory CommunityProfile.fromResponse(String body) {
    final envelope = _object(jsonDecode(body));
    final results = envelope['results'];
    if (results is! List || results.isEmpty) {
      throw const FormatException('No generated profile');
    }
    final profile = _object(results.first);
    final name = _object(profile['name']);
    final location = _object(profile['location']);
    final login = _object(profile['login']);
    final picture = _object(profile['picture']);
    final photo = Uri.tryParse(_field(picture, 'large'));
    if (photo == null || photo.scheme != 'https' || photo.host.isEmpty) {
      throw const FormatException('Invalid profile photo');
    }
    return CommunityProfile(
      fullName: "${_field(name, 'first')} ${_field(name, 'last')}",
      photo: photo,
      email: _field(profile, 'email'),
      phone: _field(profile, 'phone'),
      city: _field(location, 'city'),
      country: _field(location, 'country'),
      username: _field(login, 'username'),
      uuid: _field(login, 'uuid'),
    );
  }

  static Map<String, dynamic> _object(Object? value) {
    if (value is! Map<String, dynamic>) {
      throw const FormatException('Expected a JSON object');
    }
    return value;
  }

  static String _field(Map<String, dynamic> object, String key) {
    final value = object[key];
    if (value is! String || value.trim().isEmpty) {
      throw const FormatException('Missing profile field');
    }
    return value.trim();
  }
}

class CommunityProfileException implements Exception {
  const CommunityProfileException(this.message);

  final String message;
}

Future<CommunityProfile> fetchCommunityProfile({http.Client? client}) async {
  final endpoint = Uri.https('randomuser.me', '/api/', {
    'inc': 'name,location,email,phone,login,picture',
    'noinfo': '',
  });
  final requester = client ?? http.Client();
  try {
    final response = await requester
        .get(endpoint)
        .timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) {
      throw const CommunityProfileException(
        'The profile service is unavailable. Try again in a moment.',
      );
    }
    return CommunityProfile.fromResponse(utf8.decode(response.bodyBytes));
  } on FormatException {
    throw const CommunityProfileException(
      'The service returned an unusable profile. Try again for another one.',
    );
  } on TimeoutException {
    throw const CommunityProfileException(
      'The request timed out. Check your connection and try again.',
    );
  } on http.ClientException {
    throw const CommunityProfileException(
      'Could not connect to the profile service. Check your connection and try again.',
    );
  } finally {
    if (client == null) requester.close();
  }
}
