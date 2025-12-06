import 'package:flutter/material.dart';
import 'package:tianguis_de_autos/screens/screen1.dart';
import 'package:tianguis_de_autos/screens/screen2.dart';
import 'package:tianguis_de_autos/screens/screen3.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Tianguis de Autos',
        theme: ThemeData(
          primarySwatch: Colors.red,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: '/', // Starting page
        routes: <String, WidgetBuilder>{

          '/': (context) => ProductPage(),
          '/detail': (context) => Screen2(),
          '/screen3': (context) => Screen3(),
        }
    );
  }
}


