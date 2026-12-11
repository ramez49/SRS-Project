import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';
import '../../data/models/chat_models.dart';
import '../../state/chat_controller.dart';

/// Route: AppRoutes.jobArrived ('/provider/arrived') — matches Frame-24.png.
class JobArrivedScreen extends StatelessWidget {
  const JobArrivedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const San3aBackButton(),
                    const Expanded(
                      child: Text(
                        'Job Status',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
                const Spacer(),
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Color(0xFF052E20),
                        size: 36,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'You have arrived!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "We've notified Youssef that you are outside.",
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.72),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.emeraldBorder),
                  ),
                  child: Column(
                    children: <Widget>[
                      const Row(
                        children: <Widget>[
                          CircleAvatar(
                            radius: 21,
                            backgroundColor: Color(0xFF073123),
                            child: Text(
                              'Y',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Youssef Mahmoud',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'El-Mahmoudeya, Beheira',
                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: SizedBox(
                              height: 44,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  final ChatThread t = ChatController.instance
                                      .openOrCreateThread(
                                    technicianId: 'c_youssef',
                                    technicianName: 'Youssef Mahmoud',
                                    profession: 'Client',
                                  );
                                  Navigator.of(context).pushNamed(
                                    AppRoutes.chatRoom,
                                    arguments: <String, Object?>{
                                      'thread': t,
                                      'isProvider': true,
                                    },
                                  );
                                },
                                icon: const Icon(
                                  Icons.chat_bubble_rounded,
                                  size: 17,
                                ),
                                label: const Text('Message'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.declineNavy,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SizedBox(
                              height: 44,
                              child: ElevatedButton.icon(
                                onPressed: () => Navigator.of(context).pushNamed(
                                  AppRoutes.voiceCall,
                                  arguments: <String, Object?>{
                                    'name': 'Youssef Mahmoud',
                                    'isProvider': true,
                                  },
                                ),
                                icon: const Icon(Icons.phone_rounded, size: 17),
                                label: const Text('Call'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.declineNavy,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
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
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF06291D),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.emeraldBorder),
                  ),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.engineering_rounded,
                        color: Color(0xFFFACC15),
                        size: 26,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            const Text(
                              'Safety First',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Please ensure the workspace is safe before starting.',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.72),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.of(context)
                        .pushReplacementNamed(AppRoutes.jobInProgress),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text(
                      'Start Job',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: const Color(0xFF052E20),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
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
