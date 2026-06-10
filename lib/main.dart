import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'providers/recipe_provider.dart';
import 'providers/meal_plan_provider.dart';
import 'providers/shopping_provider.dart';

import 'screens/splash_screen.dart';
import 'services/notification_service.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  await NotificationService.init();

  runApp(
    const MyAppProvider(),
  );
}

class MyAppProvider extends StatelessWidget {
  const MyAppProvider({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(
      providers: [

        ChangeNotifierProvider(
          create: (_) => RecipeProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => MealPlanProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => ShoppingProvider(),
        ),

      ],
      child: const MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "ResepKos",

      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),

      home: const SplashScreen(),
    );
  }
}