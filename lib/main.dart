import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'utils/app_colors.dart';
import 'services/video_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => VideoService()),
      ],
      child: MaterialApp(
        title: 'BabyBillion Kids',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: MaterialColor(
            0xFFFFDB10,
            const <int, Color>{
              50: Color(0xFFFFF9C4),
              100: Color(0xFFFFF59D),
              200: Color(0xFFFFF176),
              300: Color(0xFFFFEE58),
              400: Color(0xFFFFEB3B),
              500: Color(0xFFFFDB10),
              600: Color(0xFFFDD835),
              700: Color(0xFFFBC02D),
              800: Color(0xFFF9A825),
              900: Color(0xFFF57F17),
            },
          ),
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primaryColor,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: const SplashScreen(),
      ),
    );
  }
}