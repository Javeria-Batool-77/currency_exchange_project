import 'package:currency_exchange_project/common/drawer.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Currency Converter"),
        backgroundColor: Colors.blueGrey,
      ),
      drawer: const MyDrawer(),
      body: Container(
        padding: const EdgeInsets.all(5),
        decoration: const BoxDecoration(
          image: DecorationImage(image: AssetImage(""), fit: BoxFit.fill)
        ),
        child: Center(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(5)),
                color: Colors.blueAccent,
              ),
              child: const Text("Welcome to Currency Converter",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),)
            ),
        ),
      ),
    );
  }
}
