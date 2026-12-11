import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/category_visual_theme.dart';
import '../../core/widgets/san3a_background.dart';
import '../../core/widgets/san3a_tech_avatar.dart';
import '../../data/models/chat_models.dart';
import '../../data/models/technician.dart';
import '../../state/chat_controller.dart';

/// Route: AppRoutes.technicianDetails ('/technician')
/// Matches Frame 9.png (default dark-emerald) and HIRAFY *.png (category-themed).
class TechnicianDetailsScreen extends StatelessWidget {
  const TechnicianDetailsScreen({
    super.key,
    required this.technician,
    this.categoryThemeId,
  });

  final Technician technician;
  final String? categoryThemeId;

  void _openChat(BuildContext context) {
    final ChatThread thread = ChatController.instance.openOrCreateThread(
      technicianId: technician.id,
      technicianName: technician.name,
      profession: technician.profession,
    );
    Navigator.of(context).pushNamed(AppRoutes.chatRoom, arguments: thread);
  }

  void _openCall(BuildContext context) {
    Navigator.of(context).pushNamed(
      AppRoutes.voiceCall,
      arguments: <String, Object?>{
        'name': technician.name,
        'isProvider': false,
      },
    );
  }

  void _book(BuildContext context) {
    Navigator.of(context).pushNamed(
      AppRoutes.createRequest,
      arguments: <String, Object?>{
        'provider': technician.name,
        'serviceName': technician.profession,
        'fee': technician.inspectionFee,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final CategoryVisualTheme? theme = categoryThemeId != null
        ? CategoryVisualTheme.fromCategoryId(categoryThemeId!)
        : null;
    final bool isThemed = theme != null;
    final Color headingColor =
        isThemed ? const Color(0xFF0F2A23) : Colors.white;
    final Color bodyTextColor =
        isThemed ? const Color(0xFF475569) : Colors.white.withValues(alpha: 0.85);
    final String firstName = technician.name.trim().split(' ').first;

    final Widget content = Column(
      children: <Widget>[
        if (isThemed)
          CategoryThemedHeader(theme: theme, title: AppL10n.tr('Profile'))
        else
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 16, 4),
              child: Row(
                children: <Widget>[
                  const San3aBackButton(),
                  Expanded(
                    child: Text(
                      AppL10n.tr('Profile'),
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
            ),
          ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            children: <Widget>[
              // Top White Profile Card
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 22,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: <Widget>[
                    const San3aTechAvatar(size: 84),
                    const SizedBox(height: 14),
                    Text(
                      AppL10n.isAr && technician.name == 'Ahmed Hassan'
                          ? 'أحمد حسن'
                          : technician.name,
                      style: const TextStyle(
                        color: Color(0xFF0F2A23),
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${AppL10n.tr(technician.profession)} • ${AppL10n.yearsExp(10)}',
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        const Icon(
                          Icons.star_rounded,
                          color: AppColors.star,
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${technician.rating.toStringAsFixed(1)} ${AppL10n.reviewsCount(technician.reviewCount)}',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Chat & Call Buttons
              Row(
                children: <Widget>[
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => _openChat(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE6F2FF),
                          foregroundColor: const Color(0xFF0284C7),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          AppL10n.tr('Chat'),
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => _openCall(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFDCFCE7),
                          foregroundColor: AppColors.primaryDark,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          AppL10n.tr('Call'),
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                AppL10n.tr('About'),
                style: TextStyle(
                  color: headingColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppL10n.isAr
                    ? 'متخصصون في شبكات الكهرباء المنزلية، الصيانة وإصلاح الأجهزة.'
                    : technician.bio,
                style: TextStyle(
                  color: bodyTextColor,
                  fontSize: 14,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                AppL10n.tr('Portfolio'),
                style: TextStyle(
                  color: headingColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: List<Widget>.generate(3, (int i) {
                  return Expanded(
                    child: Container(
                      height: 92,
                      margin: EdgeInsetsDirectional.only(end: i < 2 ? 12 : 0),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    AppL10n.tr('Reviews'),
                    style: TextStyle(
                      color: headingColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (!isThemed)
                    GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed(
                        AppRoutes.reviews,
                        arguments: technician,
                      ),
                      child: Text(
                        AppL10n.pick('View All', 'عرض الكل'),
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.reviews,
                  arguments: technician,
                ),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: <Widget>[
                      const San3aTechAvatar(size: 42),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  AppL10n.pick('Karim Saeed', 'كريم سعيد'),
                                  style: const TextStyle(
                                    color: Color(0xFF0F2A23),
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const Row(
                                  children: <Widget>[
                                    Icon(
                                      Icons.star_rounded,
                                      color: AppColors.star,
                                      size: 16,
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      '5.0',
                                      style: TextStyle(
                                        color: AppColors.primary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppL10n.tr('Excellent work and very punctual.'),
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            MediaQuery.paddingOf(context).bottom + 14,
          ),
          child: SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: () => _book(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                isThemed
                    ? AppL10n.pick('Book $firstName', 'احجز $firstName')
                    : AppL10n.tr('Book Now'),
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: isThemed ? theme.bodyColor : AppColors.forest,
      body: isThemed ? content : San3aBackground(child: content),
    );
  }
}
