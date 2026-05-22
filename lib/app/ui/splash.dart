import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () => Get.offAllNamed('/home'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.cloud, size: 88, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            Text('iWeather App', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text('Local forecasts • Clustering • Live ingestion', style: Theme.of(context).textTheme.bodySmall),
          ]),
        ),
      ),
    );
  }
}
