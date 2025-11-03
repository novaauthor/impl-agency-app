import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_theme.dart';
import 'core/routing/app_router.dart';
import 'features/login/controller.dart';
import 'config/app_config.dart';

void main() {
  runApp(const SGApp());
}

class SGApp extends StatelessWidget {
  const SGApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => LoginController())],
      child: MaterialApp.router(
        title: AppConfig.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router, // 👈 GoRouter used here
      ),
    );
  }
}
