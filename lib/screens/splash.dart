import 'dart:async';

import 'package:airly_app/services/app_state.dart';
import 'package:airly_app/services/location_service.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Try to read GPS immediately on start.
    // If permission is denied, the app continues normally (no UI changes).
    () async {
      final pos = await LocationService.tryGetCurrentPosition();
      if (pos != null) {
        AppState.instance.position.value = pos;
      }
    }();

    _timer = Timer(Duration(seconds: 3), () {
      Navigator.pushNamed(context, "/introduction");
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 249, 255),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo3.png"),
            Text("Airly", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
