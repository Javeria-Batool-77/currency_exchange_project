import 'package:flutter/material.dart';
import 'package:currency_exchange_project/screens/anytoanyscreen.dart';
import 'package:currency_exchange_project/screens/USdtoanyscreen.dart';
import 'package:currency_exchange_project/screens/homescreen.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.blueAccent,
      child: ListView(
        children: buildMenuItems(context),
      ),
    );
  }
  
  List<Widget> buildMenuItems(BuildContext context) {
    List<Widget> menuItems = [];
    menuItems.add(const DrawerHeader(
      child: Text("Converter Options",
        style: TextStyle(fontSize: 30),
      ),
    
    ));
    final Set<String> menutitles = {
      "Home",
      "USD to Any Converter",
      "Any to Any Converter"
    };
    menutitles.forEach((element) {
      menuItems.add(ListTile(
        title: Text(
          element,
          style: const TextStyle(fontSize: 20),
        ),
        onTap: () {
          Widget screen = Container();
          switch (element) {
            case "Home":
              screen = const HomeScreen();
              break;
            case "USD to Any Converter":
              screen = const UsdToAnyScreen();
              break;
            case "Any to Any Converter":
              screen = const AnyToAnyScreen();
              break;
            default:
          }

          Navigator.of(context).pop();
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => screen));
        },
      ));
    });
    return menuItems;
  }
}