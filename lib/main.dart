import 'package:flutter/material.dart';
import 'package:currency_exchange_project/screens/anytoanyscreen.dart';
import 'package:currency_exchange_project/screens/USdtoanyscreen.dart';
import 'package:currency_exchange_project/screens/homescreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Currency Converter App",
      routes: {
        "/": (context) => const HomeScreen(),
        "/usdtoany": (context) => const UsdToAnyScreen(),
        "/anytoany": (context) => const AnyToAnyScreen(),
      } ,
      initialRoute: "/",
      debugShowCheckedModeBanner: false,

    );
  }
}