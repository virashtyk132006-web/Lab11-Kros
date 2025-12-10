import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/corner_provider.dart';
import 'widgets/blue_box.dart';
import 'widgets/sliders_section.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CornerProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Flutter Demo Home Page"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: const [
          SizedBox(height: 30),

          /// 🔵 синій контейнер
          BlueBox(),

          SizedBox(height: 40),

          /// 🎚 кастомна секція зі слайдерами
          SlidersSection(),
        ],
      ),
    );
  }
}

