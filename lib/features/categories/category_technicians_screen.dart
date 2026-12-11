import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/category_visual_theme.dart';
import '../../core/widgets/san3a_tech_avatar.dart';
import '../../data/models/technician.dart';

/// Category-themed technician list matching Plumbers.png, Electricians.png,
/// Carpenters.png, Painters.png, AC Repair.png, Cleaners.png.
class CategoryTechniciansScreen extends StatefulWidget {
  const CategoryTechniciansScreen({
    super.key,
    required this.categoryId,
  });

  final String categoryId;

  @override
  State<CategoryTechniciansScreen> createState() =>
      _CategoryTechniciansScreenState();
}

class _CategoryTechniciansScreenState extends State<CategoryTechniciansScreen> {
  final TextEditingController _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<_CategoryTechEntry> _buildEntries(CategoryVisualTheme theme) {
    return <_CategoryTechEntry>[
      _CategoryTechEntry(
        tech: Technician(
          id: '${theme.id}_1',
          name: 'Ahmed Hassan',
          profession: theme.singularTitle,
          categoryId: theme.id,
          rating: 4.9,
          reviewCount: 120,
          distanceKm: 1.2,
          inspectionFee: 150,
          isVerified: true,
          completedJobs: 142,
          area: 'El-Mahmoudeya, Beheira',
          isAvailable: true,
          bio: _aboutFor(theme.id),
        ),
        distanceKm: 1.2,
      ),
      _CategoryTechEntry(
        tech: Technician(
          id: '${theme.id}_2',
          name: 'Kareem Sayed',
          profession: theme.singularTitle,
          categoryId: theme.id,
          rating: 4.8,
          reviewCount: 85,
          distanceKm: 3.5,
          inspectionFee: 180,
          isVerified: true,
          completedJobs: 98,
          area: 'Damanhour, Beheira',
          isAvailable: true,
          bio: _aboutFor(theme.id),
        ),
        distanceKm: 3.5,
      ),
      _CategoryTechEntry(
        tech: Technician(
          id: '${theme.id}_3',
          name: 'Tarek Ziad',
          profession: theme.singularTitle,
          categoryId: theme.id,
          rating: 4.7,
          reviewCount: 40,
          distanceKm: 5.0,
          inspectionFee: 200,
          isVerified: true,
          completedJobs: 64,
          area: 'Kafr El Dawwar',
          isAvailable: true,
          bio: _aboutFor(theme.id),
        ),
        distanceKm: 5.0,
      ),
      _CategoryTechEntry(
        tech: Technician(
          id: '${theme.id}_4',
          name: 'Omar Ali',
          profession: theme.singularTitle,
          categoryId: theme.id,
          rating: 4.6,
          reviewCount: 210,
          distanceKm: 8.2,
          inspectionFee: 160,
          isVerified: true,
          completedJobs: 230,
          area: 'Itay Al Barud',
          isAvailable: true,
          bio: _aboutFor(theme.id),
        ),
        distanceKm: 8.2,
      ),
    ];
  }

  String _aboutFor(String id) {
    return switch (id) {
      'plumbing' =>
        'Expert plumber handling everything from emergency leak repairs to complete installations. Guaranteed top-quality work and fast response times.',
      'electrical' =>
        'Expert electrician for all your home needs, from fixing short circuits to installing smart home devices. Fast, safe, and reliable service.',
      'carpentry' =>
        'Expert in furniture assembly, door installations, and wood repairs. Delivering durable and flawless results for your home.',
      'painting' =>
        'Expert painter for all your home decoration needs. Fast, clean work, providing high-quality finishes for both interiors and exteriors.',
      'ac_repair' =>
        'Expert in fast AC repairs, routine maintenance, and installations. Providing reliable cooling solutions and guaranteed satisfaction for your home.',
      _ =>
        'Expert in residential and deep cleaning services. Delivering fast, thorough, and reliable results to keep your home sparkling clean.',
    };
  }

  @override
  Widget build(BuildContext context) {
    final CategoryVisualTheme theme =
        CategoryVisualTheme.fromCategoryId(widget.categoryId);
    final String q = _search.text.trim().toLowerCase();
    final List<_CategoryTechEntry> entries = _buildEntries(theme)
        .where((_CategoryTechEntry e) =>
            q.isEmpty ||
            e.tech.name.toLowerCase().contains(q) ||
            e.tech.area.toLowerCase().contains(q))
        .toList();

    return Scaffold(
      backgroundColor: theme.bodyColor,
      body: Column(
        children: <Widget>[
          CategoryThemedHeader(
            theme: theme,
            title: AppL10n.tr(theme.pluralTitle),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              children: <Widget>[
                TextField(
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                  style: const TextStyle(color: Color(0xFF0F2A23)),
                  decoration: InputDecoration(
                    hintText: AppL10n.pick(
                      'Search by name or location...',
                      'ابحث بالاسم أو الموقع...',
                    ),
                    hintStyle: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 14,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                ...entries.map((_CategoryTechEntry entry) {
                  final Technician t = entry.tech;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: <Widget>[
                          const San3aTechAvatar(size: 58),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  AppL10n.tr(t.name),
                                  style: const TextStyle(
                                    color: Color(0xFF0F2A23),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  AppL10n.isAr
                                      ? '${AppL10n.tr(theme.singularTitle)} • يبعد ${entry.distanceKm.toStringAsFixed(1)} كم'
                                      : '${theme.singularTitle} • ${entry.distanceKm.toStringAsFixed(1)} km away',
                                  style: const TextStyle(
                                    color: Color(0xFF64748B),
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: <Widget>[
                                    const Icon(
                                      Icons.star_rounded,
                                      color: AppColors.star,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      t.rating.toStringAsFixed(1),
                                      style: const TextStyle(
                                        color: Color(0xFFD97706),
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      AppL10n.reviewsCount(t.reviewCount),
                                      style: const TextStyle(
                                        color: Color(0xFF94A3B8),
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () => Navigator.of(context).pushNamed(
                              AppRoutes.technicianDetails,
                              arguments: <String, Object?>{
                                'technician': t,
                                'categoryTheme': theme.id,
                              },
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 11,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              AppL10n.tr('Profile'),
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryTechEntry {
  const _CategoryTechEntry({required this.tech, required this.distanceKm});

  final Technician tech;
  final double distanceKm;
}
