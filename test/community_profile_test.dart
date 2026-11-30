import 'dart:convert';

import 'package:campus_companion_finals/community_profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('Random User response maps to the allowed profile fields', () async {
    final client = MockClient((request) async {
      expect(request.method, 'GET');
      expect(request.url.host, 'randomuser.me');
      expect(request.url.path, '/api/');
      return http.Response.bytes(
        utf8.encode('''
{"results":[{"name":{"first":"Ana","last":"Wójcik"},
"location":{"city":"Kraków","country":"Poland"},
"email":"ana@example.com","phone":"555-0100",
"login":{"username":"ana","uuid":"example-id","salt":"ignored","password":"ignored"},
"picture":{"large":"https://example.com/photo.jpg"}}]}
'''),
        200,
      );
    });
    final result = await fetchCommunityProfile(client: client);
    expect(result.fullName, 'Ana Wójcik');
    expect(result.city, 'Kraków');
    expect(result.country, 'Poland');
    expect(result.email, 'ana@example.com');
    expect(result.phone, '555-0100');
    expect(result.username, 'ana');
    expect(result.uuid, 'example-id');
    expect(result.photo.toString(), 'https://example.com/photo.jpg');
  });

  for (final body in ['invalid', '[]', '{"results":[]}', '{"results":[{}]}']) {
    test('Unusable data results in a readable error for $body', () async {
      final client = MockClient((_) async => http.Response(body, 200));
      await expectLater(
        fetchCommunityProfile(client: client),
        throwsA(
          isA<CommunityProfileException>().having(
            (error) => error.message,
            'message',
            contains('unusable'),
          ),
        ),
      );
    });
  }

  test('An unsuccessful HTTP status results in a readable error', () async {
    final client = MockClient((_) async => http.Response('', 503));
    await expectLater(
      fetchCommunityProfile(client: client),
      throwsA(
        isA<CommunityProfileException>().having(
          (error) => error.message,
          'message',
          contains('unavailable'),
        ),
      ),
    );
  });

  test('A connection failure results in a readable error', () async {
    final client = MockClient(
      (_) async => throw http.ClientException('Offline'),
    );
    await expectLater(
      fetchCommunityProfile(client: client),
      throwsA(
        isA<CommunityProfileException>().having(
          (error) => error.message,
          'message',
          contains('connect'),
        ),
      ),
    );
  });
}
