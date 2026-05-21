import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:device_preview/device_preview.dart';
import 'shared/theme/app_theme.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/infrastructure/datasources/local_auth_datasource.dart';
import 'features/auth/infrastructure/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/auth/presentation/login_viewmodel.dart';

import 'dart:async';
import 'package:detect_fake_location/detect_fake_location.dart';
import 'package:permission_handler/permission_handler.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  bool _isMockLocation = false;
  Timer? _timer;

  late final LocalAuthDatasource datasource;
  late final AuthRepositoryImpl repository;
  late final LoginUseCase loginUseCase;
  late final LoginViewModel viewModel;

  @override
  void initState() {
    super.initState();
    datasource = LocalAuthDatasource();
    repository = AuthRepositoryImpl(datasource);
    loginUseCase = LoginUseCase(repository);
    viewModel = LoginViewModel(loginUseCase);

    if (!kIsWeb) {
      _startMockLocationCheck();
    }
  }

  void _startMockLocationCheck() async {
    // Solicitar permiso de ubicación para poder detectar FakeGPS en Android 6+
    var status = await Permission.location.status;
    if (!status.isGranted) {
      await Permission.location.request();
    }

    _timer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      try {
        final isMock = await DetectFakeLocation().detectFakeLocation();
        if (mounted && _isMockLocation != isMock) {
          setState(() {
            _isMockLocation = isMock;
          });
        }
      } catch (_) {}
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Practica App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      // DevicePreview integration (solo en nativo)
      locale: kIsWeb ? null : DevicePreview.locale(context),
      builder: (context, child) {
        Widget app = kIsWeb ? (child ?? const SizedBox()) : DevicePreview.appBuilder(context, child);
        if (_isMockLocation) {
          return Directionality(
            textDirection: TextDirection.ltr,
            child: Scaffold(
              backgroundColor: Colors.red.shade900,
              body: const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.location_off, color: Colors.white, size: 80),
                      SizedBox(height: 24),
                      Text(
                        'Fake GPS Detectado',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Por razones de seguridad, debes desactivar las ubicaciones falsas para poder continuar usando la aplicación.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }
        return app;
      },
      home: LoginPage(viewModel: viewModel),
    );
  }
}
