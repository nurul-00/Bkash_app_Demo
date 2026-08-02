import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'constants/app_colors.dart';
import 'providers/user_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/menu_provider.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const BkashApp());
}

class BkashApp extends StatelessWidget {
  const BkashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => MenuProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'bKash',
            debugShowCheckedModeBanner: false,
            themeMode: themeProvider.themeMode,
            theme: ThemeData(
              useMaterial3: true,
              scaffoldBackgroundColor: AppColors.scaffoldBg,
              primaryColor: AppColors.primaryPink,
              colorScheme: ColorScheme.fromSeed(
                seedColor: AppColors.primaryPink,
                primary: AppColors.primaryPink,
                brightness: Brightness.light,
              ),
              fontFamily: 'Roboto',
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              primaryColor: AppColors.primaryPink,
              colorScheme: ColorScheme.fromSeed(
                seedColor: AppColors.primaryPink,
                primary: AppColors.primaryPink,
                brightness: Brightness.dark,
              ),
              fontFamily: 'Roboto',
            ),
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
