import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/onboarding3_page.dart';
import 'package:spice_and_pickle_nepal/widgets/onboarding_frame.dart';

class Onboarding2Page extends StatelessWidget {
  const Onboarding2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingFrame(
      step: 2,
      appBarTitle: 'From the earth',
      imageAsset: 'assets/images/ingredents.png',
      eyebrow: 'Fresh ingredients',
      title: 'Simple ingredients. Big flavour.',
      description: 'Carefully chosen produce and aromatic spices come together in every small-batch pickle.',
      buttonLabel: 'Continue',
      onNext: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const Onboarding3Page()),
        );
      },
    );
  }
}
