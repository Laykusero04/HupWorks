import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/services/profile_service.dart';

import '../support/qa_supabase.dart';

/// T-0228: updateSellerProfile must never erase an existing old date of birth
/// in seller_private_details (a null date used to be upserted).
void main() {
  late List<Map<String, dynamic>> privateWrites;

  setUpAll(() async {
    await initQaSupabase(
      signedIn: true,
      tables: {
        'seller_profiles': (_) => null,
        'seller_private_details': (request) {
          if (request.method == 'POST') {
            privateWrites.add(jsonDecode(request.body) as Map<String, dynamic>);
          }
          return null;
        },
        'profiles': (_) => null,
      },
    );
  });

  setUp(() => privateWrites = []);

  test('no date passed: the upsert has no date_of_birth column at all',
      () async {
    await ProfileService.updateSellerProfile(
      jobTitle: 'Waiter',
      about: '',
      skills: const [],
      streetAddress: 'Straat 1',
      postalCode: '1234 AB',
      clearPublicCountryCity: false,
    );
    expect(privateWrites, hasLength(1));
    expect(privateWrites.single.containsKey('date_of_birth'), isFalse);
    expect(privateWrites.single['street_address'], 'Straat 1');
  });

  test('a date that is passed is still written', () async {
    await ProfileService.updateSellerProfile(
      jobTitle: 'Waiter',
      about: '',
      skills: const [],
      dateOfBirth: DateTime(1990, 5, 7),
      clearPublicCountryCity: false,
    );
    expect(privateWrites.single['date_of_birth'], '1990-05-07');
  });

  test('updatePrivateDetails false touches the old table not at all', () async {
    await ProfileService.updateSellerProfile(
      jobTitle: 'Waiter',
      about: '',
      skills: const [],
      updatePrivateDetails: false,
      clearPublicCountryCity: false,
    );
    expect(privateWrites, isEmpty);
  });
}
