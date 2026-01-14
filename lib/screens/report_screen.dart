import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../models/device.dart';
import '../core/engine_calculator.dart';
import '../services/alert_service.dart';
import '../services/pdf_service.dart';
import 'package:printing/printing.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  List<Device> devices = [];
  Device? selectedDevice;
  DateTime start = DateTime.now().subtract(const Duration(days: 30));
  DateTime end = DateTime.now();
  int totalSeconds = 0;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    loadDevices();
  }

  Future<void> loadDevices() async {
    final list = await ApiService.getDevices();
    setState(() {
      devices = list;
      selectedDevice = list.isNotEmpty ? list.first : null;
    });
  }

  Future<void> fetchReport() async {
    if (selectedDevice == null) return;

    setState(() => loading = true);

    final records = await ApiService.getEngineReport(
      selectedDevice!.id,
      start.millisecondsSinceEpoch ~/ 1000,
      end.millisecondsSinceEpoch ~/ 1000,
    );

    totalSeconds = EngineCalculator.totalSeconds(records);
    await AlertService.checkAlert(totalSeconds);

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final int totalHours = (totalSeconds / 3600).floor();
    final String hoursText = (totalSeconds / 3600).toStringAsFixed(2);

    return Scaffold(
      appBar: AppBar(title: const Text("Engine Report")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButton<Device>(
              value: selectedDevice,
              items: devices
                  .map((d) => DropdownMenuItem(value: d, child: Text(d.name)))
                  .toList(),
              onChanged: (v) => setState(() => selectedDevice = v),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: loading ? null : fetchReport,
              child: const Text("Fetch Report"),
            ),
            const SizedBox(height: 20),
            if (loading) const CircularProgressIndicator(),
            if (!loading && totalSeconds > 0)
              Column(
                children: [
                  Text(
                    "Total Engine ON Time: $hoursText hours",
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    child: const Text("Export PDF"),
                    onPressed: () async {
                      final pdf = PdfService.buildReport(
                        selectedDevice!.name,
                        "$start - $end",
                        totalHours,
                      );

                      await Printing.layoutPdf(
                        onLayout: (f) async => pdf.save(),
                      );
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
