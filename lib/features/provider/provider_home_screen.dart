import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';
import '../../state/account_controller.dart';

/// Craftsman Home Dashboard matching Frame-11.png (Online + Request),
/// Frame-13.png (Offline), and Frame-19.png (Online, no new request).
class ProviderHomeScreen extends StatefulWidget {
  const ProviderHomeScreen({super.key});

  @override
  State<ProviderHomeScreen> createState() => _ProviderHomeScreenState();
}

class _ProviderHomeScreenState extends State<ProviderHomeScreen> {
  bool _isOnline = true;
  bool _hasNewRequest = true;
  int _coverageKm = 10;

  @override
  Widget build(BuildContext context) {
    final bool isAr =
        AccountController.instance.locale.languageCode == 'ar';

    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
            children: <Widget>[
              // Header row: Avatar, Name, Rating + Language + Online/Offline toggle
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      'F',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          AppL10n.pick('Fares Ayman', 'فارس أيمن'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: <Widget>[
                            Text(
                              '${AppL10n.tr('Electrician')} • ',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                            const Icon(
                              Icons.star_rounded,
                              color: AppColors.star,
                              size: 16,
                            ),
                            const SizedBox(width: 2),
                            const Text(
                              '4.9',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      GestureDetector(
                        onTap: () => AccountController.instance.setLocale(
                          isAr ? const Locale('en') : const Locale('ar'),
                        ),
                        child: Container(
                          height: 34,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: const Color(0xFF063A29),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: AppColors.primary,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              _MiniLang(label: 'ع', active: isAr),
                              _MiniLang(label: 'EN', active: !isAr),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () => setState(() => _isOnline = !_isOnline),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _isOnline
                                ? const Color(0xFF073B2A)
                                : AppColors.declineNavy,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: _isOnline
                                  ? AppColors.primary
                                  : Colors.white24,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              if (!_isOnline)
                                const Padding(
                                  padding: EdgeInsets.only(right: 6),
                                  child: CircleAvatar(
                                    radius: 9,
                                    backgroundColor: Color(0xFF64748B),
                                  ),
                                ),
                              Text(
                                _isOnline
                                    ? AppL10n.tr('Online')
                                    : AppL10n.tr('Offline'),
                                style: TextStyle(
                                  color: _isOnline
                                      ? AppColors.primary
                                      : Colors.white70,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              if (_isOnline)
                                const Padding(
                                  padding: EdgeInsets.only(left: 6),
                                  child: CircleAvatar(
                                    radius: 9,
                                    backgroundColor: AppColors.primary,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              // Earnings + Completed Jobs Cards
              Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.emeraldCard,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.emeraldBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            AppL10n.tr("Today's Earnings"),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.72),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            AppL10n.egpAmount(450),
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 25,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.emeraldCard,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.emeraldBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            AppL10n.tr('Completed Jobs'),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.72),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            '3',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Coverage bar
              GestureDetector(
                onTap: () async {
                  final Object? km = await Navigator.of(context).pushNamed(
                    AppRoutes.workArea,
                    arguments: true,
                  );
                  if (km is int && mounted) {
                    setState(() => _coverageKm = km);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF062C1F),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.emeraldBorder),
                  ),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.location_on_rounded,
                        color: Colors.redAccent,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          AppL10n.pick('El-Mahmoudeya', 'المحمودية'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        AppL10n.pick(
                          'Coverage: ${_coverageKm}km',
                          'النطاق: $_coverageKm كم',
                        ),
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 12.5,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        AppL10n.isAr
                            ? Icons.chevron_left_rounded
                            : Icons.chevron_right_rounded,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    AppL10n.pick('New Request', 'طلب جديد'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.allRequests),
                    child: Text(
                      AppL10n.pick('View All', 'عرض الكل'),
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (!_isOnline)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 28,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF06281D),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: <Widget>[
                      const Icon(
                        Icons.nightlight_round,
                        color: Color(0xFFFDE047),
                        size: 46,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        AppL10n.pick(
                          'You are currently offline',
                          'أنت غير متصل حالياً',
                        ),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        AppL10n.pick(
                          'Switch to "Online" to start receiving\nnew job requests in your area.',
                          'حوّل حالتك إلى "متصل" لبدء استقبال\nطلبات العمل الجديدة في منطقتك.',
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.68),
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                )
              else if (_hasNewRequest)
                GestureDetector(
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.reviewRequest),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF062D20),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.primary, width: 2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            const CircleAvatar(
                              radius: 20,
                              backgroundColor: Color(0xFF0F4C37),
                              child: Text(
                                'Y',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    AppL10n.pick(
                                      'Youssef Mahmoud',
                                      'يوسف محمود',
                                    ),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    AppL10n.pick(
                                      'El-Mahmoudeya (2 km away)',
                                      'المحمودية (يبعد 2 كم)',
                                    ),
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.7),
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0B4230),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            AppL10n.pick(
                              '"Power outlet is sparking, need urgent fix."',
                              '"مقبس الكهرباء يخرج شراراً، أحتاج إلى إصلاح عاجل."',
                            ),
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: SizedBox(
                                height: 44,
                                child: ElevatedButton(
                                  onPressed: () =>
                                      setState(() => _hasNewRequest = false),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.declineNavy,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Text(
                                    AppL10n.tr('Decline'),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SizedBox(
                                height: 44,
                                child: ElevatedButton(
                                  onPressed: () => Navigator.of(context)
                                      .pushNamed(AppRoutes.activeJob),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: const Color(0xFF052E20),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Text(
                                    AppL10n.tr('Accept'),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 22),
              Text(
                AppL10n.pick("Today's Schedule", 'جدول اليوم'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.activeJob),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.emeraldBorder),
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              AppL10n.pick('Ahmed Hassan', 'أحمد حسن'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppL10n.pick(
                                'Electrical Wiring Setup',
                                'تأسيس توصيلات كهربائية',
                              ),
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13.5,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              '02:30 PM',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Color(0xFF073123),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close_rounded,
                          color: AppColors.primary,
                          size: 18,
                        ),
                      ),
                    ],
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

class _MiniLang extends StatelessWidget {
  const _MiniLang({required this.label, required this.active});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: active ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? const Color(0xFF063A29) : Colors.white70,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
