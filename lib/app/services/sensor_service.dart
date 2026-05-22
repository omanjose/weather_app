import 'dart:async';
import 'dart:math';

import '../data/db_helper.dart';
import '../data/weather_data.dart';

class SensorService {
  final _rng = Random();
  Timer? _timer;

  // subscribers can listen to new WeatherModel objects
  final StreamController<WeatherModel> _streamController = StreamController.broadcast();
  Stream<WeatherModel> get stream => _streamController.stream;

  // start simulation: new reading every 'interval' seconds
  void start({Duration interval = const Duration(seconds: 10)}) {
    stop();
    _timer = Timer.periodic(interval, (_) => _generateAndInsert());
    // generate an initial burst
    _generateAndInsert();
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _generateAndInsert() async {
    // base values for ABSU-like environment. Adjust as needed.
    final now = DateTime.now();
    final baseTemp = 28 + _rng.nextDouble() * 4 - 2; // 26-32C
    final humidity = 60 + _rng.nextDouble() * 20 - 10; // ~50-80%
    final pressure = 1010 + _rng.nextDouble() * 10 - 5; // ~1005-1020 hPa
    final rainfall = (_rng.nextDouble() < 0.3) ? double.parse((_rng.nextDouble()*10).toStringAsFixed(2)) : 0.0;

    final reading = WeatherModel(
      timestamp: now,
      temperature: double.parse(baseTemp.toStringAsFixed(2)),
      humidity: double.parse(humidity.toStringAsFixed(2)),
      pressure: double.parse(pressure.toStringAsFixed(2)),
      rainfall: rainfall,
    );

    await DBHelper().insertWeather(reading);
    _streamController.add(reading);
  }

  void dispose() {
    stop();
    _streamController.close();
  }
}
