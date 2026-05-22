import 'dart:async';
import 'package:get/get.dart';
import '../data/weather_data.dart';
import '../data/weather_repository.dart';
import '../services/sensor_service.dart';
import '../services/kmeans.dart';
import 'package:intl/intl.dart';

class WeatherController extends GetxController {
  final WeatherRepository _repo = WeatherRepository();
  final SensorService _sensor = SensorService();

  final isLoading = false.obs;
  final hasError = false.obs;
  final readings = <WeatherModel>[].obs;
  final clusters = <int>[].obs;
  final clusterLabels = <String>[].obs; // human labels e.g., 'Hot & Humid'
  final lastForecast = RxnString();
  final autoRefresh = true.obs;
  final isDarkMode = false.obs;

  StreamSubscription<WeatherModel>? _sensorSub;
  Timer? _refreshTimer;

  @override
  void onInit() {
    super.onInit();
    _initDBAndStream();
  }

  @override
  void onClose() {
    _sensor.dispose();
    _sensorSub?.cancel();
    _refreshTimer?.cancel();
    super.onClose();
  }

  Future<void> _initDBAndStream() async {
    try {
      isLoading.value = true;
      await _loadReadings();
      // start simulated sensors (interval 10s) — change for production
      _sensor.start(interval: const Duration(seconds: 10));
      _sensorSub = _sensor.stream.listen((reading) async {
        // on new reading, update local state and optionally re-run clustering & forecast
        readings.insert(0, reading); // newest first
        if (readings.length > 1000) readings.removeLast();
        if (autoRefresh.value) {
          await runClusteringAndForecast();
        }
      });

      // periodic background refresh that also recomputes clusters every minute
      _refreshTimer = Timer.periodic(const Duration(seconds: 60), (_) async {
        if (autoRefresh.value) await runClusteringAndForecast();
      });
    } catch (e) {
      hasError.value = true;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadReadings() async {
    final all = await _repo.fetchLastN(500); // keep 500 latest
    readings.assignAll(all);
    if (readings.isNotEmpty) {
      await runClusteringAndForecast();
    }
  }

  // Simple feature builder and KMeans clustering
  Future<void> runClusteringAndForecast({int k = 3}) async {
    try {
      if (readings.isEmpty) return;
      isLoading.value = true;
      // prepare features: [temp, humidity, pressure, rainfall]
      final features = readings.map((r) => [r.temperature, r.humidity, r.pressure, r.rainfall]).toList();
      final kmeans = KMeans(k: k);
      final labels = kmeans.fit(features);
      clusters.assignAll(labels);

      // infer label names by computing centroid characteristics
      final centroids = _computeCentroids(features, labels, k);
      clusterLabels.assignAll(centroids.map((c) => _describeCentroid(c)).toList());

      // simple forecast: assume next state ~ centroid of recent cluster
      if (labels.isNotEmpty) {
        final recentLabel = labels.first;
        final centroid = centroids[recentLabel];
        // craft a short human readable forecast
        lastForecast.value = _formatForecastFromCentroid(centroid);
      }
    } catch (e) {
      hasError.value = true;
    } finally {
      isLoading.value = false;
    }
  }

  List<List<double>> _computeCentroids(List<List<double>> data, List<int> labels, int k) {
    final dim = data[0].length;
    List<List<double>> centroids = List.generate(k, (_) => List.filled(dim, 0.0));
    List<int> counts = List.filled(k, 0);
    for (int i = 0; i < data.length; i++) {
      final lab = labels[i];
      counts[lab]++;
      for (int d = 0; d < dim; d++) centroids[lab][d] += data[i][d];
    }
    for (int c = 0; c < k; c++) {
      if (counts[c] == 0) continue;
      for (int d = 0; d < dim; d++) centroids[c][d] /= counts[c];
    }
    return centroids;
  }

  String _describeCentroid(List<double> c) {
    final temp = c[0];
    final hum = c[1];
    final rain = c[3];
    if (rain > 2.0) return 'Rainy';
    if (temp > 30 && hum > 65) return 'Hot & Humid';
    if (temp < 24 && hum < 60) return 'Cool & Dry';
    return 'Warm';
  }

  String _formatForecastFromCentroid(List<double> c) {
    final temp = c[0].toStringAsFixed(1);
    final hum = c[1].toStringAsFixed(0);
    final press = c[2].toStringAsFixed(0);
    final rain = c[3].toStringAsFixed(1);
    final now = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now());
    return 'Forecast @ $now — Temp: ${temp}°C, Humidity: ${hum}%, Pressure: ${press}hPa, Rain: ${rain}mm';
  }

  Future<void> manualRefresh() async {
    await _loadReadings();
    await runClusteringAndForecast();
  }

  void toggleTheme() => isDarkMode.value = !isDarkMode.value;
  void toggleAutoRefresh() => autoRefresh.value = !autoRefresh.value;
}
