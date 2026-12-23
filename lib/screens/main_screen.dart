import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/roznama_provider.dart';
import '../core/app_colors.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RoznamaProvider>();
    final day = provider.currentDay;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Top Date Banner Card
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.deepTeal500, Color(0xFF00695C)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepTeal500.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      day.dayNameArabic,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Text(
                    provider.cityName,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Center(
                child: Column(
                  children: [
                    Text(
                      '${day.hijriDay} ${day.hijriMonthName} ${day.hijriYear} هـ',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      day.gregorianDateStr,
                      style: const TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Daily Verse Card
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.menu_book, color: AppColors.deepTeal500),
                    SizedBox(width: 8),
                    Text(
                      'آية اليوم الإيمانية',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.deepTeal500),
                    ),
                  ],
                ),
                const Divider(height: 20),
                Text(
                  '« ${day.dailyVerse} »',
                  style: const TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Historical Event / Roznama Fact
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.history_edu, color: AppColors.callAnswer),
                    SizedBox(width: 8),
                    Text(
                      'في مثل هذا اليوم من التراث والروزنامة',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.callAnswer),
                    ),
                  ],
                ),
                const Divider(height: 20),
                Text(
                  day.historicalEvent,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
