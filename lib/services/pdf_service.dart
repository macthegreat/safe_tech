import 'package:pdf/widgets.dart' as pw;

class PdfService {
  static pw.Document buildReport(
      String vehicle, String duration, int hours) {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (c) => pw.Column(
          children: [
            pw.Text("Engine Report", style: pw.TextStyle(fontSize: 22)),
            pw.Text("Vehicle: $vehicle"),
            pw.Text("Duration: $duration"),
            pw.Text("Total Engine ON: $hours hours"),
          ],
        ),
      ),
    );
    return pdf;
  }
}
