import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:weather_app/app/data/weather_data.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'absu_weather.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, v) async {
        await db.execute('''
          CREATE TABLE weather(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            timestamp TEXT,
            temperature REAL,
            humidity REAL,
            pressure REAL,
            rainfall REAL
          );
        ''');
      },
    );
  }

  Future<int> insertWeather(WeatherModel w) async {
    final database = await db;
    return await database.insert('weather', w.toMap());
  }

  Future<List<WeatherModel>> getAllWeather() async {
    final database = await db;
    final res = await database.query('weather', orderBy: 'timestamp DESC');
    return res.map((m) => WeatherModel.fromMap(m)).toList();
  }

  Future<List<WeatherModel>> getLastN(int n) async {
    final database = await db;
    final res = await database.query('weather', orderBy: 'timestamp DESC', limit: n);
    return res.map((m) => WeatherModel.fromMap(m)).toList();
  }

  Future<void> clearAll() async {
    final database = await db;
    await database.delete('weather');
  }
}
