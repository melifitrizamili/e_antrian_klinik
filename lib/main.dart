import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'providers/auth_provider.dart';
import 'providers/antrian_provider.dart';
import 'providers/poli_provider.dart';
import 'providers/settings_provider.dart'; // Import provider baru
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/user/user_main_screen.dart';
import 'screens/admin/admin_main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => AntrianProvider()),
        ChangeNotifierProvider(create: (_) => PoliProvider()),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(),
        ), // Ditambahkan
      ],
      // Menggunakan Consumer agar MaterialApp mendengarkan perubahan dari SettingsProvider
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return MaterialApp(
            title: 'E-Antrian Klinik',
            debugShowCheckedModeBanner: false,
            // Tema otomatis berubah berdasarkan isDarkMode
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF0D9AA5),
                brightness: settings.isDarkMode
                    ? Brightness.dark
                    : Brightness.light,
              ),
            ),
            initialRoute: '/login',
            routes: {
              '/login': (context) => const LoginScreen(),
              '/register': (context) => const RegisterScreen(),
              '/user': (context) => const UserMainScreen(),
              '/admin': (context) => const AdminMainScreen(),
            },
          );
        },
      ),
    );
  }
}
