import '../models/engine_record.dart';

class EngineCalculator {
  static int totalSeconds(List<EngineRecord> records) {
    return records.fold<int>(
      0,
      (int total, EngineRecord record) => total + record.runSeconds,
    );
  }
}
