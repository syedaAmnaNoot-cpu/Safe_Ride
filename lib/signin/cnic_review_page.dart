// ===========================================================================
// lib/cnic_review_page.dart   (STEP 3c)
// ===========================================================================

import 'package:material_ui/material_ui.dart';

import 'selfie_page.dart';
import 'signup_widgets.dart';

class CnicReviewPage extends StatelessWidget {
  const CnicReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SignupScaffold(
      step: 3,
      stepName: 'CNIC',
      title: 'Check both\nsides',
      subtitle: const SubtitleText(
          'Make sure text and photo are clear before continuing.'),
      buttonText: 'Use these photos',
      onButton: () => Navigator.push(context, appRoute(const SelfiePage())),
      child: const Column(
        children: [
          _ReviewCard(title: 'Front of CNIC', front: true),
          SizedBox(height: 16),
          _ReviewCard(title: 'Back of CNIC', front: false),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.title, required this.front});

  final String title;
  final bool front;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.dark,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Row(
                  children: [
                    Icon(Icons.check_circle,
                        color: AppColors.violet, size: 24),
                    SizedBox(width: 8),
                    Text(
                      'Captured',
                      style: TextStyle(
                        color: AppColors.violet,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF1E6FC),
              borderRadius: BorderRadius.circular(24),
            ),
            child: AspectRatio(
              aspectRatio: 1.85,
              child: CnicCardMock(front: front),
            ),
          ),
        ],
      ),
    );
  }
}