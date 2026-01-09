import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp( // #1 Main/root widget ng app: dito nagsisimula ang Flutter app at dito rin naka-set ang theme at home screen
    title: 'Week 1 - All 8 Widgets',
    theme: ThemeData(primarySwatch: Colors.teal),
    home: const HomeScreen(),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold( // #2 Main layout ng screen: may app bar at body para maayos ang structure ng UI
    appBar: AppBar( // #3 Top bar ng app: dito nilalagay ang title ng application
      title: const Text('All Widgets'),
    ),
    body: Center( // #7 Pinapagitna ang laman ng screen (horizontal at vertical)
      child: Container( // #8 Parang box: ginagamit para sa padding, spacing, at layout control
        padding: const EdgeInsets.all(20),
        child: Column( // #6 Ina-arrange ang widgets pababa (vertical layout)
          children: [
            Row( // #5 Ina-arrange ang widgets pakaliwa papuntang kanan (horizontal layout)
              children: [
                const Icon(Icons.star),
                const Text('Flutter'), // #4 Text widget: nagpapakita ng salitang "Flutter" sa screen
              ],
            ),
          ],
        ),
      ),
    ),
  );
}