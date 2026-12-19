//phone_verification_page.dart step 2// ===========================================================================
// lib/phone_verification_page.dart   (STEP 2)
// ===========================================================================

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'cnic_front_page.dart';
import 'signup_widgets.dart';

class PhoneVerificationPage extends StatefulWidget {
  const PhoneVerificationPage({super.key, this.phone = '+92 300 1234567'});

  final String phone;

  @override
  State<PhoneVerificationPage> createState() => _PhoneVerificationPageState();
}

class _PhoneVerificationPageState extends State<PhoneVerificationPage> {
  final _code = TextEditingController();
  final _focus = FocusNode();
  Timer? _timer;
  int _seconds = 30;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = 30);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_seconds <= 1) {
        t.cancel();
      }
      if (mounted) setState(() => _seconds = _seconds > 0 ? _seconds - 1 : 0);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _confirm() {
    if (_code.text.length != 6) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
            const SnackBar(content: Text('Enter the 6-digit code.')));
      return;
    }
    // TODO: verify the code with your backend
    Navigator.push(context, appRoute(const CnicFrontPage()));
  }

  @override
  Widget build(BuildContext context) {
    final text = _code.text;
    final activeIndex = text.length > 5 ? 5 : text.length;
    final time = '00:${_seconds.toString().padLeft(2, '0')}';

    return SignupScaffold(
      step: 2,
      stepName: 'Phone',
      title: 'Check your\nmessages',
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SubtitleText('Enter the 6-digit code sent to'),
          Text(
            widget.phone,
            style: const TextStyle(
              color: AppColors.dark,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
      buttonText: 'Confirm code',
      onButton: _confirm,
      child: Column(
        children: [
          const SizedBox(height: 6),
          Stack(
            children: [
              Row(
                children: List.generate(6, (i) {
                  final filled = i < text.length;
                  final active = i == activeIndex && _focus.hasFocus;
                  return Expanded(
                    child: Container(
                      height: 66,
                      margin: EdgeInsets.only(right: i == 5 ? 0 : 8),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: active ? AppColors.violet : AppColors.border,
                          width: active ? 2 : 1.5,
                        ),
                      ),
                      child: Text(
                        filled ? text[i] : '',
                        style: const TextStyle(
                          color: AppColors.dark,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              // Invisible field that receives the typing
              Positioned.fill(
                child: Opacity(
                  opacity: 0,
                  child: TextField(
                    controller: _code,
                    focusNode: _focus,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(counterText: ''),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Center(
            child: _seconds > 0
                ? Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                            text: 'Resend code in ',
                            style: TextStyle(color: AppColors.grey)),
                        TextSpan(
                          text: time,
                          style: const TextStyle(
                              color: AppColors.dark,
                              fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                    style: const TextStyle(fontSize: 16),
                  )
                : GestureDetector(
                    onTap: () {
                      // TODO: request a new code
                      _startTimer();
                    },
                    child: const Text(
                      'Resend code',
                      style: TextStyle(
                        color: AppColors.violet,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 16),
          Center(
            child: GestureDetector(
              onTap: () => Navigator.maybePop(context),
              child: const Text(
                'Change mobile number',
                style: TextStyle(
                  color: AppColors.violet,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}