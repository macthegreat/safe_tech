class EngineRecord {
  final int runSeconds;

  EngineRecord(this.runSeconds);

  factory EngineRecord.fromGpspos(List r) {
    final start = int.parse(r[17].toString());
    final end = int.parse(r[18].toString());
    return EngineRecord(end - start);
  }
}
