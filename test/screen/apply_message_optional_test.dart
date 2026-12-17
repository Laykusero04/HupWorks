import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/l10n/app_localizations.dart';

/// T-0232: the application message is optional with no minimum length.
/// CreateCustomerOffer needs a live job post, so this checks the source and
/// the copy instead of pumping the screen.
void main() {
  test('apply screen has no minimum-length rule, helper or counter', () {
    final src = File(
            'lib/screen/seller screen/buyer request/create_customer_offer.dart')
        .readAsStringSync();
    expect(src.contains('_coverLetterMinChars'), isFalse);
    expect(src.contains('offerMessageMinChars'), isFalse);
    expect(src.contains('offerMessageMinHint'), isFalse);
    expect(src.contains('offerMessageCharCount'), isFalse);
    expect(src.contains('guideApplyMessageDesc('), isFalse);
    // Empty stays null (sent as no message).
    expect(src, contains('coverLetter: cover.isNotEmpty ? cover : null'));
  });

  test('the tour copy no longer mentions a number of characters', () {
    for (final l in ['en', 'nl']) {
      final t = lookupAppLocalizations(Locale(l)).guideApplyMessageOptionalDesc;
      expect(RegExp(r'\d').hasMatch(t), isFalse, reason: l);
    }
    expect(lookupAppLocalizations(const Locale('en')).guideApplyMessageOptionalDesc,
        'Say why you fit. Optional.');
    expect(lookupAppLocalizations(const Locale('nl')).guideApplyMessageOptionalDesc,
        'Vertel waarom je past. Optioneel.');
  });
}
