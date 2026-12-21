import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:freelancer/core/invoice/invoice_pdf_builder.dart';
import 'package:freelancer/core/invoice/invoice_pdf_model.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:share_plus/share_plus.dart';

/// Builds the invoice PDF from the snapshot and opens the OS share sheet.
/// The file is named `Factuur-2026-0001.pdf` / `Invoice-2026-0001.pdf`
/// (invoice language) and removed from the temp folder afterwards (it holds
/// the IBAN).
abstract final class InvoicePdfShare {
  /// Test hook: receives the finished PDF instead of opening the share sheet.
  static Future<void> Function(Uint8List bytes, String fileName)? testShare;

  /// Composes the content model in the invoice language.
  static InvoicePdfModel model(Invoice inv, List<InvoiceLine> lines,
      {DateTime? creditsIssueDate}) {
    final l10n = lookupAppLocalizations(InvoicePdfModel.localeFor(inv));
    return InvoicePdfModel.compose(inv, lines, l10n,
        creditsIssueDate: creditsIssueDate);
  }

  /// A credit note says "Betreft factuur X van {date}": the credited invoice's
  /// date is read once (best effort; without it the date is left out).
  static Future<DateTime?> _creditedDate(Invoice inv) async {
    final id = inv.creditsInvoiceId;
    if (!inv.isCreditNote || id == null) return null;
    try {
      return (await InvoiceService.getInvoice(id))?.issueDate;
    } catch (_) {
      return null;
    }
  }

  /// The PDF language is the invoice's, not the viewer's: an English app can
  /// print a Dutch invoice, so that locale's date data must be loaded first.
  static Future<void> _ensureDateData(Invoice inv) =>
      initializeDateFormatting(InvoicePdfModel.languageFor(inv));

  static Future<Uint8List> bytes(Invoice inv, List<InvoiceLine> lines) async {
    await _ensureDateData(inv);
    return InvoicePdfBuilder.build(
        model(inv, lines, creditsIssueDate: await _creditedDate(inv)));
  }

  /// Throws on failure; the caller shows "Could not create the PDF".
  static Future<void> share(Invoice inv, List<InvoiceLine> lines,
      {Rect? origin}) async {
    await _ensureDateData(inv);
    final m = model(inv, lines, creditsIssueDate: await _creditedDate(inv));
    final data = await InvoicePdfBuilder.build(m);
    if (testShare != null) {
      await testShare!(data, m.fileName);
      return;
    }
    if (kIsWeb) {
      await SharePlus.instance.share(ShareParams(
        files: [
          XFile.fromData(data,
              mimeType: 'application/pdf', name: m.fileName),
        ],
        sharePositionOrigin: origin,
      ));
      return;
    }
    final dir = await Directory.systemTemp.createTemp('hupworks-invoice-');
    final file = File('${dir.path}/${m.fileName}');
    try {
      await file.writeAsBytes(data, flush: true);
      await SharePlus.instance.share(ShareParams(
        files: [
          XFile(file.path, mimeType: 'application/pdf', name: m.fileName),
        ],
        sharePositionOrigin: origin,
      ));
    } finally {
      try {
        await dir.delete(recursive: true);
      } catch (_) {}
    }
  }
}
