import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/onboardig1_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.png', width: 260, height: 180, fit: BoxFit.contain),
              const SizedBox(height: 18),
              const Text('A taste of home in every jar', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Onboarding1Page()));
                },
                child: const Text('Get started'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
