import 'package:material_ui/material_ui.dart';
import 'package:spice_and_pickle_nepal/theme/app_theme.dart';

class OnboardingFrame extends StatelessWidget {
  const OnboardingFrame({
    required this.step,
    required this.appBarTitle,
    required this.imageAsset,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onNext,
    super.key,
  });

  final int step;
  final String appBarTitle;
  final String imageAsset;
  final String eyebrow;
  final String title;
  final String description;
  final String buttonLabel;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(appBarTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    '0$step',
                    style: const TextStyle(
                      color: AppColors.chili,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '03',
                    style: TextStyle(
                      color: AppColors.muted.withValues(alpha: .7),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: step / 3,
                  minHeight: 5,
                  backgroundColor: AppColors.oliveLight,
                  color: AppColors.olive,
                ),
              ),
              const SizedBox(height: 26),
              ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Image.asset(
                  imageAsset,
                  height: 250,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
              const SizedBox(height: 30),
              Text(
                eyebrow.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.chili,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.ink,
                  fontSize: 30,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 28),
              ElevatedButton(onPressed: onNext, child: Text(buttonLabel)),
            ],
          ),
        ),
      ),
    );
  }
}
