// ===========================================================================
// lib/signup_widgets.dart  (shared by all sign-up screens)
// ===========================================================================

import 'package:material_ui/material_ui.dart';

class AppColors {
  static const dark = Color(0xFF2E1065);
  static const violet = Color(0xFF6C3CF0);
  static const grey = Color(0xFF6B5B8A);
  static const bg = Color(0xFFF3E6FD);
  static const tint = Color(0xFFE4D0F9);
  static const border = Color(0xFFE3D3F8);
  static const label = Color(0xFF7C5CC4);
}

/// Fade route used for all sign-up screens.
Route<T> appRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 500),
    pageBuilder: (_, _, _) => page,
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

/// Common layout: back button, shield badge, 4-step progress, title,
/// scrollable content and a pinned bottom button. Never overflows.
class SignupScaffold extends StatelessWidget {
  const SignupScaffold({
    super.key,
    this.step,
    this.stepName,
    this.eyebrow,
    required this.title,
    this.subtitle,
    required this.child,
    required this.buttonText,
    required this.onButton,
    this.buttonIcon,
    this.footer,
  });

  final int? step; // 1..4, null = no progress bar (login)
  final String? stepName;
  final String? eyebrow;
  final String title;
  final Widget? subtitle;
  final Widget child;
  final String buttonText;
  final VoidCallback onButton;
  final IconData? buttonIcon;
  final Widget? footer;

