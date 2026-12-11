import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';

/// Route: AppRoutes.invoiceSummary ('/invoice')
/// Matches Frame-35.png (and Frame-26/Invoice with Back to Home).
class InvoiceSummaryScreen extends StatelessWidget {
  const InvoiceSummaryScreen({
    super.key,
    this.clientName = 'Youssef Mahmoud',
    this.serviceName = 'Electrical Repair',
    this.timeTaken = '1h 24m',
    this.basePrice = '250 EGP',
    this.extraPrice = '0 EGP',
    this.totalAmount = '250 EGP',
    this.showBackToHome = false,
  });

  final String clientName;
  final String serviceName;
  final String timeTaken;
  final String basePrice;
  final String extraPrice;
  final String totalAmount;
  final bool showBackToHome;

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
                        'Invoice & Summary',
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
                const SizedBox(height: 20),
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Color(0xFF052E20),
                        size: 28,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Job Completed Successfully!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.emeraldBorder),
                  ),
                  child: Column(
                    children: <Widget>[
                      _InvoiceRow(label: 'Client:', value: clientName, bold: true),
                      const SizedBox(height: 14),
                      _InvoiceRow(
                          label: 'Service:', value: serviceName, bold: true),
                      const SizedBox(height: 14),
                      _InvoiceRow(
                          label: 'Time Taken:', value: timeTaken, bold: true),
                      const SizedBox(height: 16),
                      Divider(
                        color: Colors.white.withValues(alpha: 0.14),
                        height: 1,
                      ),
                      const SizedBox(height: 16),
                      _InvoiceRow(label: 'Base Price:', value: basePrice),
                      const SizedBox(height: 12),
                      _InvoiceRow(
                          label: 'Spare Parts / Extra:', value: extraPrice),
                      const SizedBox(height: 16),
                      Divider(
                        color: Colors.white.withValues(alpha: 0.14),
                        height: 1,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          const Text(
                            'Total Amount',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            totalAmount,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF06281D),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.emeraldBorder),
                  ),
                  child: const Row(
                    children: <Widget>[
                      Icon(
                        Icons.payments_rounded,
                        color: Color(0xFFFDE68A),
                        size: 22,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Payment Collected (Cash)',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        '✓ Paid',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (showBackToHome)
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context)
                          .pushNamedAndRemoveUntil(
                        AppRoutes.providerHome,
                        (Route<dynamic> _) => false,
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
                        'Back to Home',
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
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

class _InvoiceRow extends StatelessWidget {
  const _InvoiceRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.72),
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
