import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'providers/lost_item_provider.dart';
import 'l10n/app_localization.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_report_screen.dart';
import 'screens/detail_summary_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LostItemProvider(),
      child: Consumer<LostItemProvider>(
        builder: (context, provider, child) {
          return MaterialApp(
            title: '#085 | Campus Lost & Found',
            debugShowCheckedModeBanner: false,
            // WAJIB NIM GANJIL: Tema Oranye / Amber
            themeMode: provider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.deepOrange,
                brightness: Brightness.light,
              ),
              appBarTheme: const AppBarTheme(
                centerTitle: false,
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                elevation: 2,
              ),
              floatingActionButtonTheme: const FloatingActionButtonThemeData(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
              ),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.deepOrange,
                brightness: Brightness.dark,
              ),
              appBarTheme: const AppBarTheme(
                centerTitle: false,
                elevation: 2,
              ),
            ),
            // WAJIB NIM GANJIL: Bahasa Default Indonesia ('id')
            locale: provider.currentLocale,
            localizationsDelegates: const [
              AppLocalizationsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('id'),
              Locale('en'),
            ],
            initialRoute: '/',
            routes: {
              '/': (context) => const SplashScreen(),
              '/home': (context) => const HomeScreen(),
              '/add_report': (context) => const AddReportScreen(),
              '/detail_summary': (context) => const DetailSummaryScreen(),
              '/summary': (context) => const DetailSummaryScreen(),
            },
          );
        },
      ),
    );
  }
}
