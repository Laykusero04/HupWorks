import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Lists the bundled invoice PDF font (Roboto, Apache 2.0) on the app's
/// licence page. Call once at startup.
void registerInvoiceFontLicense() {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(
      const ['Roboto (invoice PDF font)'],
      await rootBundle.loadString('assets/fonts/Roboto_LICENSE.txt'),
    );
  });
}
