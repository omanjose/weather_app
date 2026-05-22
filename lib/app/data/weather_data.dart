class WeatherModel {
  final int? id;
  final DateTime timestamp;
  final double temperature; // Celsius
  final double humidity; // %
  final double pressure; // hPa
  final double rainfall; // mm

  WeatherModel({
    this.id,
    required this.timestamp,
    required this.temperature,
    required this.humidity,
    required this.pressure,
    required this.rainfall,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'timestamp': timestamp.toIso8601String(),
      'temperature': temperature,
      'humidity': humidity,
      'pressure': pressure,
      'rainfall': rainfall,
    };
  }

  factory WeatherModel.fromMap(Map<String, dynamic> m) {
    return WeatherModel(
      id: m['id'] as int?,
      timestamp: DateTime.parse(m['timestamp'] as String),
      temperature: (m['temperature'] as num).toDouble(),
      humidity: (m['humidity'] as num).toDouble(),
      pressure: (m['pressure'] as num).toDouble(),
      rainfall: (m['rainfall'] as num).toDouble(),
    );
  }
}
