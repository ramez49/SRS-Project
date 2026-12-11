import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';

/// Profile tab in ProviderShell — matches Frame-29.png.
class ProviderProfileScreen extends StatelessWidget {
  const ProviderProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
            children: <Widget>[
              const Center(
                child: Text(
                  'Profile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Center(
                child: Container(
                  width: 92,
                  height: 92,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 2.5),
                    color: AppColors.emeraldCard,
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'F',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Center(
                child: Text(
                  'Fares Ayman',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      'Master Electrician ',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(
                      Icons.verified_user_rounded,
                      color: Color(0xFFEF4444),
                      size: 16,
                    ),
                    Text(
                      ' Verified',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                children: <Widget>[
                  Expanded(
                    child: _StatBox(
                      top: '★ 4.9',
                      topColor: Colors.white,
                      bottom: '142 Reviews',
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _StatBox(
                      top: '142',
                      topColor: AppColors.primary,
                      bottom: 'Jobs Done',
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _StatBox(
                      top: '5 Yrs',
                      topColor: Colors.white,
                      bottom: 'Experience',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const Text(
                'Recent Work Photos',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () => Navigator.of(context)
                    .pushNamed(AppRoutes.selectVerifiedJobs),
                child: Row(
                  children: <Widget>[
                    _PhotoTile(Icons.electrical_services_rounded, Colors.white70),
                    const SizedBox(width: 12),
                    _PhotoTile(Icons.lightbulb_rounded, const Color(0xFFFDE047)),
                    const SizedBox(width: 12),
                    _PhotoTile(Icons.bolt_rounded, const Color(0xFFFACC15)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _ProfileActionTile(
                icon: Icons.location_on_rounded,
                iconColor: Colors.redAccent,
                title: 'Change Work Area & Radius',
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.workArea,
                  arguments: true,
                ),
              ),
              const SizedBox(height: 12),
              _ProfileActionTile(
                icon: Icons.lock_rounded,
                iconColor: const Color(0xFFFACC15),
                title: 'Security & ID Verification',
                onTap: () => Navigator.of(context)
                    .pushNamed(AppRoutes.securityIdStatus),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context)
                      .pushNamedAndRemoveUntil(
                    AppRoutes.roleSelection,
                    (Route<dynamic> _) => false,
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFF06251B),
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFF991B1B), width: 1.8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Log Out',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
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

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.top,
    required this.topColor,
    required this.bottom,
  });

  final String top;
  final Color topColor;
  final String bottom;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.emeraldCard,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: <Widget>[
          Text(
            top,
            style: TextStyle(
              color: topColor,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            bottom,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile(this.icon, this.color);

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 82,
        decoration: BoxDecoration(
          color: const Color(0xFF06291D),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }
}

class _ProfileActionTile extends StatelessWidget {
  const _ProfileActionTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.emeraldCard,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: <Widget>[
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.white60,
            ),
          ],
        ),
      ),
    );
  }
}
