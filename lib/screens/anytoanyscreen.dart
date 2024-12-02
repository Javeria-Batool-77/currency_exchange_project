import 'package:currency_exchange_project/common/drawer.dart';
import 'package:currency_exchange_project/components/anytoany.dart';
import 'package:currency_exchange_project/functions/fetchrates.dart';
import 'package:currency_exchange_project/models/ratesModel.dart';
import 'package:flutter/material.dart';

class AnyToAnyScreen extends StatefulWidget {
  const AnyToAnyScreen({super.key});

  @override
  State<AnyToAnyScreen> createState() => _AnyToAnyScreenState();
}

class _AnyToAnyScreenState extends State<AnyToAnyScreen> {
  //Initial Variables
  late Future<RatesModel> result;
  late Future<Map> allcurrencies;
  final formkey = GlobalKey<FormState>();

  //Getting RatesModel and All Currencies
  @override
  void initState() {
    super.initState();
    setState(() {
      result = fetchrates();
      allcurrencies = fetchcurrencies();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Any to Any'),
        backgroundColor: Colors.purpleAccent,
      ),
      drawer: const MyDrawer(),
      //Future Builder for Getting Exchange Rates
      body: Container(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: FutureBuilder<RatesModel>(
              future: result,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                return FutureBuilder<Map>(
                  future: allcurrencies,
                  builder: (context, currSnapshot) {
                    if (currSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return AnyToAny(
                      currencies: currSnapshot.data!,
                      rates: snapshot.data!.rates,
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
