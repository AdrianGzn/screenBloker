import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:device_preview/device_preview.dart';
import 'shared/theme/app_theme.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/infrastructure/datasources/local_auth_datasource.dart';
import 'features/auth/infrastructure/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/auth/presentation/login_viewmodel.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // ─── Manual DI wiring ───
    final datasource = LocalAuthDatasource();
    final repository = AuthRepositoryImpl(datasource);
    final loginUseCase = LoginUseCase(repository);
    final viewModel = LoginViewModel(loginUseCase);

    return MaterialApp(
      title: 'Practica App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      // DevicePreview integration (solo en nativo)
      locale: kIsWeb ? null : DevicePreview.locale(context),
      builder: kIsWeb ? null : DevicePreview.appBuilder,
      home: LoginPage(viewModel: viewModel),
    );
  }
}
