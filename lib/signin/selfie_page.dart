// ===========================================================================
// lib/selfie_page.dart   (STEP 4)
// ===========================================================================

import 'package:material_ui/material_ui.dart';

import 'signup_widgets.dart';

class SelfiePage extends StatelessWidget {
  const SelfiePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SignupScaffold(
      step: 4,
      stepName: 'Selfie',
      title: 'Blink once,\nnaturally',
      subtitle: const SubtitleText(
          'Keep your face inside the guide and look at the camera.'),
      buttonText: 'Verify selfie',
      onButton: () {
        // TODO: open front camera, run liveness check, then go to home screen
      },
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, c) {
              final w = (c.maxWidth * 0.72).clamp(180.0, 280.0);
              final h = w * 1.2;
              return Center(
                child: SizedBox(
                  width: w,
                  height: h + 22,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      SizedBox(
                        width: w,
                        height: h,
                        child: Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(7),
                              child: Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFFE4D0F9),
                                ),
                              ),
                            ),
                            Positioned.fill(
                              child: CustomPaint(painter: _DashedOvalPainter()),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: h - 22,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 11),
                          decoration: BoxDecoration(
                            color: AppColors.violet,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            'Ready to scan',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 26),
          const InfoCard(
            icon: Icons.lock_outline,
            title: 'A private identity check',
            text: 'Your selfie is only matched with your CNIC photo.',
          ),
        ],
      ),
    );
  }
}

class _DashedOvalPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.violet
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..addOval(Rect.fromLTWH(2, 2, size.width - 4, size.height - 4));

    for (final metric in path.computeMetrics()) {
      double d = 0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + 14), paint);
        d += 24;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}