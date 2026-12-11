import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/feedback_helper.dart';
import '../../core/widgets/san3a_background.dart';
import '../../data/models/app_user.dart';

/// Route: AppRoutes.otpVerification ('/otp') — matches OTP.png / OTP-1.png.
class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({
    super.key,
    this.contact = '+20 10 1234 5678',
    this.role = UserRole.customer,
    this.isReset = false,
  });

  final String contact;
  final UserRole role;
  final bool isReset;

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<String> _digits = <String>['5', '2', '', ''];
  int _seconds = 45;
  Timer? _timer;

  int get _activeIndex {
    final int idx = _digits.indexWhere((String d) => d.isEmpty);
    return idx == -1 ? 3 : idx;
  }

  bool get _isComplete => _digits.every((String d) => d.isNotEmpty);

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _seconds = 45;
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (!mounted) return;
      if (_seconds <= 1) {
        t.cancel();
        setState(() => _seconds = 0);
      } else {
        setState(() => _seconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onKeyTap(String key) {
    setState(() {
      final int idx = _digits.indexWhere((String d) => d.isEmpty);
      if (idx != -1) {
        _digits[idx] = key;
      }
    });
  }

  void _onBackspace() {
    setState(() {
      for (int i = _digits.length - 1; i >= 0; i--) {
        if (_digits[i].isNotEmpty) {
          _digits[i] = '';
          break;
        }
      }
    });
  }

  void _verify() {
    if (!_isComplete) {
      showMessage(
        context,
        AppL10n.pick(
          'Please enter the 4-digit verification code.',
          'يرجى إدخال رمز التحقق المكون من 4 أرقام.',
        ),
        isError: true,
      );
      return;
    }
    if (widget.isReset) {
      showMessage(
        context,
        AppL10n.pick(
          'Number verified! Please log in with your new credentials.',
          'تم التحقق من الرقم! يرجى تسجيل الدخول ببياناتك الجديدة.',
        ),
      );
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRoutes.login,
        (Route<dynamic> _) => false,
      );
      return;
    }
    if (widget.role == UserRole.provider) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRoutes.chooseCraft,
        (Route<dynamic> _) => false,
      );
    } else {
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRoutes.home,
        (Route<dynamic> _) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final String mm = (_seconds ~/ 60).toString().padLeft(2, '0');
    final String ss = (_seconds % 60).toString().padLeft(2, '0');

    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const San3aBackButton(),
                        const Spacer(),
                        const Icon(
                          Icons.edit_rounded,
                          color: AppColors.primary,
                          size: 22,
                        ),
                        const Spacer(),
                        const SizedBox(width: 40),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      AppL10n.pick('Verify your number', 'تحقق من رقمك'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppL10n.tr('Enter the 4-digit code sent to'),
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(
                        widget.contact,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List<Widget>.generate(4, (int i) {
                        final bool isActive = i == _activeIndex && !_isComplete;
                        return Container(
                          width: 68,
                          height: 70,
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.mintChipBg
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: isActive
                                ? Border.all(
                                    color: AppColors.primary,
                                    width: 2,
                                  )
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            _digits[i].isNotEmpty
                                ? _digits[i]
                                : (isActive ? '|' : ''),
                            style: TextStyle(
                              color: isActive
                                  ? AppColors.primary
                                  : const Color(0xFF1F2937),
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        );
                      }),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Center(
                      child: GestureDetector(
                        onTap: _seconds == 0 ? _startTimer : null,
                        child: Text.rich(
                          TextSpan(
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 14,
                            ),
                            children: <InlineSpan>[
                              TextSpan(
                                text: _seconds == 0
                                    ? AppL10n.pick('Resend code ', 'إعادة إرسال الرمز ')
                                    : AppL10n.pick('Resend code in ', 'إعادة إرسال الرمز خلال '),
                              ),
                              if (_seconds > 0)
                                TextSpan(
                                  text: '$mm:$ss',
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: OutlinedButton(
                        onPressed: _verify,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: _isComplete
                              ? AppColors.primaryDark
                              : Colors.white,
                          foregroundColor: _isComplete
                              ? Colors.white
                              : AppColors.primary,
                          side: const BorderSide(
                            color: AppColors.primary,
                            width: 2,
                          ),
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          AppL10n.tr('Verify'),
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Custom white keypad matching OTP.png
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
                decoration: const BoxDecoration(
                  color: Color(0xFFF3F6F8),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _KeypadRow(
                      keys: const <String>['1', '2', '3'],
                      onTap: _onKeyTap,
                    ),
                    const SizedBox(height: 10),
                    _KeypadRow(
                      keys: const <String>['4', '5', '6'],
                      onTap: _onKeyTap,
                    ),
                    const SizedBox(height: 10),
                    _KeypadRow(
                      keys: const <String>['7', '8', '9'],
                      onTap: _onKeyTap,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: <Widget>[
                        const Expanded(child: SizedBox()),
                        Expanded(
                          child: _KeyButton(
                            label: '0',
                            onTap: () => _onKeyTap('0'),
                          ),
                        ),
                        Expanded(
                          child: IconButton(
                            onPressed: _onBackspace,
                            icon: const Icon(
                              Icons.backspace_outlined,
                              color: Color(0xFF94A3B8),
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KeypadRow extends StatelessWidget {
  const _KeypadRow({required this.keys, required this.onTap});

  final List<String> keys;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: keys
          .map(
            (String k) => Expanded(
              child: _KeyButton(label: k, onTap: () => onTap(k)),
            ),
          )
          .toList(),
    );
  }
}

class _KeyButton extends StatelessWidget {
  const _KeyButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 48,
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            color: Color(0xFF0F2A23),
            fontSize: 23,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
