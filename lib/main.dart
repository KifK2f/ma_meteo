import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ma_meteo/views/home_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); //Etre sur que ceci est initialisé
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]); //Je veux que mon app sois tjrs en orientatin portrait
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.blue),
        textTheme: TextTheme(
          headlineLarge: TextStyle(fontSize: 75, fontWeight: FontWeight.bold, color: Colors.blue),
          headlineMedium: TextStyle(fontSize: 30, color: Theme.of(context).primaryColorDark),
          headlineSmall: const TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
        )
      ),
      home: HomeView(),
    );
  }
}