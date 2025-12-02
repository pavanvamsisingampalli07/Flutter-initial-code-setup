import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/routes.dart';

class Homescreen extends StatefulWidget {
  static const routeName = FlutterInitialSetupRoutes.HomeScreen;
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text("Home"),
      ),
    );
  }
}
