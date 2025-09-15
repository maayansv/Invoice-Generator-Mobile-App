import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:gsheet/providers/invoice_provider.dart';
import 'package:gsheet/screens/home/home_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    ChangeNotifierProvider(
      create: (context) => InvoiceProvider(),
      child: MaterialApp(
        title: 'Invoice Generator',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        home: HomeScreen(
          signURL: '',
        ),
      ),
    ),
  );
}
