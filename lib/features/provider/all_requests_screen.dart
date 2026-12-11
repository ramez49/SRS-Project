import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';
import '../../data/models/chat_models.dart';
import '../../state/chat_controller.dart';

/// Route: AppRoutes.allRequests ('/provider/all-requests')
/// Matches Frame-14.png (Pending), Frame-15.png (Accepted), Frame-16.png (Completed).
class AllRequestsScreen extends StatefulWidget {
  const AllRequestsScreen({super.key});

  @override
  State<AllRequestsScreen> createState() => _AllRequestsScreenState();
}

class _AllRequestsScreenState extends State<AllRequestsScreen> {
  int _tab = 0; // 0 = Pending, 1 = Accepted, 2 = Completed

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 6, 16, 12),
                child: Row(
                  children: <Widget>[
                    const San3aBackButton(),
                    Expanded(
                      child: Text(
                        AppL10n.tr('All Requests'),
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: <Widget>[
                    _AllReqTab(
                      label: _tab == 0
                          ? AppL10n.pick('Pending (6)', 'قيد الانتظار (6)')
                          : AppL10n.tr('Pending'),
                      active: _tab == 0,
                      onTap: () => setState(() => _tab = 0),
                    ),
                    const SizedBox(width: 8),
                    _AllReqTab(
                      label: _tab == 1
                          ? AppL10n.pick('Accepted (2)', 'مقبول (2)')
                          : AppL10n.pick('Accepted', 'مقبول'),
                      active: _tab == 1,
                      onTap: () => setState(() => _tab = 1),
                    ),
                    const SizedBox(width: 8),
                    _AllReqTab(
                      label: _tab == 2
                          ? AppL10n.pick('Completed (4)', 'مكتمل (4)')
                          : AppL10n.tr('Completed'),
                      active: _tab == 2,
                      onTap: () => setState(() => _tab = 2),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                  children: <Widget>[
                    if (_tab == 0) ...<Widget>[
                      _PendingCard(
                        initial: 'Y',
                        name: AppL10n.pick('Youssef Mahmoud', 'يوسف محمود'),
                        location: AppL10n.pick(
                          'El-Mahmoudeya (2 km away)',
                          'المحمودية (يبعد 2 كم)',
                        ),
                        quote: AppL10n.pick(
                          '"Power outlet is sparking, need urgent fix."',
                          '"مقبس الكهرباء يخرج شراراً، أحتاج إلى إصلاح عاجل."',
                        ),
                        urgent: true,
                        onAccept: () => Navigator.of(context)
                            .pushNamed(AppRoutes.activeJob),
                      ),
                      const SizedBox(height: 14),
                      _PendingCard(
                        initial: 'A',
                        name: AppL10n.pick('Ahmed Ali', 'أحمد علي'),
                        location: AppL10n.pick(
                          'Damanhour (15 km away)',
                          'دمنهور (يبعد 15 كم)',
                        ),
                        quote: AppL10n.pick(
                          '"Need installation for 2 new ceiling fans."',
                          '"أحتاج لتركيب مروحتي سقف جديدتين."',
                        ),
                        timeAgo: AppL10n.pick('10 mins ago', 'منذ 10 دقائق'),
                        onAccept: () => Navigator.of(context)
                            .pushNamed(AppRoutes.activeJob),
                      ),
                      const SizedBox(height: 14),
                      _PendingCard(
                        initial: 'S',
                        name: AppL10n.pick('Sara Tarek', 'سارة طارق'),
                        location: AppL10n.pick(
                          'Kafr El Dawwar (20 km away)',
                          'كفر الدوار (يبعد 20 كم)',
                        ),
                        quote: AppL10n.pick(
                          '"Kitchen lights are flickering continuously."',
                          '"إضاءة المطبخ تومض باستمرار."',
                        ),
                        timeAgo: AppL10n.pick('1 hour ago', 'منذ ساعة'),
                        onAccept: () => Navigator.of(context)
                            .pushNamed(AppRoutes.activeJob),
                      ),
                    ] else if (_tab == 1) ...<Widget>[
                      _AcceptedInProgressCard(
                        onCall: () => Navigator.of(context).pushNamed(
                          AppRoutes.voiceCall,
                          arguments: <String, Object?>{
                            'name': 'Youssef Mahmoud',
                            'isProvider': true,
                          },
                        ),
                        onNavigate: () => Navigator.of(context)
                            .pushNamed(AppRoutes.providerNavigation),
                      ),
                      const SizedBox(height: 14),
                      _AcceptedScheduledCard(
                        onChat: () {
                          final ChatThread t =
                              ChatController.instance.openOrCreateThread(
                            technicianId: 'c_ahmed',
                            technicianName: 'Ahmed Ali',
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
                        onDone: () => Navigator.of(context).pushNamed(
                          AppRoutes.invoiceSummary,
                          arguments: <String, Object?>{
                            'client': 'Ahmed Ali',
                            'service': 'Ceiling Fan Installation',
                            'price': '200 EGP',
                            'showBackToHome': true,
                          },
                        ),
                      ),
                    ] else ...<Widget>[
                      _CompletedJobCard(
                        initial: 'S',
                        name: AppL10n.pick('Sara Tarek', 'سارة طارق'),
                        amount: AppL10n.pick('+250 EGP', '+250 ج.م'),
                        meta: AppL10n.pick(
                          'Oct 4, 2026 • Kafr El Dawwar',
                          '4 أكتوبر 2026 • كفر الدوار',
                        ),
                        rating: '5.0',
                      ),
                      const SizedBox(height: 14),
                      _CompletedJobCard(
                        initial: 'K',
                        name: AppL10n.pick('Khaled Omar', 'خالد عمر'),
                        amount: AppL10n.pick('+150 EGP', '+150 ج.م'),
                        meta: AppL10n.pick(
                          'Oct 2, 2026 • Abu Hummad',
                          '2 أكتوبر 2026 • أبو حماد',
                        ),
                        rating: '4.5',
                      ),
                      const SizedBox(height: 14),
                      _CompletedJobCard(
                        initial: 'N',
                        name: AppL10n.pick('Nourhan Sayed', 'نورهان سيد'),
                        amount: AppL10n.pick('+300 EGP', '+300 ج.م'),
                        meta: AppL10n.pick(
                          'Sep 28, 2026 • Damanhour',
                          '28 سبتمبر 2026 • دمنهور',
                        ),
                        rating: '5.0',
                      ),
                    ],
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

class _AllReqTab extends StatelessWidget {
  const _AllReqTab({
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? const Color(0xFF052E20) : AppColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _PendingCard extends StatelessWidget {
  const _PendingCard({
    required this.initial,
    required this.name,
    required this.location,
    required this.quote,
    this.urgent = false,
    this.timeAgo,
    required this.onAccept,
  });

  final String initial;
  final String name;
  final String location;
  final String quote;
  final bool urgent;
  final String? timeAgo;
  final VoidCallback onAccept;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF06291D),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: urgent ? const Color(0xFFEF4444) : AppColors.emeraldBorder,
          width: urgent ? 1.8 : 1.0,
        ),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFF0F4C37),
                child: Text(
                  initial,
                  style: const TextStyle(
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
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      location,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
              if (urgent)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7F1D1D),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Urgent',
                    style: TextStyle(
                      color: Color(0xFFFCA5A5),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else if (timeAgo != null)
                Text(
                  timeAgo!,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 12,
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
              quote,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: SizedBox(
                  height: 42,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.declineNavy,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Decline'),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 42,
                  child: ElevatedButton(
                    onPressed: onAccept,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: const Color(0xFF052E20),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Accept',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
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

class _AcceptedInProgressCard extends StatelessWidget {
  const _AcceptedInProgressCard({
    required this.onCall,
    required this.onNavigate,
  });

  final VoidCallback onCall;
  final VoidCallback onNavigate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF06291D),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF3B82F6), width: 1.8),
      ),
      child: Column(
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
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Youssef Mahmoud',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'El-Mahmoudeya (2 km away)',
                      style: TextStyle(color: Colors.white70, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E3A8A),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'In Progress',
                  style: TextStyle(
                    color: Color(0xFF93C5FD),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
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
            child: const Text(
              '"Power outlet is sparking, need urgent fix."',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: SizedBox(
                  height: 42,
                  child: ElevatedButton.icon(
                    onPressed: onCall,
                    icon: const Icon(Icons.phone_rounded, size: 17),
                    label: const Text('Call Client'),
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
                  height: 42,
                  child: ElevatedButton.icon(
                    onPressed: onNavigate,
                    icon: const Icon(Icons.navigation_rounded, size: 17),
                    label: const Text('Navigation'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B82F6),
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
    );
  }
}

class _AcceptedScheduledCard extends StatelessWidget {
  const _AcceptedScheduledCard({
    required this.onChat,
    required this.onDone,
  });

  final VoidCallback onChat;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF06291D),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.emeraldBorder),
      ),
      child: Column(
        children: <Widget>[
          const Row(
            children: <Widget>[
              CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFF0F4C37),
                child: Text(
                  'A',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Ahmed Ali',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Damanhour (15 km away)',
                      style: TextStyle(color: Colors.white70, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              Text(
                'Tom, 10:00 AM',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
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
            child: const Text(
              '"Need installation for 2 new ceiling fans."',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: SizedBox(
                  height: 42,
                  child: ElevatedButton.icon(
                    onPressed: onChat,
                    icon: const Icon(Icons.chat_bubble_rounded, size: 17),
                    label: const Text('Chat'),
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
                  height: 42,
                  child: ElevatedButton(
                    onPressed: onDone,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: const Color(0xFF052E20),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Mark as Done',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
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

class _CompletedJobCard extends StatelessWidget {
  const _CompletedJobCard({
    required this.initial,
    required this.name,
    required this.amount,
    required this.meta,
    required this.rating,
  });

  final String initial;
  final String name;
  final String amount;
  final String meta;
  final String rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF06291D),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.emeraldBorder),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFF0F4C37),
                child: Text(
                  initial,
                  style: const TextStyle(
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
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      meta,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.65),
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    amount,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '★ $rating',
                    style: const TextStyle(
                      color: AppColors.star,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => Navigator.of(context).pushNamed(
              AppRoutes.invoiceSummary,
              arguments: <String, Object?>{
                'client': name,
                'price': amount.replaceFirst('+', ''),
                'showBackToHome': false,
              },
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.description_rounded, color: Colors.white70, size: 17),
                SizedBox(width: 6),
                Text(
                  'View Receipt',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
