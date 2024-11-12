import 'package:currency_exchange_project/components/usdtoany.dart';
import 'package:currency_exchange_project/functions/fetchrates.dart';
import 'package:currency_exchange_project/models/ratesModel.dart';
import 'package:currency_exchange_project/common/drawer.dart';
import 'package:flutter/material.dart';

class UsdToAnyScreen extends StatefulWidget {
  const UsdToAnyScreen({super.key});

  @override
  State<UsdToAnyScreen> createState() => _UsdToAnyScreenState();
}

class _UsdToAnyScreenState extends State<UsdToAnyScreen> {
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
        title: const Text('USD to Any'),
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
                    return UsdToAny(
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
