import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/san3a_background.dart';

/// Wallet tab in ProviderShell — matches Frame-28.png ("My Wallet").
class ProviderWalletScreen extends StatelessWidget {
  const ProviderWalletScreen({super.key});

  static const List<MapEntry<String, String>> _txns =
      <MapEntry<String, String>>[
    MapEntry<String, String>('Job Payment (Youssef M.)', '+250 EGP'),
    MapEntry<String, String>('Job Payment (Ahmed Ali)', '+200 EGP'),
    MapEntry<String, String>('Job Payment (Sara T.)', '+150 EGP'),
    MapEntry<String, String>('Job Payment (Khaled Omar)', '+400 EGP'),
    MapEntry<String, String>('Job Payment (Omar Sayed)', '+180 EGP'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: San3aBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
            children: <Widget>[
              const Center(
                child: Text(
                  'My Wallet',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 36),
                decoration: BoxDecoration(
                  color: AppColors.emeraldCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.emeraldBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Total Balance',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: <Widget>[
                        Text(
                          '2,450',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 40,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'EGP',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Recent Transactions',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              ..._txns.map((MapEntry<String, String> t) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.emeraldCard,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: <Widget>[
                        const CircleAvatar(
                          radius: 19,
                          backgroundColor: Color(0xFF06251B),
                          child: Icon(
                            Icons.receipt_rounded,
                            color: Colors.white70,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                t.key,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Today, 02:30 PM • Cash',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.65),
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          t.value,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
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
      ),
    );
  }
}
