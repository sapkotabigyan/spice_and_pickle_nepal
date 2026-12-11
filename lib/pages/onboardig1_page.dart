import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/onbarding2_page.dart';

class Onboarding1Page extends StatelessWidget {
  const Onboarding1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('1 of 3', style: TextStyle(color: Color(0xFF64774B), fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset('assets/images/pickelsjar.png', width: 260, height: 150, fit: BoxFit.cover),
              ),
              const SizedBox(height: 28),
              const Text('DISCOVER NEPAL', style: TextStyle(color: Color(0xFF64774B), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              const SizedBox(height: 8),
              const Text('A taste of Nepal', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text('Explore the traditional flavours and spices of Nepal.', textAlign: TextAlign.center),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Onboarding2Page()));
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
