import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/login_page.dart';

class Onboarding3Page extends StatelessWidget {
  const Onboarding3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Made to share')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('3 of 3', style: TextStyle(color: Color(0xFF64774B), fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(42),
                  topRight: Radius.circular(14),
                  bottomLeft: Radius.circular(14),
                  bottomRight: Radius.circular(42),
                ),
                child: Image.asset('assets/images/pickelscontainerjar.png', width: 270, height: 150, fit: BoxFit.cover),
              ),
              const SizedBox(height: 28),
              const Text('MADE TO SHARE', style: TextStyle(color: Color(0xFF64774B), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              const SizedBox(height: 8),
              const Text('From our kitchen to yours', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text('Bring a little extra flavour to meals with family and friends.', textAlign: TextAlign.center),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginPage()));
                },
                child: const Text('Continue to login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
