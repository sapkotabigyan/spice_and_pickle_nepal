import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/splash_pages.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spices Pickle Nepal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF64774B)),
        scaffoldBackgroundColor: const Color(0xFFFFF8EF),
      ),
      home: const SplashPage(),
    );
  }
}
