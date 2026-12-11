import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/onboarding3_page.dart';

class Onboarding2Page extends StatelessWidget {
  const Onboarding2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Our ingredients')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('2 of 3', style: TextStyle(color: Color(0xFF64774B), fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(42),
                child: Image.asset('assets/images/ingredents.png', width: 250, height: 175, fit: BoxFit.cover),
              ),
              const SizedBox(height: 28),
              const Text('FRESH INGREDIENTS', style: TextStyle(color: Color(0xFF64774B), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              const SizedBox(height: 8),
              const Text('Simple, honest ingredients', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text('Fresh ingredients and aromatic spices come together in every pickle.', textAlign: TextAlign.center),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Onboarding3Page()));
                },
                child: const Text('Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
