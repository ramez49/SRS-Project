import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';
import '../../data/models/technician.dart';

/// Route: AppRoutes.reviews ('/reviews') — matches reviews.png.
class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key, this.technician});

  final Technician? technician;

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  int? _starFilter;

  static const List<_ReviewItem> _reviews = <_ReviewItem>[
    _ReviewItem(
      initial: 'A',
      name: 'Karim Saeed',
      date: 'Oct 1, 2026',
      stars: 5,
      comment:
          'Excellent work! Mahmoud was on time and fixed the electrical issue perfectly. Highly recommended.',
    ),
    _ReviewItem(
      initial: 'M',
      name: 'Mona Adel',
      date: 'Sep 28, 2026',
      stars: 5,
      comment:
          'Very professional and polite. Left the place clean after finishing the job.',
    ),
    _ReviewItem(
      initial: 'T',
      name: 'Tarek Yassin',
      date: 'Sep 15, 2026',
      stars: 4,
      comment:
          'Good service, but arrived 15 minutes late. The work quality is solid though.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<_ReviewItem> visible = _starFilter == null
        ? _reviews
        : _reviews.where((_ReviewItem r) => r.stars == _starFilter).toList();
    final double rating = widget.technician?.rating ?? 4.9;
    final int count = widget.technician?.reviewCount ?? 120;

    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 6, 16, 8),
                child: Row(
                  children: <Widget>[
                    const San3aBackButton(),
                    Expanded(
                      child: Text(
                        AppL10n.tr('Reviews'),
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
              Text(
                rating.toStringAsFixed(1),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 44,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(Icons.star_rounded, color: AppColors.star, size: 22),
                  SizedBox(width: 4),
                  Icon(Icons.star_rounded, color: AppColors.star, size: 22),
                  SizedBox(width: 4),
                  Icon(Icons.star_rounded, color: AppColors.star, size: 22),
                  SizedBox(width: 4),
                  Icon(Icons.star_rounded, color: AppColors.star, size: 22),
                  SizedBox(width: 4),
                  Icon(Icons.star_rounded, color: AppColors.star, size: 22),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                AppL10n.pick('Based on $count reviews', 'بناءً على $count تقييمًا'),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.82),
                  fontSize: 13.5,
                ),
              ),
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: <Widget>[
                    _FilterChipBtn(
                      label: AppL10n.pick('All', 'الكل'),
                      selected: _starFilter == null,
                      onTap: () => setState(() => _starFilter = null),
                    ),
                    const SizedBox(width: 10),
                    _FilterChipBtn(
                      label: '★ 5 (105)',
                      selected: _starFilter == 5,
                      onTap: () => setState(() => _starFilter = 5),
                    ),
                    const SizedBox(width: 10),
                    _FilterChipBtn(
                      label: '★ 4 (12)',
                      selected: _starFilter == 4,
                      onTap: () => setState(() => _starFilter = 4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  itemCount: visible.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (BuildContext context, int i) {
                    final _ReviewItem r = visible[i];
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              CircleAvatar(
                                radius: 19,
                                backgroundColor: const Color(0xFFE2E8F0),
                                child: Text(
                                  r.initial,
                                  style: const TextStyle(
                                    color: Color(0xFF475569),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      AppL10n.tr(r.name),
                                      style: const TextStyle(
                                        color: Color(0xFF0F2A23),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      AppL10n.tr(r.date),
                                      style: const TextStyle(
                                        color: Color(0xFF94A3B8),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: r.stars == 5
                                      ? const Color(0xFFFEF9C3)
                                      : const Color(0xFFE0E7FF),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  '★ ${r.stars}',
                                  style: TextStyle(
                                    color: r.stars == 5
                                        ? AppColors.primary
                                        : const Color(0xFF334155),
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            AppL10n.tr(r.comment),
                            style: const TextStyle(
                              color: Color(0xFF475569),
                              fontSize: 13.5,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChipBtn extends StatelessWidget {
  const _FilterChipBtn({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF1F2937),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _ReviewItem {
  const _ReviewItem({
    required this.initial,
    required this.name,
    required this.date,
    required this.stars,
    required this.comment,
  });

  final String initial;
  final String name;
  final String date;
  final int stars;
  final String comment;
}
