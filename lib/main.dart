import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

Future<void> main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();

  // Keep the native (white) splash on screen until we remove it ourselves.
  FlutterNativeSplash.preserve(widgetsBinding: binding);

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  // White screen stays for 1 second in total.
  await Future.delayed(const Duration(seconds: 1));
  FlutterNativeSplash.remove();

  runApp(const SafeRideApp());
}

class SafeRideApp extends StatelessWidget {
  const SafeRideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LaunchScreen(),
    );
  }
}

/// Smooth fade transition used between all screens.
Route<T> fadeRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 700),
    pageBuilder: (_, _, _) => page,
    transitionsBuilder: (_, animation, _, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
        child: child,
      );
    },
  );
}

// ---------------------------------------------------------------------------
// FIRST: LAUNCH SCREEN (SHIELD IMAGE)
// ---------------------------------------------------------------------------

class LaunchScreen extends StatefulWidget {
  const LaunchScreen({super.key});

  @override
  State<LaunchScreen> createState() => _LaunchScreenState();
}

class _LaunchScreenState extends State<LaunchScreen> {
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    // Load next screen's image in advance so there is no flicker.
    precacheImage(const AssetImage('assets/images/splash.png'), context);

    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.pushReplacement(context, fadeRoute(const SplashScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0E0FD),
      body: SizedBox.expand(
        // Image gently fades in and zooms slightly.
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.scale(
                scale: 1.12 + (0.06 * value),
                child: child,
              ),
            );
          },
          child: Image.asset(
            'assets/images/launch.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SECOND: SPLASH SCREEN (SAFERIDE IMAGE + PROGRESS BAR)
// ---------------------------------------------------------------------------

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    // Starts fast, slows down at the end: feels more natural than linear.
    _progress = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _controller.forward().whenComplete(() {
      if (!mounted) return;
      Navigator.pushReplacement(context, fadeRoute(const WelcomeScreen()));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFF0E0FD),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Image stays above the progress bar and is never cropped.
          Padding(
            padding: EdgeInsets.only(bottom: 110 + bottomPadding),
            child: Image.asset(
              'assets/images/splash.png',
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            bottom: 40 + bottomPadding,
            left: 40,
            right: 40,
            child: AnimatedBuilder(
              animation: _progress,
              builder: (context, child) {
                return FancyProgressBar(value: _progress.value);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// WELCOME SCREEN
// ---------------------------------------------------------------------------

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const _purple = Color(0xFF2E1065);
  static const _pink = Color(0xFFF2607F);

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFF0E0FD),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Illustration at the bottom
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 90 + bottomPadding),
              child: Image.asset(
                'assets/images/7.png',
                fit: BoxFit.fitWidth,
              ),
            ),
          ),

          // Title and tagline at the top
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 48),
              child: Column(
                children: const [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Safe',
                          style: TextStyle(color: _purple),
                        ),
                        TextSpan(
                          text: 'Ride',
                          style: TextStyle(color: _pink),
                        ),
                      ],
                    ),
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Move Freely. Travel Confidently.',
                    style: TextStyle(
                      color: _purple,
                      fontSize: 15,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Get Started button
          Positioned(
            left: 24,
            right: 24,
            bottom: 24 + bottomPadding,
            child: GestureDetector(
              onTap: () {
                // TODO: go to Login / Register screen
              },
              child: Container(
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C3CF0), Color(0xFF8E24AA)],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x556C3CF0),
                      blurRadius: 14,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: const Text(
                  'Get Started  →',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// FANCY PROGRESS BAR: gradient + moving stripes + percentage bubble
// ---------------------------------------------------------------------------

class FancyProgressBar extends StatelessWidget {
  const FancyProgressBar({
    super.key,
    required this.value, // 0.0 to 1.0
    this.height = 12,
    this.startColor = const Color(0xFF6C3CF0),
    this.endColor = const Color(0xFFFF8AD8),
  });

  final double value;
  final double height;
  final Color startColor;
  final Color endColor;

  static const double _bubble = 36;

  @override
  Widget build(BuildContext context) {
    final v = value.clamp(0.0, 1.0);
    final percent = (v * 100).round();

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final fillWidth = width * v;
        final bubbleLeft = (fillWidth - _bubble / 2).clamp(0.0, width - _bubble);

        return SizedBox(
          height: _bubble + 14 + height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Grey track
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: height,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: const Color(0xFFDADADA),
                    borderRadius: BorderRadius.circular(height),
                  ),
                ),
              ),

              // Gradient fill with moving stripes
              Positioned(
                left: 0,
                bottom: 0,
                height: height,
                width: fillWidth,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(height),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [startColor, endColor],
                          ),
                        ),
                      ),
                      CustomPaint(painter: _StripePainter(offset: v * 400)),
                    ],
                  ),
                ),
              ),

              // Percentage bubble with a small pointer
              Positioned(
                left: bubbleLeft,
                bottom: height + 2,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: _bubble,
                      height: _bubble,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: endColor,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x33000000),
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        '$percent%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    CustomPaint(
                      size: const Size(12, 7),
                      painter: _PointerPainter(color: endColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StripePainter extends CustomPainter {
  _StripePainter({required this.offset});

  final double offset;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.28);
    const stripe = 8.0;
    const gap = 16.0;

    for (double x = -size.height * 2 + (offset % gap);
        x < size.width + size.height;
        x += gap) {
      final path = Path()
        ..moveTo(x, size.height)
        ..lineTo(x + size.height, 0)
        ..lineTo(x + size.height + stripe, 0)
        ..lineTo(x + stripe, size.height)
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StripePainter old) => old.offset != offset;
}

class _PointerPainter extends CustomPainter {
  _PointerPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _PointerPainter old) => old.color != color;
}