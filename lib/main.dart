import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'join_page.dart';

Future<void> main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(widgetsBinding: binding);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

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
// FIRST: LAUNCH SCREEN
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
// SECOND: LOADING SCREEN
// ---------------------------------------------------------------------------

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const _purple = Color(0xFF2E1065);
  static const _pink = Color(0xFFE879C6);

  late final AnimationController _controller;
  late final Animation<double> _progress;
  late final Animation<double> _textFade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _progress = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _textFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
    );

    _controller.forward().whenComplete(() {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        fadeRoute(const OnboardingScreen1()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF0E0FD);

    return Scaffold(
      backgroundColor: bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;

          final imgH = w * 2576 / 1450;
          final imgTop = -imgH * 0.08;
          final imgBottom = imgTop + imgH;
          final shieldBottom = imgTop + imgH * 0.646;

          return Stack(
            children: [
              if (imgBottom < h)
                Positioned(
                  top: imgBottom - 1,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: const ColoredBox(color: bg),
                ),
              Positioned(
                top: imgTop,
                left: 0,
                right: 0,
                height: imgH,
                child: Image.asset(
                  'assets/images/launch.png',
                  fit: BoxFit.fitWidth,
                ),
              ),
              if (imgBottom < h)
                Positioned(
                  top: imgBottom - 140,
                  left: 0,
                  right: 0,
                  height: 140,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0x00F0E0FD), bg],
                      ),
                    ),
                  ),
                ),
              Positioned(
                top: shieldBottom + 20,
                left: 0,
                right: 0,
                child: FadeTransition(
                  opacity: _textFade,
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
                          fontSize: 38,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Move Freely. Travel Confidently.',
                        style: TextStyle(
                          color: _purple,
                          fontSize: 13,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: h * 0.17,
                left: 0,
                right: 0,
                child: FadeTransition(
                  opacity: _textFade,
                  child: Center(
                    child: AnimatedBuilder(
                      animation: _progress,
                      builder: (context, child) {
                        return SoftProgressBar(
                          value: _progress.value,
                          width: 130,
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class SoftProgressBar extends StatelessWidget {
  const SoftProgressBar({
    super.key,
    required this.value,
    this.width = 180,
    this.height = 6,
  });

  final double value;
  final double width;
  final double height;

 
 

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFD9C4F5),
        borderRadius: BorderRadius.circular(height),
      ),
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: value.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(height),
            color: const Color(0xFF6C3CF0),
          ),
        ),
      ),
    );
  }
}

    

// ---------------------------------------------------------------------------
// ONBOARDING 1
// ---------------------------------------------------------------------------

class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return _OnboardingTemplate(
      image: 'assets/images/onboarding1.png',
      pageIndex: 0,
      title: 'Your Safety,\nOur Priority',
      description: 'Plan a ride and keep yourself safe\nwith trusted features.',
      buttonText: 'Next  →',
      onSkip: () =>
          Navigator.pushReplacement(context, fadeRoute(const JoinPage())),
      onNext: () =>
          Navigator.push(context, fadeRoute(const OnboardingScreen2())),
    );
  }
}

// ---------------------------------------------------------------------------
// ONBOARDING 2
// ---------------------------------------------------------------------------

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return _OnboardingTemplate(
      image: 'assets/images/onboarding2.png',
      pageIndex: 1,
      title: 'Three Routes,\nYou Choose',
      description: 'Compare routes, check safety, and\npick the safest one.',
      buttonText: 'Next  →',
      onSkip: () =>
          Navigator.pushReplacement(context, fadeRoute(const JoinPage())),
      onNext: () =>
          Navigator.push(context, fadeRoute(const OnboardingScreen3())),
    );
  }
}

// ---------------------------------------------------------------------------
// ONBOARDING 3
// ---------------------------------------------------------------------------

class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return _OnboardingTemplate(
      image: 'assets/images/onboarding3.png',
      pageIndex: 2,
      title: 'Help When\nYou Need It',
      description: 'Get instant support in emergencies\nand stay connected.',
      buttonText: 'Get Started',
      onSkip: () =>
          Navigator.pushReplacement(context, fadeRoute(const JoinPage())),
      onNext: () =>
          Navigator.pushReplacement(context, fadeRoute(const JoinPage())),
    );
  }
}

// ---------------------------------------------------------------------------
// FINAL SCREEN
// ---------------------------------------------------------------------------

class FinalScreen extends StatelessWidget {
  const FinalScreen({super.key});

  static const _purple = Color(0xFF2E1065);
  static const _pink = Color(0xFFE879C6);

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF7EEFF), Color(0xFFF0E0FD), Color(0xFFE6D2FB)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),
              const Icon(Icons.favorite_border,
                  size: 56, color: Color(0xFF6C3CF0)),
              const SizedBox(height: 18),
              const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'Safe', style: TextStyle(color: _purple)),
                    TextSpan(text: 'Ride', style: TextStyle(color: _pink)),
                  ],
                ),
                style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              const Text(
                'A Safer Journey Together',
                style: TextStyle(
                  color: _purple,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              CustomPaint(
                size: const Size(110, 14),
                painter: _SquigglePainter(),
              ),
              const Spacer(flex: 4),
              Padding(
                padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + bottomPadding),
                child: _GradientButton(
                  text: 'Get Started',
                  onTap: () => Navigator.pushReplacement(
                    context,
                    fadeRoute(const JoinPage()),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SHARED WIDGETS
// ---------------------------------------------------------------------------

class _OnboardingTemplate extends StatelessWidget {
  const _OnboardingTemplate({
    required this.image,
    required this.pageIndex,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.onSkip,
    required this.onNext,
  });

  final String image;
  final int pageIndex;
  final String title;
  final String description;
  final String buttonText;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  static const _purple = Color(0xFF2E1065);
  static const _grey = Color(0xFF6B5B8A);

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF7EEFF), Color(0xFFF0E0FD), Color(0xFFE6D2FB)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8, right: 12),
                  child: TextButton(
                    onPressed: onSkip,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Color(0xFF6C3CF0),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Image.asset(
                    image,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Center(
                      child: Icon(Icons.image_outlined,
                          size: 80, color: Color(0xFFCDB6F2)),
                    ),
                  ),
                ),
              ),
              _PageDots(index: pageIndex, count: 3),
              const SizedBox(height: 28),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: _purple,
                        fontSize: 30,
                        height: 1.2,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: _grey,
                        fontSize: 15,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 1),
              Padding(
                padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + bottomPadding),
                child: _GradientButton(text: buttonText, onTap: onNext),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.index, required this.count});

  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 22 : 8,
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: active ? const Color(0xFF6C3CF0) : const Color(0xFFCDB6F2),
          ),
        );
      }),
    );
  }
}

class _GradientButton extends StatelessWidget {
  const _GradientButton({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
         color: const Color(0xFF6C3CF0),
          boxShadow: const [
            BoxShadow(
              color: Color(0x556C3CF0),
              blurRadius: 14,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _SquigglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF6C3CF0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final path = Path()..moveTo(0, size.height / 2);
    path.cubicTo(size.width * 0.15, 0, size.width * 0.3, size.height,
        size.width * 0.5, size.height / 2);
    path.cubicTo(size.width * 0.7, 0, size.width * 0.85, size.height,
        size.width, size.height / 2);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}