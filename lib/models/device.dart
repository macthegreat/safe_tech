class Device {
  final String id;
  final String name;

  Device({required this.id, required this.name});

  factory Device.fromGpspos(List r) {
    return Device(
      id: r[0],
      name: r[5].toString().isEmpty ? r[0] : r[5],
    );
  }
}
