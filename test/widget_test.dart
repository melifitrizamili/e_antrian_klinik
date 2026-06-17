import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:e_antrian_klinik/main.dart';
import 'package:e_antrian_klinik/providers/auth_provider.dart';
import 'package:e_antrian_klinik/providers/antrian_provider.dart';

void main() {
  testWidgets('App should load login screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => AntrianProvider()),
        ],
        child: MyApp(),
      ),
    );

    await tester.pumpAndSettle();

    // Cek apakah login screen muncul
    expect(find.text('Login'), findsOneWidget);
  });
}
