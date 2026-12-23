import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/roznama_provider.dart';
import '../core/app_colors.dart';

class AdhanScreen extends StatelessWidget {
  const AdhanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RoznamaProvider>();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // City & Global Switch Header
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'تنبيهات الأذان المركزية',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Switch(
                      value: provider.adhanNotificationActive,
                      activeColor: AppColors.callAnswer,
                      onChanged: (val) {
                        provider.toggleAdhanGlobal(val);
                      },
                    ),
                  ],
                ),
                const Divider(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('المدينة الحالية: ${provider.cityName}'),
                    TextButton.icon(
                      onPressed: () {
                        _showCityPickerDialog(context, provider);
                      },
                      icon: const Icon(Icons.location_on, size: 18),
                      label: const Text('تغيير المدينة'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Text(
            'مواقيت الصلوات اليومية',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.deepTeal500),
          ),
        ),

        // Prayer Times List
        ...List.generate(provider.prayers.length, (index) {
          final prayer = provider.prayers[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.deepTeal500.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.access_time_filled, color: AppColors.deepTeal500, size: 22),
              ),
              title: Text(
                prayer.nameArabic,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(prayer.time, style: const TextStyle(fontSize: 15, color: Colors.black87)),
              trailing: Switch(
                value: prayer.isEnabled && provider.adhanNotificationActive,
                activeColor: AppColors.callAnswer,
                onChanged: provider.adhanNotificationActive
                    ? (_) {
                        provider.togglePrayerNotification(index);
                      }
                    : null,
              ),
            ),
          );
        }),
      ],
    );
  }

  void _showCityPickerDialog(BuildContext context, RoznamaProvider provider) {
    final cities = ['القاهرة، مصر', 'الإسكندرية، مصر', 'مكة المكرمة، السعودية', 'الرياض، السعودية', 'القدس، فلسطين', 'دبي، الإمارات', 'عمان، الأردن'];
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('اختر المدينة'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: cities.length,
            itemBuilder: (c, i) => ListTile(
              title: Text(cities[i]),
              onTap: () {
                provider.updateCity(cities[i]);
                Navigator.pop(ctx);
              },
            ),
          ),
        ),
      ),
    );
  }
}
