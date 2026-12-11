import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';
import '../../data/models/chat_models.dart';
import '../../state/chat_controller.dart';

/// Route: AppRoutes.jobInProgress ('/provider/in-progress') — matches Frame-25.png.
class JobInProgressScreen extends StatefulWidget {
  const JobInProgressScreen({super.key});

  @override
  State<JobInProgressScreen> createState() => _JobInProgressScreenState();
}

class _JobInProgressScreenState extends State<JobInProgressScreen> {
  int _elapsedSec = 5055; // 01:24:15
  bool _paused = false;
  bool _photoTaken = false;
  int _extraPartsCost = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_paused && mounted) {
        setState(() => _elapsedSec++);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String hh = (_elapsedSec ~/ 3600).toString().padLeft(2, '0');
    final String mm = ((_elapsedSec % 3600) ~/ 60).toString().padLeft(2, '0');
    final String ss = (_elapsedSec % 60).toString().padLeft(2, '0');

    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Row(
                  children: <Widget>[
                    SizedBox(width: 40),
                    Expanded(
                      child: Text(
                        'Job In Progress',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      child: Center(
                        child: CircleAvatar(
                          radius: 6,
                          backgroundColor: Color(0xFF3B82F6),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF06291D),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.primary, width: 1.5),
                  ),
                  child: Stack(
                    children: <Widget>[
                      Align(
                        alignment: Alignment.topLeft,
                        child: GestureDetector(
                          onTap: () => setState(() => _paused = !_paused),
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: AppColors.declineNavy,
                            child: Icon(
                              _paused
                                  ? Icons.play_arrow_rounded
                                  : Icons.pause_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: Column(
                          children: <Widget>[
                            const SizedBox(height: 8),
                            Text.rich(
                              TextSpan(
                                children: <InlineSpan>[
                                  TextSpan(
                                    text: '$hh:$mm',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 44,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ':$ss',
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 28,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Time Elapsed',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 13.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldCard,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: <Widget>[
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: Color(0xFF073123),
                        child: Text(
                          'Y',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Youssef Mahmoud',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.declineNavy,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            final ChatThread t =
                                ChatController.instance.openOrCreateThread(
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
                            color: Colors.white,
                            size: 15,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.declineNavy,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => Navigator.of(context).pushNamed(
                            AppRoutes.voiceCall,
                            arguments: <String, Object?>{
                              'name': 'Youssef Mahmoud',
                              'isProvider': true,
                            },
                          ),
                          icon: const Icon(
                            Icons.phone_rounded,
                            color: AppColors.primary,
                            size: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: <Widget>[
                    const Text(
                      'Proof of Work',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF451A1A),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'Required',
                        style: TextStyle(
                          color: Color(0xFFFCA5A5),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () => setState(() => _photoTaken = !_photoTaken),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 26),
                    decoration: BoxDecoration(
                      color: AppColors.emeraldCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: <Widget>[
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: const Color(0xFF0D4E38),
                          child: Icon(
                            _photoTaken
                                ? Icons.check_rounded
                                : Icons.camera_alt_rounded,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _photoTaken
                              ? 'Finished job photo attached'
                              : 'Take a photo of the finished job',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'This protects you and reassures the client.',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.65),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text.rich(
                  TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: 'Additional Costs / Parts ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      TextSpan(
                        text: '(Optional)',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () => setState(
                    () => _extraPartsCost = _extraPartsCost == 0 ? 50 : 0,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.emeraldCard,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: <Widget>[
                        const Icon(Icons.add_rounded, color: AppColors.primary),
                        const SizedBox(width: 10),
                        Text(
                          _extraPartsCost == 0
                              ? 'Add spare parts & receipts'
                              : 'Spare parts added (+$_extraPartsCost EGP)',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF06291D),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Text(
                        'Base Price:',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      Text(
                        '${250 + _extraPartsCost} EGP',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pushReplacementNamed(
                      AppRoutes.invoiceSummary,
                      arguments: <String, Object?>{
                        'client': 'Youssef Mahmoud',
                        'service': 'Electrical Repair',
                        'price': '${250 + _extraPartsCost} EGP',
                        'showBackToHome': true,
                      },
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: const Color(0xFF052E20),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Finish Job & Create Invoice',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
