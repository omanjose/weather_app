import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/controllers/weather_controller.dart';
import 'app/ui/history.dart';
import 'app/ui/home.dart';
import 'app/ui/settings.dart';
import 'app/ui/splash.dart';
import 'app/ui/yearly.dart';
import 'app/utils/theme.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize controller early (it will init DB and sensor stream)
  Get.put(WeatherController(), permanent: true);
  runApp(const AbsWeatherApp());
}

class AbsWeatherApp extends StatelessWidget {
  const AbsWeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final controller = Get.put(WeatherController());
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: controller.isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
        initialRoute: '/splash',
        getPages: [
          GetPage(name: '/splash', page: () => const SplashScreen()),
          GetPage(name: '/home', page: () => const HomeScreen()),
          GetPage(name: '/history', page: () => const HistoryScreen()),
          GetPage(name: '/yearly', page: () => const YearlyScreen()),
          GetPage(name: '/settings', page: () => const SettingsScreen()),
        ],
      );
    });
  }
}
