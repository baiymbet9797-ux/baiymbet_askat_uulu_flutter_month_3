import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/material.dart'; 
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/home/home_cubit.dart';
import 'package:todo_list/home/home_page.dart';
import 'package:todo_list/onboarding/onboarding_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('todosBox');

  final prefs = await SharedPreferences.getInstance();
  final bool isOnboardingViewed = prefs.getBool('isOnboardingViewed') ?? false;

  runApp(MyApp(isOnboardingViewed: isOnboardingViewed));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.isOnboardingViewed});
  final bool isOnboardingViewed;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Мои задачи',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: isOnboardingViewed
            ? MyHomePage(title: 'Мои задачи')
            : OnboardingPage(),
      ),
    );
  }
}
