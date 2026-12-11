import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';

/// Requests tab in ProviderShell — matches Frame-27.png (Pending) and Frame-34.png (History).
class ProviderRequestsScreen extends StatefulWidget {
  const ProviderRequestsScreen({super.key});

  @override
  State<ProviderRequestsScreen> createState() => _ProviderRequestsScreenState();
}

class _ProviderRequestsScreenState extends State<ProviderRequestsScreen> {
  bool _showHistory = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                child: Center(
                  child: Text(
                    _showHistory
                        ? AppL10n.pick('Service History', 'سجل الخدمات')
                        : AppL10n.pick('My Requests', 'طلباتي'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: <Widget>[
                    _ReqTab(
                      label: _showHistory
                          ? AppL10n.tr('Pending')
                          : AppL10n.pick('Pending (3)', 'قيد الانتظار (3)'),
                      active: !_showHistory,
                      onTap: () => setState(() => _showHistory = false),
                    ),
                    const SizedBox(width: 12),
                    _ReqTab(
                      label: AppL10n.pick('History (3)', 'السجل (3)'),
                      active: _showHistory,
                      onTap: () => setState(() => _showHistory = true),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: _showHistory
                    ? ListView(
                        padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                        children: <Widget>[
                          _HistoryCard(
                            title: AppL10n.pick(
                              'Electrical Repair',
                              'إصلاح كهرباء',
                            ),
                            price: AppL10n.egpAmount(250),
                            craftsman: AppL10n.pick(
                              'Craftsman: Mahmoud Ahmed',
                              'الحرفي: محمود أحمد',
                            ),
                            date: AppL10n.pick(
                              'Oct 5, 2026 • Completed Successfully',
                              '5 أكتوبر 2026 • تم بنجاح',
                            ),
                            rating: AppL10n.pick('4.9 (Rated)', '4.9 (تم التقييم)'),
                          ),
                          const SizedBox(height: 14),
                          _HistoryCard(
                            title: AppL10n.pick(
                              'Plumbing Maintenance',
                              'صيانة سباكة',
                            ),
                            price: AppL10n.egpAmount(180),
                            craftsman: AppL10n.pick(
                              'Craftsman: Khaled Ali',
                              'الحرفي: خالد علي',
                            ),
                            date: AppL10n.pick(
                              'Oct 2, 2026 • Completed Successfully',
                              '2 أكتوبر 2026 • تم بنجاح',
                            ),
                            rating: AppL10n.pick('5.0 (Rated)', '5.0 (تم التقييم)'),
                          ),
                          const SizedBox(height: 14),
                          _HistoryCard(
                            title: AppL10n.pick(
                              'AC Filter Cleaning',
                              'تنظيف فلتر المكيف',
                            ),
                            price: AppL10n.egpAmount(120),
                            craftsman: AppL10n.pick(
                              'Craftsman: Said Hassan',
                              'الحرفي: سيد حسن',
                            ),
                            date: AppL10n.pick(
                              'Sep 28, 2026 • Completed Successfully',
                              '28 سبتمبر 2026 • تم بنجاح',
                            ),
                            rating: AppL10n.pick('4.0 (Rated)', '4.0 (تم التقييم)'),
                          ),
                        ],
                      )
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                        children: <Widget>[
                          _PendingReqCard(
                            title: AppL10n.pick(
                              'Electrical Repair',
                              'إصلاح كهرباء',
                            ),
                            subtitle: AppL10n.pick(
                              'El-Mahmoudeya • 250 EGP',
                              'المحمودية • 250 ج.م',
                            ),
                            quote: AppL10n.pick(
                              '"Power outlet is sparking when plugging microwave..."',
                              '"مقبس الكهرباء يخرج شراراً عند توصيل الميكروويف..."',
                            ),
                            timeAgo: AppL10n.pick(
                              'Requested 15 mins ago',
                              'مطلوب منذ 15 دقيقة',
                            ),
                            onViewDetails: () => Navigator.of(context)
                                .pushNamed(AppRoutes.reviewRequest),
                          ),
                          const SizedBox(height: 14),
                          _PendingReqCard(
                            title: AppL10n.pick(
                              'Ceiling Fan Installation',
                              'تركيب مروحة سقف',
                            ),
                            subtitle: AppL10n.pick(
                              'Damanhour • 150 EGP',
                              'دمنهور • 150 ج.م',
                            ),
                            quote: AppL10n.pick(
                              '"Need to install two new ceiling fans in living room."',
                              '"أحتاج لتركيب مروحتي سقف جديدتين في غرفة المعيشة."',
                            ),
                            timeAgo: AppL10n.pick(
                              'Requested 1 hour ago',
                              'مطلوب منذ ساعة',
                            ),
                            onViewDetails: () => Navigator.of(context)
                                .pushNamed(AppRoutes.reviewRequest),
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

class _ReqTab extends StatelessWidget {
  const _ReqTab({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.primary),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? const Color(0xFF052E20) : AppColors.primary,
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _PendingReqCard extends StatelessWidget {
  const _PendingReqCard({
    required this.title,
    required this.subtitle,
    required this.quote,
    required this.timeAgo,
    required this.onViewDetails,
  });

  final String title;
  final String subtitle;
  final String quote;
  final String timeAgo;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.emeraldCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.emeraldBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const CircleAvatar(
                radius: 19,
                backgroundColor: Color(0xFF06251B),
                child: Icon(
                  Icons.bolt_rounded,
                  color: Color(0xFFFACC15),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF423A1A),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Pending',
                  style: TextStyle(
                    color: Color(0xFFFACC15),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            quote,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 14),
          Divider(color: Colors.white.withValues(alpha: 0.12), height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                timeAgo,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.65),
                  fontSize: 12.5,
                ),
              ),
              GestureDetector(
                onTap: onViewDetails,
                child: const Text(
                  'View Details >',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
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

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({
    required this.title,
    required this.price,
    required this.craftsman,
    required this.date,
    required this.rating,
  });

  final String title;
  final String price;
  final String craftsman;
  final String date;
  final String rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.emeraldCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.emeraldBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                price,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            craftsman,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.72),
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            date,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.62),
              fontSize: 12.5,
            ),
          ),
          const SizedBox(height: 12),
          Divider(color: Colors.white.withValues(alpha: 0.12), height: 1),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '★★★★★  $rating',
                style: const TextStyle(
                  color: Color(0xFFFACC15),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.invoiceSummary,
                  arguments: <String, Object?>{
                    'service': title,
                    'price': price,
                    'showBackToHome': false,
                  },
                ),
                child: const Text(
                  'Invoice >',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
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
