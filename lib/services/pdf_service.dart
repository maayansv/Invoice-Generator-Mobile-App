import 'package:flutter/services.dart';
import 'package:gsheet/models/invoice.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:number_to_character/number_to_character.dart';
import 'package:intl/intl.dart';

/// A service that handles PDF generation and printing.
class PdfService {
  /// Generates a PDF invoice.
  ///
  /// The [invoice] object contains all the data to be included in the PDF.
  /// If [isPreview] is true, the PDF will be displayed in a preview dialog.
  /// Otherwise, it will be shared.
  Future<void> generateInvoice(Invoice invoice, bool isPreview) async {
    final img = await networkImage(invoice.signUrl);
    var converter = NumberToCharacterConverter('en');
    final pdf = pw.Document();

    final ttf = await pw.Font.ttf(await rootBundle.load('fonts/Cambria.ttf'));
    final ttfB = await pw.Font.ttf(await rootBundle.load('fonts/cambriab.ttf'));

    pdf.addPage(pw.Page(
        margin: const pw.EdgeInsets.fromLTRB(20, 0, 20, 20),
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Container(
              decoration: pw.BoxDecoration(
                  border: pw.Border.all(
                width: 0.4,
                color: PdfColors.grey,
              )),
              child: pw.Column(children: [
                pw.Container(
                    child: pw.Column(children: [
                      pw.Container(
                          width: double.infinity,
                          height: 17,
                          alignment: pw.Alignment.center,
                          color: PdfColors.grey400,
                          child: pw.Text('INVOICE',
                              style: pw.TextStyle(
                                  font: ttf, fontWeight: pw.FontWeight.bold))),
                      pw.Text('Apollo Pharmaceutical Lab. LTD.',
                          style: pw.TextStyle(
                            font: ttfB,
                            fontSize: 22,
                          )),
                      pw.SizedBox(
                        height: 4,
                      ),
                      pw.Text(
                        'Central Sales Depo : Plot # 11, Block # Ka, Main Road-1, Section # 6, Mirpur, Dhaka 1216, Bangladesh',
                        style: pw.TextStyle(
                            font: ttfB,
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 10),
                      ),
                      pw.Text(
                        'Tel:- +88 02 9030747, 9001794, 9025719, Fax:- +88 02 900 713',
                        style: pw.TextStyle(
                            font: ttfB,
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 10),
                      ),
                      pw.Text(
                        'Mobile:- 01711-697995',
                        style: pw.TextStyle(
                            font: ttfB,
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 10),
                      ),
                    ]),
                    height: 85,
                    width: double.infinity,
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(
                        width: 0.4,
                        color: PdfColors.grey,
                      ),
                    )),
                pw.SizedBox(
                  height: 20,
                ),
                pw.Stack(alignment: pw.Alignment.center, children: [
                  pw.Divider(color: PdfColors.grey),
                  pw.DecoratedBox(
                    decoration: const pw.BoxDecoration(color: PdfColors.white),
                    child: pw.Text(' Invoice Details ',
                        style: pw.TextStyle(
                            font: ttfB,
                            fontSize: 8.5,
                            fontWeight: pw.FontWeight.bold)),
                  ),
                ]),
                pw.SizedBox(
                  height: 5,
                ),
                pw.Container(
                    decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                      width: 0.4,
                      color: PdfColors.cyan,
                    )),
                    padding: pw.EdgeInsets.fromLTRB(18, 10, 18, 15),
                    width: 530,
                    child: pw.Column(children: [
                      pw.Table(
                          columnWidths: {
                            0: pw.FixedColumnWidth(60),
                            1: pw.FixedColumnWidth(110),
                            2: pw.FixedColumnWidth(50),
                          },
                          border: pw.TableBorder.all(
                            width: 0.4,
                            color: PdfColors.grey,
                          ),
                          children: [
                            pw.TableRow(children: [
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  'Customer Name',
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  invoice.customer.name,
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  'Invoice No.',
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  'H${invoice.invoiceNumber}',
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                            ]),
                            pw.TableRow(children: [
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  'Customer Address',
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  invoice.customer.address,
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  'Sales Date',
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  DateFormat.yMMMd().format(invoice.date),
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                            ]),
                            pw.TableRow(children: [
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  'Area Name',
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  'Habiganj',
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  'TRT Name',
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text(
                                  'Habiganj',
                                  style: pw.TextStyle(font: ttf, fontSize: 10),
                                ),
                              ),
                            ]),
                          ]),
                      pw.SizedBox(height: 25),
                      pw.Table(
                          defaultVerticalAlignment:
                              pw.TableCellVerticalAlignment.middle,
                          columnWidths: {
                            0: pw.FixedColumnWidth(10),
                            1: pw.FixedColumnWidth(52),
                            2: pw.FixedColumnWidth(33), //add
                            3: pw.FixedColumnWidth(25),
                            4: pw.FixedColumnWidth(25),
                            5: pw.FixedColumnWidth(20),
                            6: pw.FixedColumnWidth(26),
                            7: pw.FixedColumnWidth(32),
                          },
                          border: pw.TableBorder.all(
                            width: 0.4,
                            color: PdfColors.grey,
                          ),
                          children: [
                            pw.TableRow(children: [
                              pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(vertical: 3),
                                  child: pw.Text('SL',
                                      style: pw.TextStyle(
                                          font: ttfB,
                                          fontSize: 11,
                                          fontWeight: pw.FontWeight.bold),
                                      textAlign: pw.TextAlign.center)),
                              pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('Product Name',
                                      style: pw.TextStyle(
                                          font: ttfB,
                                          fontSize: 11,
                                          fontWeight: pw.FontWeight.bold),
                                      textAlign: pw.TextAlign.center)),
                              pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('Type',
                                      style: pw.TextStyle(
                                          font: ttfB,
                                          fontSize: 11,
                                          fontWeight: pw.FontWeight.bold),
                                      textAlign: pw.TextAlign.center)),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text('Pack Size',
                                    style: pw.TextStyle(
                                        font: ttfB,
                                        fontSize: 11,
                                        fontWeight: pw.FontWeight.bold),
                                    textAlign: pw.TextAlign.center),
                              ),
                              pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('Quantity',
                                      style: pw.TextStyle(
                                          font: ttfB,
                                          fontSize: 11,
                                          fontWeight: pw.FontWeight.bold),
                                      textAlign: pw.TextAlign.center)),
                              pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('Bonus',
                                      style: pw.TextStyle(
                                          font: ttfB,
                                          fontSize: 11,
                                          fontWeight: pw.FontWeight.bold),
                                      textAlign: pw.TextAlign.center)),
                              pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('Unit\nPrice',
                                      style: pw.TextStyle(
                                          font: ttfB,
                                          fontSize: 11,
                                          fontWeight: pw.FontWeight.bold),
                                      textAlign: pw.TextAlign.center)),
                              pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('Total',
                                      style: pw.TextStyle(
                                          font: ttfB,
                                          fontSize: 11,
                                          fontWeight: pw.FontWeight.bold),
                                      textAlign: pw.TextAlign.center)),
                            ])
                          ]),
                      pw.ListView.builder(
                          itemBuilder: (context, index) {
                            final item = invoice.items[index];
                            return pw.Table(
                                columnWidths: {
                                  0: pw.FixedColumnWidth(10),
                                  1: pw.FixedColumnWidth(52),
                                  2: pw.FixedColumnWidth(33), //add
                                  3: pw.FixedColumnWidth(25),
                                  4: pw.FixedColumnWidth(25),
                                  5: pw.FixedColumnWidth(20),
                                  6: pw.FixedColumnWidth(26),
                                  7: pw.FixedColumnWidth(32),
                                },
                                border: pw.TableBorder.all(
                                  width: 0.4,
                                  color: PdfColors.grey,
                                ),
                                children: [
                                  pw.TableRow(children: [
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text((index + 1).toString(),
                                            textAlign: pw.TextAlign.center)),
                                    pw.Padding(
                                      padding: pw.EdgeInsets.all(3),
                                      child: pw.Text(item.product.name,
                                          style: pw.TextStyle(
                                              font: ttf, fontSize: 11)),
                                    ),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text(item.product.type,
                                            style: pw.TextStyle(
                                                font: ttf, fontSize: 11))),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text(item.product.packSize,
                                            style: pw.TextStyle(
                                                font: ttf, fontSize: 11))),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text(item.quantity.toString(),
                                            style: pw.TextStyle(
                                                font: ttf, fontSize: 11),
                                            textAlign: pw.TextAlign.center)),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text(item.bonus.toString(),
                                            style: pw.TextStyle(
                                                font: ttf, fontSize: 11),
                                            textAlign: pw.TextAlign.center)),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text(
                                            item.product.unitPrice
                                                .toStringAsFixed(2),
                                            style: pw.TextStyle(
                                                font: ttf, fontSize: 11),
                                            textAlign: pw.TextAlign.center)),
                                    pw.Padding(
                                        padding:
                                            pw.EdgeInsets.fromLTRB(3, 3, 10, 3),
                                        child: pw.Text(
                                            '${(item.product.unitPrice * item.quantity).toStringAsFixed(2)}',
                                            style: pw.TextStyle(
                                                font: ttf, fontSize: 11),
                                            textAlign: pw.TextAlign.right)),
                                  ])
                                ]);
                          },
                          itemCount: invoice.items.length),
                      pw.ListView.builder(
                          itemBuilder: (context, index) {
                            return pw.Table(
                                columnWidths: {
                                  0: pw.FixedColumnWidth(10),
                                  1: pw.FixedColumnWidth(52),
                                  2: pw.FixedColumnWidth(33), //add
                                  3: pw.FixedColumnWidth(25),
                                  4: pw.FixedColumnWidth(25),
                                  5: pw.FixedColumnWidth(20),
                                  6: pw.FixedColumnWidth(26),
                                  7: pw.FixedColumnWidth(32),
                                },
                                border: pw.TableBorder.all(
                                  width: 0.4,
                                  color: PdfColors.grey,
                                ),
                                children: [
                                  pw.TableRow(children: [
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text('')),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text('')),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text('')),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text('')),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text('')),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text('')),
                                    pw.Padding(
                                        padding: pw.EdgeInsets.all(3),
                                        child: pw.Text('')),
                                    pw.Padding(
                                      padding:
                                          pw.EdgeInsets.fromLTRB(3, 3, 10, 3),
                                      child: pw.Text('-',
                                          textAlign: pw.TextAlign.right),
                                    ),
                                  ])
                                ]);
                          },
                          itemCount: 2),
                      pw.Table(
                        columnWidths: {
                          0: pw.FixedColumnWidth(191),
                          1: pw.FixedColumnWidth(32),
                        },
                        border: pw.TableBorder.all(
                          width: 0.4,
                          color: PdfColors.grey,
                        ),
                        children: [
                          pw.TableRow(children: [
                            pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text('Total Trade Price  ',
                                    style:
                                        pw.TextStyle(font: ttf, fontSize: 11),
                                    textAlign: pw.TextAlign.right)),
                            pw.Padding(
                              padding: pw.EdgeInsets.fromLTRB(3, 3, 10, 3),
                              child: pw.Text(invoice.subtotal.toStringAsFixed(2),
                                  style: pw.TextStyle(font: ttf, fontSize: 11),
                                  textAlign: pw.TextAlign.right),
                            ),
                          ])
                        ],
                      ),
                      pw.Table(
                        columnWidths: {
                          0: pw.FixedColumnWidth(191),
                          1: pw.FixedColumnWidth(32),
                        },
                        border: pw.TableBorder.all(
                          width: 0.4,
                          color: PdfColors.grey,
                        ),
                        children: [
                          pw.TableRow(children: [
                            pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text('Add Vat (15%)  ',
                                    style:
                                        pw.TextStyle(font: ttf, fontSize: 11),
                                    textAlign: pw.TextAlign.right)),
                            pw.Padding(
                              padding: pw.EdgeInsets.fromLTRB(3, 3, 10, 3),
                              child: pw.Text(
                                  '${invoice.tax.toStringAsFixed(2)}',
                                  style: pw.TextStyle(font: ttf, fontSize: 11),
                                  textAlign: pw.TextAlign.right),
                            ),
                          ])
                        ],
                      ),
                      pw.Table(
                        columnWidths: {
                          0: pw.FixedColumnWidth(191),
                          1: pw.FixedColumnWidth(32),
                        },
                        border: pw.TableBorder.all(
                          width: 0.4,
                          color: PdfColors.grey,
                        ),
                        children: [
                          pw.TableRow(children: [
                            pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text('        Net Payable  ',
                                    style:
                                        pw.TextStyle(font: ttf, fontSize: 11),
                                    textAlign: pw.TextAlign.right)),
                            pw.Padding(
                              padding: pw.EdgeInsets.fromLTRB(3, 3, 10, 3),
                              child: pw.Text('${invoice.total.toStringAsFixed(2)}',
                                  style: pw.TextStyle(font: ttf, fontSize: 11),
                                  textAlign: pw.TextAlign.right),
                            ),
                          ])
                        ],
                      ),
                      pw.Table(
                        defaultVerticalAlignment:
                            pw.TableCellVerticalAlignment.middle,
                        columnWidths: {
                          0: pw.FixedColumnWidth(30),
                          1: pw.FixedColumnWidth(70),
                        },
                        border: pw.TableBorder.all(
                          width: 0.4,
                          color: PdfColors.grey,
                        ),
                        children: [
                          pw.TableRow(children: [
                            pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text('Chargeable Amount(in \n words)',
                                    style:
                                        pw.TextStyle(font: ttf, fontSize: 11),
                                    textAlign: pw.TextAlign.center)),
                            pw.Padding(
                              padding: pw.EdgeInsets.fromLTRB(7, 3, 3, 3),
                              child: pw.Text(
                                  '${converter.convertDouble(double.parse(invoice.total.toStringAsFixed(2)))} Only',
                                  style: pw.TextStyle(font: ttf, fontSize: 11),
                                  textAlign: pw.TextAlign.left),
                            ),
                          ])
                        ],
                      ),
                      pw.SizedBox(height: 20),
                      pw.Table(
                        columnWidths: {
                          0: pw.FixedColumnWidth(10),
                          1: pw.FixedColumnWidth(10),
                          2: pw.FixedColumnWidth(10),
                        },
                        border: pw.TableBorder.all(
                          width: 0.4,
                          color: PdfColors.grey,
                        ),
                        children: [
                          pw.TableRow(children: [
                            pw.Container(height: 25),
                            pw.Container(),
                            pw.Center(
                              child: pw.Container(
                                height: 25,
                                width: double.infinity,
                                child: pw.Image(img),
                              ),
                            ),
                          ]),
                          pw.TableRow(children: [
                            pw.Container(),
                            pw.Container(),
                            pw.Container(),
                          ]),
                        ],
                      ),
                      pw.Table(
                        defaultVerticalAlignment:
                            pw.TableCellVerticalAlignment.middle,
                        columnWidths: {
                          0: pw.FixedColumnWidth(10),
                          1: pw.FixedColumnWidth(10),
                          2: pw.FixedColumnWidth(10),
                        },
                        border: pw.TableBorder.all(
                          width: 0.4,
                          color: PdfColors.grey,
                        ),
                        children: [
                          pw.TableRow(children: [
                            pw.Container(
                                alignment: pw.Alignment.center,
                                height: 50,
                                child: pw.Text(
                                    'Signature Of Customer\n(Received the above Goods in good\ncondition)',
                                    style: pw.TextStyle(font: ttf, fontSize: 9),
                                    textAlign: pw.TextAlign.center)),
                            pw.Container(
                                alignment: pw.Alignment.center,
                                height: 50,
                                child: pw.Text(
                                    'Signature of Verified by\n(On behalf of Apollo Pharmaceutical\nLab. Ltd.)',
                                    style: pw.TextStyle(font: ttf, fontSize: 9),
                                    textAlign: pw.TextAlign.center)),
                            pw.Container(
                                alignment: pw.Alignment.center,
                                height: 50,
                                child: pw.Text(
                                    'Signature of Sales Person\n(On behalf of Apollo Pharmaceutical\nLab. Ltd',
                                    style: pw.TextStyle(font: ttf, fontSize: 9),
                                    textAlign: pw.TextAlign.center)),
                          ]),
                          pw.TableRow(children: [
                            pw.Container(),
                            pw.Container(),
                            pw.Container(),
                          ]),
                        ],
                      ),
                    ]))
              ]));
        }));

    if (isPreview) {
      await Printing.layoutPdf(
          onLayout: (PdfPageFormat format) async => pdf.save());
    } else {
      await Printing.sharePdf(
          bytes: await pdf.save(), filename: 'H${invoice.invoiceNumber}.pdf');
    }
  }
}
