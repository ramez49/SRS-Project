import 'package:flutter/material.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';
import '../../data/models/service_item.dart';
import '../../state/bookings_controller.dart';

/// Route: AppRoutes.createRequest ('/request/create')
/// "Booking Details" matching Frame 10.png.
class CreateRequestScreen extends StatefulWidget {
  const CreateRequestScreen({
    super.key,
    this.initialService,
    this.initialProvider,
    this.initialFee = 250,
  });

  final HomeService? initialService;
  final String? initialProvider;
  final int initialFee;

  @override
  State<CreateRequestScreen> createState() => _CreateRequestScreenState();
}

class _CreateRequestScreenState extends State<CreateRequestScreen> {
  final TextEditingController _details = TextEditingController();
  String _location = 'Itay Al Barud, Station St';
  int _selectedDateIdx = 0;
  int _selectedTimeIdx = 1;
  late int _fee = widget.initialFee;

  static const List<MapEntry<String, String>> _dates =
      <MapEntry<String, String>>[
    MapEntry<String, String>('Today', '26'),
    MapEntry<String, String>('Tom', '27'),
    MapEntry<String, String>('Sun', '28'),
  ];

  static const List<String> _times = <String>[
    '10:00 AM',
    '01:00 PM',
    '04:30 PM',
  ];

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  Future<void> _changeLocation() async {
    final Object? picked = await Navigator.of(context).pushNamed(
      AppRoutes.myLocation,
      arguments: _location,
    );
    if (picked is String && picked.trim().isNotEmpty && mounted) {
      setState(() => _location = picked.trim());
    }
  }

  Future<void> _editBudget() async {
    final Object? updated = await Navigator.of(context).pushNamed(
      AppRoutes.setBudget,
      arguments: <String, Object?>{
        'serviceName': widget.initialService?.name ?? 'Electrical Repair',
        'budget': _fee,
      },
    );
    if (updated is int && mounted) {
      setState(() => _fee = updated);
    }
  }

  void _confirmBooking() {
    final String provider = widget.initialProvider ?? 'Mahmoud';
    final HomeService service = widget.initialService ??
        BookingsController.instance.services.first;
    BookingsController.instance.createRequest(
      service: service,
      address: _location,
      description: _details.text.trim().isEmpty
          ? 'Requested service visit'
          : _details.text.trim(),
      schedule: '${_dates[_selectedDateIdx].key}, ${_times[_selectedTimeIdx]}',
      provider: provider,
      needsInspection: true,
    );

    Navigator.of(context).pushNamed(
      AppRoutes.bookingConfirmed,
      arguments: provider,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 6, 16, 4),
                child: Row(
                  children: <Widget>[
                    const San3aBackButton(),
                    Expanded(
                      child: Text(
                        AppL10n.tr('Booking Details'),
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
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                  children: <Widget>[
                    Text(
                      AppL10n.tr('Service Location'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: SizedBox(
                        height: 124,
                        width: double.infinity,
                        child: CustomPaint(
                          painter: _MiniMapPainter(),
                          child: const Center(
                            child: Icon(
                              Icons.location_on_rounded,
                              color: AppColors.primary,
                              size: 48,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.location_on_rounded,
                          color: Colors.redAccent,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            AppL10n.isAr &&
                                    _location == 'Itay Al Barud, Station St'
                                ? 'أمس في المحمودية'
                                : _location,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: _changeLocation,
                          child: Text(
                            AppL10n.tr('Change'),
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Text(
                      AppL10n.tr('Select Date'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: List<Widget>.generate(_dates.length, (int i) {
                        final bool active = i == _selectedDateIdx;
                        final MapEntry<String, String> d = _dates[i];
                        final String dateLabel = AppL10n.isAr
                            ? (i == 0
                                ? 'اليوم'
                                : i == 1
                                    ? 'توم'
                                    : 'شمس')
                            : d.key;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedDateIdx = i),
                          child: Container(
                            width: 72,
                            margin: const EdgeInsetsDirectional.only(end: 14),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              color: active ? AppColors.primary : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              children: <Widget>[
                                Text(
                                  dateLabel,
                                  style: TextStyle(
                                    color: active
                                        ? Colors.white
                                        : const Color(0xFF64748B),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  d.value,
                                  style: TextStyle(
                                    color: active
                                        ? Colors.white
                                        : const Color(0xFF0F2A23),
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      AppL10n.tr('Select Time'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: List<Widget>.generate(_times.length, (int i) {
                        final bool active = i == _selectedTimeIdx;
                        final String timeLabel = AppL10n.isAr
                            ? (i == 0
                                ? '10:00 صباحاً'
                                : i == 1
                                    ? '1:00 مساءً'
                                    : '04:30 مساءً')
                            : _times[i];
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedTimeIdx = i),
                            child: Container(
                              margin: EdgeInsetsDirectional.only(
                                end: i < 2 ? 10 : 0,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color:
                                    active ? AppColors.primary : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                timeLabel,
                                style: TextStyle(
                                  color: active
                                      ? Colors.white
                                      : const Color(0xFF0F2A23),
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      AppL10n.pick('Problem Description', 'وصف جيد'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _details,
                      maxLines: 4,
                      style: const TextStyle(color: Color(0xFF0F2A23)),
                      decoration: InputDecoration(
                        hintText: AppL10n.pick(
                          'Type details here...',
                          'اكتب التفاصيل هنا...',
                        ),
                        hintStyle: const TextStyle(
                          color: Color(0xFF94A3B8),
                          fontSize: 14,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.all(16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Bottom Fee Pill + Confirm Booking Button
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 16),
                child: Row(
                  children: <Widget>[
                    GestureDetector(
                      onTap: _editBudget,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              AppL10n.tr('Inspection Fee'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text(
                                  AppL10n.egpAmount(_fee),
                                  style: const TextStyle(
                                    color: Color(0xFF052E20),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.keyboard_arrow_up_rounded,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _confirmBooking,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Text(
                            AppL10n.pick('Confirm Booking', 'تأكيد الطلب'),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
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

class _MiniMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFF3F6F8),
    );
    final Paint road = Paint()
      ..color = Colors.white
      ..strokeWidth = 6;
    canvas.drawLine(
      Offset(size.width * 0.28, 0),
      Offset(size.width * 0.35, size.height),
      road,
    );
    canvas.drawLine(
      Offset(size.width * 0.70, 0),
      Offset(size.width * 0.62, size.height),
      road,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.38),
      Offset(size.width, size.height * 0.62),
      road,
    );
    canvas.drawCircle(
      Offset(size.width * 0.12, size.height * 0.14),
      26,
      Paint()..color = const Color(0xFFD9F7E6),
    );
    canvas.drawCircle(
      Offset(size.width * 0.88, size.height * 0.88),
      28,
      Paint()..color = const Color(0xFFE0ECFF),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
