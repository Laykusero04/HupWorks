import 'dart:typed_data';

import 'package:flutter/services.dart' show ByteData, rootBundle;
import 'package:freelancer/core/invoice/invoice_pdf_model.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Draws an [InvoicePdfModel] as an A4 document with the bundled Roboto font
/// (euro sign and Dutch diacritics), 10pt body, amounts right-aligned.
/// Nothing is stored: the PDF is generated on demand from the immutable
/// snapshot, so both parties can produce the same document.
abstract final class InvoicePdfBuilder {
  static const regularAsset = 'assets/fonts/Roboto-Regular.ttf';
  static const boldAsset = 'assets/fonts/Roboto-Bold.ttf';

  /// Test hook: supply font bytes without the asset bundle.
  static Future<(ByteData, ByteData)> Function()? testFonts;

  static Future<(ByteData, ByteData)> _fonts() async {
    if (testFonts != null) return testFonts!();
    return (await rootBundle.load(regularAsset), await rootBundle.load(boldAsset));
  }

  static Future<Uint8List> build(InvoicePdfModel m) async {
    final (regularData, boldData) = await _fonts();
    final regular = pw.Font.ttf(regularData);
    final bold = pw.Font.ttf(boldData);
    final doc = pw.Document(
      title: m.documentTitle,
      author: m.author,
      creator: 'HupWorks',
      theme: pw.ThemeData.withFont(base: regular, bold: bold),
    );
    const body = pw.TextStyle(fontSize: 10);
    final strong = pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold);
    final big = pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold);
    final small = pw.TextStyle(fontSize: 8.5, color: PdfColors.grey700);

    pw.Widget lines(List<String> l, {pw.TextStyle? style}) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [for (final t in l) pw.Text(t, style: style ?? body)],
        );

    pw.Widget cell(String t,
            {bool right = false, bool head = false, bool b = false}) =>
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 3),
          child: pw.Text(t,
              textAlign: right ? pw.TextAlign.right : pw.TextAlign.left,
              style: (head || b) ? strong : body),
        );

    final cols = m.showVatColumn ? 5 : 4;
    final widths = <int, pw.TableColumnWidth>{
      0: const pw.FlexColumnWidth(4),
      1: const pw.FlexColumnWidth(1.6),
      2: const pw.FlexColumnWidth(1.6),
      if (m.showVatColumn) 3: const pw.FlexColumnWidth(1),
      cols - 1: const pw.FlexColumnWidth(1.7),
    };

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(40, 40, 40, 48),
        footer: (ctx) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Divider(color: PdfColors.grey400, thickness: 0.5),
            for (final t in m.footerLines) pw.Text(t, style: small),
          ],
        ),
        build: (ctx) => [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < m.sellerLines.length; i++)
                      pw.Text(m.sellerLines[i],
                          style: i == 0
                              ? pw.TextStyle(
                                  fontSize: 12, fontWeight: pw.FontWeight.bold)
                              : body),
                  ],
                ),
              ),
              pw.SizedBox(width: 16),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text(m.title,
                        style: pw.TextStyle(
                            fontSize: 18, fontWeight: pw.FontWeight.bold)),
                    pw.SizedBox(height: 6),
                    for (final t in m.metaLines)
                      pw.Text(t, style: body, textAlign: pw.TextAlign.right),
                  ],
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 22),
          pw.Text(m.billToHeading, style: strong),
          lines(m.billToLines),
          pw.SizedBox(height: 18),
          pw.Table(
            columnWidths: widths,
            border: const pw.TableBorder(
              top: pw.BorderSide(color: PdfColors.grey700, width: 0.8),
              horizontalInside:
                  pw.BorderSide(color: PdfColors.grey300, width: 0.5),
              bottom: pw.BorderSide(color: PdfColors.grey500, width: 0.5),
            ),
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(
                    color: PdfColors.grey200,
                    border: pw.Border(
                        bottom: pw.BorderSide(
                            color: PdfColors.grey700, width: 1))),
                children: [
                  for (var i = 0; i < m.headers.length; i++)
                    cell(m.headers[i], head: true, right: i > 0),
                ],
              ),
              for (final r in m.rows)
                pw.TableRow(children: [
                  cell(r.description),
                  cell(r.quantity, right: true),
                  cell(r.unitPrice, right: true),
                  if (m.showVatColumn) cell(r.vat, right: true),
                  cell(r.amount, right: true),
                ]),
            ],
          ),
          pw.SizedBox(height: 8),
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.SizedBox(
              width: 300,
              child: pw.Column(children: [
                for (final t in m.totals)
                  pw.Container(
                    margin: t.bold
                        ? const pw.EdgeInsets.only(top: 4)
                        : pw.EdgeInsets.zero,
                    padding: pw.EdgeInsets.symmetric(
                        vertical: t.bold ? 4 : 2, horizontal: t.bold ? 4 : 0),
                    decoration: t.bold
                        ? const pw.BoxDecoration(
                            color: PdfColors.grey200,
                            border: pw.Border(
                                top: pw.BorderSide(
                                    color: PdfColors.grey700, width: 1)))
                        : null,
                    child: pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Expanded(
                            child: pw.Text(t.label,
                                style: t.bold ? big : body)),
                        pw.SizedBox(width: 8),
                        pw.Text(t.value, style: t.bold ? big : body),
                      ],
                    ),
                  ),
              ]),
            ),
          ),
          if (m.taxNote != null) ...[
            pw.SizedBox(height: 12),
            pw.Text(m.taxNote!, style: body),
          ],
          if (m.paymentHeading != null) ...[
            pw.SizedBox(height: 16),
            pw.Text(m.paymentHeading!, style: strong),
            pw.SizedBox(height: 4),
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey500, width: 0.6)),
              child: pw.Table(
                columnWidths: const {
                  0: pw.FixedColumnWidth(110),
                  1: pw.FlexColumnWidth(),
                },
                children: [
                  for (final r in m.paymentRows)
                    pw.TableRow(children: [
                      pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(vertical: 2),
                          child: pw.Text(r.label, style: small)),
                      pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(vertical: 2),
                          child: pw.Text(r.value,
                              style: r.bold ? big : body)),
                    ]),
                ],
              ),
            ),
          ],
          if (m.noteLines.isNotEmpty) ...[
            pw.SizedBox(height: 12),
            lines(m.noteLines),
          ],
        ],
      ),
    );
    return doc.save();
  }
}
