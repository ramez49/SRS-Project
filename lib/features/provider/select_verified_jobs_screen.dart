import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/feedback_helper.dart';
import '../../core/widgets/san3a_background.dart';

/// Route: AppRoutes.selectVerifiedJobs ('/provider/verified-jobs') — matches Frame-36.png.
class SelectVerifiedJobsScreen extends StatefulWidget {
  const SelectVerifiedJobsScreen({super.key});

  @override
  State<SelectVerifiedJobsScreen> createState() =>
      _SelectVerifiedJobsScreenState();
}

class _SelectVerifiedJobsScreenState extends State<SelectVerifiedJobsScreen> {
  final Set<int> _selected = <int>{0};

  static const List<_VerifiedJob> _jobs = <_VerifiedJob>[
    _VerifiedJob(
      title: 'Electrical Repair #142',
      subtitle: 'Completed on Oct 5, 2026 • Client: Youssef M.',
      icon: Icons.electrical_services_rounded,
      iconColor: Colors.white70,
    ),
    _VerifiedJob(
      title: 'Lighting Setup #128',
      subtitle: 'Completed on Sep 29, 2026 • Client: Ahmed K.',
      icon: Icons.lightbulb_rounded,
      iconColor: Color(0xFFFDE047),
    ),
    _VerifiedJob(
      title: 'Socket Fixing #115',
      subtitle: 'Completed on Sep 20, 2026 • Client: Sara T.',
      icon: Icons.bolt_rounded,
      iconColor: Color(0xFFFACC15),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const San3aBackButton(),
                    Expanded(
                      child: Text(
                        AppL10n.pick(
                          'Select from Verified Jobs',
                          'اختر من الأعمال الموثقة',
                        ),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldCard,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.emeraldBorder),
                  ),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.verified_user_rounded,
                        color: Color(0xFFEF4444),
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              AppL10n.pick(
                                'Verified App Work Only',
                                'أعمال موثقة عبر التطبيق فقط',
                              ),
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              AppL10n.pick(
                                'Select photos from your completed HIRAFY jobs to display.',
                                'اختر صوراً من أعمالك المكتملة لعرضها.',
                              ),
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.72),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: ListView.separated(
                    itemCount: _jobs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (BuildContext context, int i) {
                      final _VerifiedJob j = _jobs[i];
                      final bool active = _selected.contains(i);
                      return GestureDetector(
                        onTap: () => setState(() {
                          if (active) {
                            _selected.remove(i);
                          } else {
                            _selected.add(i);
                          }
                        }),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.emeraldCard,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: active
                                  ? AppColors.primary
                                  : Colors.transparent,
                              width: 1.8,
                            ),
                          ),
                          child: Row(
                            children: <Widget>[
                              Container(
                                width: 62,
                                height: 62,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF06251B),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(j.icon, color: j.iconColor),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      AppL10n.tr(j.title),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      AppL10n.tr(j.subtitle),
                                      style: TextStyle(
                                        color:
                                            Colors.white.withValues(alpha: 0.7),
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: active
                                      ? AppColors.primary
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: active
                                        ? AppColors.primary
                                        : Colors.white38,
                                    width: 2,
                                  ),
                                ),
                                child: active
                                    ? const Icon(
                                        Icons.check_rounded,
                                        size: 16,
                                        color: Color(0xFF052E20),
                                      )
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {
                      showMessage(
                        context,
                        AppL10n.pick(
                          '${_selected.length} verified job photo(s) added to profile',
                          'تمت إضافة ${_selected.length} صورة من الأعمال الموثقة إلى ملفك',
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: const Color(0xFF052E20),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      AppL10n.pick(
                        'Add Selected to Profile',
                        'إضافة المحدد للملف الشخصي',
                      ),
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _VerifiedJob {
  const _VerifiedJob({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
}
