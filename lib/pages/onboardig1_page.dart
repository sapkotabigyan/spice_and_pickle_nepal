import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/onbarding2_page.dart';
import 'package:spice_and_pickle_nepal/widgets/onboarding_frame.dart';

class Onboarding1Page extends StatelessWidget {
  const Onboarding1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingFrame(
      step: 1,
      appBarTitle: 'A little introduction',
      imageAsset: 'assets/images/pickelsjar.png',
      eyebrow: 'Discover Nepal',
      title: 'A taste of home in every jar.',
      description: 'Explore the bold, traditional flavours and spices that make every Nepali meal memorable.',
      buttonLabel: 'Continue',
      onNext: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const Onboarding2Page()),
        );
      },
    );
  }
}
