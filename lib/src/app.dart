import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:product_id_app/src/pages/home_page.dart';
import 'package:product_id_app/src/pages/product_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Product App',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xffF6F5FA),
      ),
      home: HomePage(),
    );
  }
}
