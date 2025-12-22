import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/screen/home_screen.dart';
import 'game_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => GameProvider(),
      child: MaterialApp(
        title: 'Memory Card Game',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.purple,
          fontFamily: 'Comic Sans MS',
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
