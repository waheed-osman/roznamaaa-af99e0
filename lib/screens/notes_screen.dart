import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/roznama_provider.dart';
import '../core/app_colors.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RoznamaProvider>();
    final notes = provider.notes;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: notes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.note_alt_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('لا توجد ملاحظات مسجلة حالياً', style: TextStyle(color: Colors.grey, fontSize: 16)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                note.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            if (note.isImportant)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.errorLight.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'هام',
                                  style: TextStyle(color: AppColors.errorLight, fontSize: 11, fontWeight: FontWeight.bold),
                                ),
                              ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                              onPressed: () {
                                provider.deleteNote(note.id);
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          note.content,
                          style: const TextStyle(fontSize: 14, height: 1.4, color: Colors.black87),
                        ),
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            note.dateStr,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.deepTeal500,
        foregroundColor: Colors.white,
        onPressed: () {
          _showAddNoteBottomSheet(context, provider);
        },
        icon: const Icon(Icons.add),
        label: const Text('إضافة ملاحظة'),
      ),
    );
  }

  void _showAddNoteBottomSheet(BuildContext context, RoznamaProvider provider) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    bool isImportant = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setStateModal) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'إضافة مذكرة جديدة في الروزنامة',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepTeal500),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'عنوان المذكرة',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'محتوى المذكرة أو الخواطر...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Checkbox(
                    value: isImportant,
                    activeColor: AppColors.deepTeal500,
                    onChanged: (val) {
                      setStateModal(() {
                        isImportant = val ?? false;
                      });
                    },
                  ),
                  const Text('مذكرة هامة مميزة'),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: AppColors.deepTeal500),
                  onPressed: () {
                    if (titleController.text.trim().isNotEmpty) {
                      provider.addNote(
                        titleController.text.trim(),
                        contentController.text.trim(),
                        isImportant,
                      );
                      Navigator.pop(ctx);
                    }
                  },
                  child: const Text('حفظ المذكرة'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
