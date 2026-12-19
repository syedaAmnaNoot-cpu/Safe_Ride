//create_account_page.dart step 1
// ===========================================================================
// lib/create_account_page.dart   (STEP 1)
// ===========================================================================

import 'package:material_ui/material_ui.dart';

import 'login_page.dart';
import 'phone_verification_page.dart';
import 'signup_widgets.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _hide = true;
  bool _agree = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  int get _strength {
    final p = _password.text;
    int s = 0;
    if (p.length >= 8) s++;
    if (RegExp(r'[a-z]').hasMatch(p) && RegExp(r'[A-Z]').hasMatch(p)) s++;
    if (RegExp(r'\d').hasMatch(p)) s++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) s++;
    return s;
  }

  String get _strengthLabel =>
      const ['Too short', 'Weak', 'Fair', 'Good', 'Strong'][_strength];

  void _submit() {
    String? error;
    if (_name.text.trim().isEmpty) {
      error = 'Please enter your full name.';
    } else if (_phone.text.replaceAll(' ', '').length != 10) {
      error = 'Enter a valid 10-digit mobile number.';
    } else if (!_email.text.contains('@') || !_email.text.contains('.')) {
      error = 'Enter a valid email address.';
    } else if (_password.text.length < 8) {
      error = 'Password must be at least 8 characters.';
    } else if (!_agree) {
      error = 'Please accept the Terms of Service and Privacy Policy.';
    }

    if (error != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => PhoneVerificationPage(
      phone: '+92 ${_phone.text.trim()}',
    ),
  ),
);
  }

  @override
  Widget build(BuildContext context) {
    return SignupScaffold(
      step: 1,
      stepName: 'Account',
      title: 'Create your\naccount',
      subtitle: const SubtitleText('Verified women only. Your details stay private.'),
      buttonText: 'Continue to phone verification',
      onButton: _submit,
      footer: GestureDetector(
        onTap: () =>
Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (context) => const LoginPage(),
  ),
),        child: const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                  text: 'Already have an account? ',
                  style: TextStyle(color: AppColors.grey)),
              TextSpan(
                text: 'Log in',
                style: TextStyle(
                    color: AppColors.violet, fontWeight: FontWeight.w800),
              ),
            ],
          ),
          style: TextStyle(fontSize: 15),
        ),
      ),
      child: Column(
        children: [
          AppField(
            label: 'Full name',
            controller: _name,
            hint: 'Ayesha Khan',
            keyboardType: TextInputType.name,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const SizedBox(
                width: 96,
                child: AppField(
                  label: 'Code',
                  readOnly: true,
                  hint: '+92',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppField(
                  label: 'Mobile number',
                  controller: _phone,
                  hint: '300 1234567',
                  keyboardType: TextInputType.phone,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          AppField(
            label: 'Email address',
            controller: _email,
            hint: 'ayesha@example.com',
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 14),
          AppField(
            label: 'Password',
            controller: _password,
            obscure: _hide,
            hint: '••••••••',
            onChanged: (_) => setState(() {}),
            suffix: GestureDetector(
              onTap: () => setState(() => _hide = !_hide),
              child: Icon(
                _hide
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppColors.label,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Strength meter
          Row(
            children: [
              Expanded(
                child: Row(
                  children: List.generate(4, (i) {
                    return Expanded(
                      child: Container(
                        height: 5,
                        margin: EdgeInsets.only(right: i == 3 ? 0 : 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: i < _strength
                              ? AppColors.violet
                              : const Color(0xFFD5C0F2),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(width: 14),
              Text(
                _password.text.isEmpty ? '' : _strengthLabel,
                style: const TextStyle(
                  color: AppColors.violet,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Terms
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => setState(() => _agree = !_agree),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: _agree ? AppColors.violet : Colors.white,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(
                        color: _agree ? AppColors.violet : AppColors.border,
                        width: 1.5),
                  ),
                  child: _agree
                      ? const Icon(Icons.check, color: Colors.white, size: 18)
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: 3),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                            text: 'I agree to the ',
                            style: TextStyle(color: AppColors.grey)),
                        TextSpan(
                          text: 'Terms of Service',
                          style: TextStyle(
                              color: AppColors.violet,
                              fontWeight: FontWeight.w700),
                        ),
                        TextSpan(
                            text: ' and ',
                            style: TextStyle(color: AppColors.grey)),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: TextStyle(
                              color: AppColors.violet,
                              fontWeight: FontWeight.w700),
                        ),
                        TextSpan(
                            text: '.',
                            style: TextStyle(color: AppColors.grey)),
                      ],
                    ),
                    style: TextStyle(fontSize: 14.5, height: 1.35),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}