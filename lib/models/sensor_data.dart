class SensorData {
  final double temperature;
  final double humidity;
  final double pressure;
  final double gas;

  const SensorData({
    required this.temperature,
    required this.humidity,
    required this.pressure,
    required this.gas,
  });

  factory SensorData.fromJson(Map<String, dynamic> json) {
    return SensorData(
      temperature: (json["temp"] ?? 0).toDouble(),
      humidity: (json["hum"] ?? 0).toDouble(),
      pressure: (json["pres"] ?? 0).toDouble(),
      gas: (json["gas"] ?? 0).toDouble(),
    );
  }
}
