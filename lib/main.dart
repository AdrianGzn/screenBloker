import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:device_preview/device_preview.dart';
import 'package:flutter_windowmanager/flutter_windowmanager.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ─── Bloquear capturas de pantalla en Android (FLAG_SECURE) ───
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  runApp(
    DevicePreview(
      enabled: !kIsWeb,
      builder: (_) => const App(),
    ),
  );
}
