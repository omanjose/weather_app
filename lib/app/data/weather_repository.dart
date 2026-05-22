import 'package:weather_app/app/data/weather_data.dart';

import 'db_helper.dart';

class WeatherRepository {
  final DBHelper _db = DBHelper();

  Future<List<WeatherModel>> fetchAll() => _db.getAllWeather();
  Future<List<WeatherModel>> fetchLastN(int n) => _db.getLastN(n);
  Future<int> add(WeatherModel w) => _db.insertWeather(w);
  Future<void> clear() => _db.clearAll();
}
