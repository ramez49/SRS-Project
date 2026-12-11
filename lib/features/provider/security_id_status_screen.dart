import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';

/// Route: AppRoutes.securityIdStatus ('/provider/security-status') — matches Frame-30.png.
class SecurityIdStatusScreen extends StatelessWidget {
  const SecurityIdStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const San3aBackButton(),
                    Expanded(
                      child: Text(
                        AppL10n.tr('Security & ID Status'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.primary, width: 1.5),
                  ),
                  child: Row(
                    children: <Widget>[
                      const CircleAvatar(
                        radius: 24,
                        backgroundColor: Color(0xFF0A4934),
                        child: Icon(
                          Icons.verified_user_rounded,
                          color: Color(0xFFEF4444),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              AppL10n.pick(
                                'Account Fully Verified',
                                'الحساب موثّق بالكامل',
                              ),
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppL10n.pick(
                                'Your National ID & selfie are approved.',
                                'تمت الموافقة على بطاقة الرقم القومي وصورة السيلفي.',
                              ),
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.72),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  AppL10n.pick('Submitted Documents', 'المستندات المقدمة'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 14),
                _DocRow(
                  icon: Icons.badge_rounded,
                  title: AppL10n.pick(
                    'National ID (Front)',
                    'بطاقة الرقم القومي (الأمام)',
                  ),
                  subtitle: AppL10n.pick(
                    'Verified on Aug 15, 2026',
                    'تم التوثيق في 15 أغسطس 2026',
                  ),
                ),
                const SizedBox(height: 12),
                _DocRow(
                  icon: Icons.badge_outlined,
                  title: AppL10n.pick(
                    'National ID (Back)',
                    'بطاقة الرقم القومي (الخلف)',
                  ),
                  subtitle: AppL10n.pick(
                    'Verified on Aug 15, 2026',
                    'تم التوثيق في 15 أغسطس 2026',
                  ),
                ),
                const SizedBox(height: 12),
                _DocRow(
                  icon: Icons.camera_alt_rounded,
                  title: AppL10n.pick(
                    'Face Verification Selfie',
                    'صورة سيلفي للتحقق من الوجه',
                  ),
                  subtitle: AppL10n.pick(
                    'Matched with ID successfully',
                    'تمت المطابقة مع البطاقة بنجاح',
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context)
                        .pushNamed(AppRoutes.updateDocument),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.declineNavy,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      AppL10n.pick(
                        'Request Document Update',
                        'طلب تحديث المستند',
                      ),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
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

class _DocRow extends StatelessWidget {
  const _DocRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.emeraldCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, color: Colors.white70, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.65),
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF0E4F39),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Approved',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