  Widget _circle(double size) => Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0x80E4D0F9),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withClampedTextScaling(
      minScaleFactor: 0.85,
      maxScaleFactor: 1.1,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [
            Positioned(top: -120, right: -110, child: _circle(320)),
            Positioned(bottom: -150, left: -130, child: _circle(300)),
            SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.maybePop(context),
                          child: Container(
                            width: 46,
                            height: 46,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x226A3BF0),
                                  blurRadius: 12,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.arrow_back,
                                color: AppColors.dark, size: 22),
                          ),
                        ),
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x226A3BF0),
                                blurRadius: 12,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.verified_user,
                              color: AppColors.violet, size: 24),
                        ),
                      ],
                    ),
                  ),

                  // Progress
                  if (step != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: Row(
                        children: List.generate(4, (i) {
                          return Expanded(
                            child: Container(
                              height: 6,
                              margin: EdgeInsets.only(right: i == 3 ? 0 : 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: i < step!
                                    ? AppColors.violet
                                    : const Color(0xFFD5C0F2),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),

                  // Scrollable body
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                      physics: const ClampingScrollPhysics(),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            step != null
                                ? 'Step $step of 4 · $stepName'
                                : (eyebrow ?? ''),
                            style: TextStyle(
                              color: step != null
                                  ? AppColors.grey
                                  : AppColors.violet,
                              fontSize: step != null ? 14 : 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: step != null ? 0 : 1.6,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            title,
                            style: const TextStyle(
                              color: AppColors.dark,
                              fontSize: 32,
                              height: 1.2,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (subtitle != null) ...[
                            const SizedBox(height: 10),
                            subtitle!,
                          ],
                          const SizedBox(height: 22),
                          child,
                        ],
                      ),
                    ),
                  ),

                  // Bottom button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                    child: Column(
                      children: [
                        PrimaryButton(
                          text: buttonText,
                          icon: buttonIcon,
                          onTap: onButton,
                        ),
                        if (footer != null) ...[
                          const SizedBox(height: 12),
                          footer!,
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SubtitleText extends StatelessWidget {
  const SubtitleText(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(
            color: AppColors.grey, fontSize: 15.5, height: 1.4),
      );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    required this.onTap,
    this.icon,
  });

  final String text;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 58,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.violet,
          borderRadius: BorderRadius.circular(29),
          boxShadow: const [
            BoxShadow(
              color: Color(0x556A3BF0),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, color: Colors.white, size: 24),
                const SizedBox(width: 12),
              ],
              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// White rounded input with a small label on top.
class AppField extends StatefulWidget {
  const AppField({
    super.key,
    required this.label,
    this.controller,
    this.keyboardType,
    this.obscure = false,
    this.readOnly = false,
    this.hint,
    this.suffix,
    this.onChanged,
  });

  final String label;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscure;
  final bool readOnly;
  final String? hint;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;

  @override
  State<AppField> createState() => _AppFieldState();
}

class _AppFieldState extends State<AppField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final focused = _focus.hasFocus;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.fromLTRB(22, 10, 16, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: focused ? AppColors.violet : AppColors.border,
          width: focused ? 1.8 : 1.5,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.label,
                  style: const TextStyle(
                    color: AppColors.label,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextField(
                  controller: widget.controller,
                  focusNode: _focus,
                  keyboardType: widget.keyboardType,
                  obscureText: widget.obscure,
                  readOnly: widget.readOnly,
                  onChanged: widget.onChanged,
                  cursorColor: AppColors.violet,
                  style: const TextStyle(
                    color: AppColors.dark,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.only(top: 4),
                    hintText: widget.hint,
                    hintStyle: const TextStyle(
                      color: Color(0xFFB9A6D8),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (widget.suffix != null) widget.suffix!,
        ],
      ),
    );
  }
}

/// White info card with icon, title and text.
class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFEFE4FC),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppColors.violet, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.dark,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  text,
                  style: const TextStyle(
                    color: AppColors.grey,
                    fontSize: 14,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// CNIC mock card + camera frame (used by front / back / review screens)
// ---------------------------------------------------------------------------

class CnicCardMock extends StatelessWidget {
  const CnicCardMock({super.key, required this.front});
  final bool front;

  Widget _line(double factor) => FractionallySizedBox(
        widthFactor: factor,
        alignment: Alignment.centerLeft,
        child: Container(
          height: 7,
          decoration: BoxDecoration(
            color: const Color(0xFFE2D2F7),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A6A3BF0),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'PAKISTAN · IDENTITY CARD',
              style: TextStyle(
                color: AppColors.grey,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: front
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.tint,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        flex: 5,
                        child: Column(
                          children: [
                            _line(0.95),
                            const SizedBox(height: 8),
                            _line(0.65),
                            const SizedBox(height: 8),
                            _line(0.85),
                          ],
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _line(0.7),
                      const SizedBox(height: 8),
                      _line(0.4),
                      const Spacer(),
                      SizedBox(
                        height: 34,
                        width: 150,
                        child: CustomPaint(painter: _BarcodePainter()),
                      ),
                    ],
                  ),
          ),
          if (front) ...[
            const SizedBox(height: 8),
            _line(0.5),
          ],
        ],
      ),
    );
  }
}

class _BarcodePainter extends CustomPainter {
  static const _pattern = [
    3, 1, 2, 1, 4, 1, 1, 2, 3, 1, 2, 2, 1, 3, 1, 2, 4, 1, 2, 1, 3, 2, 1, 1,
    3, 1, 2, 3, 1, 2, 1, 4, 1, 2, 2, 1, 3, 1, 2, 1,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.dark;
    final total = _pattern.fold<int>(0, (a, b) => a + b) * 2;
    final unit = size.width / total;
    double x = 0;
    for (final w in _pattern) {
      canvas.drawRect(Rect.fromLTWH(x, 0, w * unit, size.height), paint);
      x += w * unit * 2;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _BracketsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = AppColors.violet
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    const l = 36.0;
    const r = 16.0;
    final w = size.width;
    final h = size.height;

    canvas.drawPath(
        Path()
          ..moveTo(0, l)
          ..lineTo(0, r)
          ..quadraticBezierTo(0, 0, r, 0)
          ..lineTo(l, 0),
        p);
    canvas.drawPath(
        Path()
          ..moveTo(w - l, 0)
          ..lineTo(w - r, 0)
          ..quadraticBezierTo(w, 0, w, r)
          ..lineTo(w, l),
        p);
    canvas.drawPath(
        Path()
          ..moveTo(0, h - l)
          ..lineTo(0, h - r)
          ..quadraticBezierTo(0, h, r, h)
          ..lineTo(l, h),
        p);
    canvas.drawPath(
        Path()
          ..moveTo(w - l, h)
          ..lineTo(w - r, h)
          ..quadraticBezierTo(w, h, w, h - r)
          ..lineTo(w, h - l),
        p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Camera-style frame with corner brackets and a pill on top.
class CnicFrame extends StatelessWidget {
  const CnicFrame({super.key, required this.front, required this.pill});
  final bool front;
  final String pill;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          AspectRatio(
            aspectRatio: 1.5,
            child: Container(
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                color: AppColors.tint,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: _BracketsPainter()),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 20),
                    child: CnicCardMock(front: front),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: -20,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 22, vertical: 11),
              decoration: BoxDecoration(
                color: AppColors.violet,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                pill,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}