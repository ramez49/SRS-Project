import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';
import '../../core/widgets/san3a_tech_avatar.dart';
import '../../data/models/booking.dart';
import '../../state/bookings_controller.dart';

/// My Orders tab matching Frame 12.png (Upcoming) and completed.png (Completed).
class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  bool _showCompleted = false;

  @override
  Widget build(BuildContext context) {
    final BookingsController controller = BookingsController.instance;

    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          bottom: false,
          child: ListenableBuilder(
            listenable: controller,
            builder: (BuildContext context, _) {
              final List<Booking> upcoming = controller.bookings
                  .where((Booking b) => !b.isCompleted)
                  .toList();
              final List<Booking> completed = controller.bookings
                  .where((Booking b) => b.isCompleted)
                  .toList();

              return Column(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
                    child: Center(
                      child: Text(
                        AppL10n.tr('My Orders'),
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
                        Expanded(
                          child: _TabPill(
                            label: AppL10n.tr('Upcoming'),
                            active: !_showCompleted,
                            onTap: () =>
                                setState(() => _showCompleted = false),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _TabPill(
                            label: AppL10n.tr('Completed'),
                            active: _showCompleted,
                            onTap: () => setState(() => _showCompleted = true),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Expanded(
                    child: _showCompleted
                        ? _CompletedList(completed: completed)
                        : _UpcomingList(upcoming: upcoming),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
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
        height: 44,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : const Color(0xFF64748B),
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _UpcomingList extends StatelessWidget {
  const _UpcomingList({required this.upcoming});

  final List<Booking> upcoming;

  @override
  Widget build(BuildContext context) {
    final List<Booking> items = upcoming.isNotEmpty
        ? upcoming
        : <Booking>[];

    if (items.isEmpty) {
      return Center(
        child: Text(
          AppL10n.pick('No upcoming orders', 'لا توجد طلبات قادمة'),
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.78),
            fontSize: 15,
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (BuildContext context, int i) {
        final Booking b = items[i];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
                child: Row(
                  children: <Widget>[
                    const San3aTechAvatar(size: 52),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            AppL10n.isAr &&
                                    (b.provider ?? 'Ahmed Hassan') ==
                                        'Ahmed Hassan'
                                ? 'أحمد حسن'
                                : (b.provider ?? 'Ahmed Hassan'),
                            style: const TextStyle(
                              color: Color(0xFF0F2A23),
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${AppL10n.tr(b.service.name)} • ${AppL10n.tr(b.schedule)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF08A),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        AppL10n.tr(b.status),
                        style: const TextStyle(
                          color: Color(0xFFB45309),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xFFE2E8F0)),
              InkWell(
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.bookingDetails,
                  arguments: b,
                ),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: Center(
                    child: Text(
                      AppL10n.tr('View Details'),
                      style: const TextStyle(
                        color: Color(0xFF0284C7),
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CompletedList extends StatelessWidget {
  const _CompletedList({required this.completed});

  final List<Booking> completed;

  @override
  Widget build(BuildContext context) {
    final List<_CompletedMock> rows = completed.isNotEmpty
        ? completed
            .map(
              (Booking b) => _CompletedMock(
                name: b.provider ?? 'Ahmed Hassan',
                role: b.service.name,
                date: b.schedule,
                price: '${b.report?.total ?? b.service.minPrice} EGP',
              ),
            )
            .toList()
        : const <_CompletedMock>[
            _CompletedMock(
              name: 'Ahmed Hassan',
              role: 'Electrician',
              date: '15 jun 2026, 10:00 AM',
              price: '150 EGP',
            ),
            _CompletedMock(
              name: 'Mahmoud Ahmed',
              role: 'Plumber',
              date: '02 Sep 2026, 04:00 PM',
              price: '200 EGP',
            ),
            _CompletedMock(
              name: 'Kareem Sayed',
              role: 'Cleaner',
              date: '21 Oct 2026, 02:30 PM',
              price: '100 EGP',
            ),
          ];

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      itemCount: rows.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (BuildContext context, int i) {
        final _CompletedMock item = rows[i];
        return GestureDetector(
          onTap: () => Navigator.of(context).pushNamed(
            AppRoutes.invoiceSummary,
            arguments: <String, Object?>{
              'client': 'Youssef Mahmoud',
              'service': item.role,
              'price': item.price,
            },
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const San3aTechAvatar(size: 52),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              AppL10n.tr(item.name),
                              style: const TextStyle(
                                color: Color(0xFF0F2A23),
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppL10n.tr(item.role),
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 13.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          AppL10n.tr('Completed'),
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: Color(0xFFE2E8F0)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        item.date,
                        style: const TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        item.price,
                        style: const TextStyle(
                          color: Color(0xFF0F2A23),
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CompletedMock {
  const _CompletedMock({
    required this.name,
    required this.role,
    required this.date,
    required this.price,
  });

  final String name;
  final String role;
  final String date;
  final String price;
}
