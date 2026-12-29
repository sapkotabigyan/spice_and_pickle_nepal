import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/pages/login_page.dart';
import 'package:spice_and_pickle_nepal/widgets/onboarding_frame.dart';

class Onboarding3Page extends StatelessWidget {
  const Onboarding3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingFrame(
      step: 3,
      appBarTitle: 'Made to share',
      imageAsset: 'assets/images/pickelscontainerjar.png',
      eyebrow: 'Made with care',
      title: 'From our kitchen to yours.',
      description: 'Bring a little extra flavour to the table and make everyday meals worth sharing.',
      buttonLabel: 'Explore the shop',
      onNext: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      },
    );
  }
}
