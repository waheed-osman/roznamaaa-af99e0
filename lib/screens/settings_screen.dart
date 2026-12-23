import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/roznama_provider.dart';
import '../core/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RoznamaProvider>();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.info, color: AppColors.deepTeal500),
                    SizedBox(width: 8),
                    Text(
                      'عن تطبيق روزنامة (Roznamaaa)',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.deepTeal500),
                    ),
                  ],
                ),
                const Divider(height: 20),
                const Text(
                  'تطبيق إسلامي وعربي منظم يعرض التقويم الهجري والميلادي بدقة، مع مواقيت الصلاة والأذان، وإدارة الملاحظات والخواطر اليومية بكل سلاسة وتصميم مريح.',
                  style: TextStyle(height: 1.5, fontSize: 14),
                ),
                const SizedBox(height: 12),
                const Text(
                  'الإصدار: 1.0.0+1 (النسخة العربية الأصلية)',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.location_city, color: AppColors.deepTeal500),
                title: const Text('المدينة الافتراضية'),
                subtitle: Text(provider.cityName),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  _showCityEdit(context, provider);
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.notifications_active, color: AppColors.callAnswer),
                title: const Text('تفعيل تنبيهات الصلاة والأذان'),
                trailing: Switch(
                  value: provider.adhanNotificationActive,
                  activeColor: AppColors.callAnswer,
                  onChanged: (val) {
                    provider.toggleAdhanGlobal(val);
                  },
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.cleaning_services, color: AppColors.errorLight),
                title: const Text('حذف جميع الملاحظات'),
                onTap: () {
                  _confirmClearNotes(context, provider);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showCityEdit(BuildContext context, RoznamaProvider provider) {
    final controller = TextEditingController(text: provider.cityName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تعديل المدينة'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'اسم المدينة والبلد'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.deepTeal500),
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                provider.updateCity(controller.text.trim());
                Navigator.pop(ctx);
              }
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void _confirmClearNotes(BuildContext context, RoznamaProvider provider) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: const Text('هل أنت متأكد من حذف كافة الملاحظات والخواطر المحفوظة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.errorLight),
            onPressed: () {
              while (provider.notes.isNotEmpty) {
                provider.deleteNote(provider.notes.first.id);
              }
              Navigator.pop(ctx);
            },
            child: const Text('حذف الكل'),
          ),
        ],
      ),
    );
  }
}
