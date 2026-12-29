import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/splash_pages.dart';
import 'package:spice_and_pickle_nepal/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spice & Pickle Nepal',
      theme: buildAppTheme(),
      home: const SplashPage(),
    );
  }
}
