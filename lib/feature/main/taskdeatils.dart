/*import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class TaskDetailsScreen extends StatefulWidget {
  final String taskId;
  const TaskDetailsScreen({super.key, required this.taskId});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  final titleController = TextEditingController();
  final noteController = TextEditingController();

  bool isRepeat = false;
  String repeatType = 'Weekly';
  String selectedDay = 'TUE';
  String reminder = 'Nothing';

  final uid = FirebaseAuth.instance.currentUser!.uid;
  final firestore = FirebaseFirestore.instance;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadTask();
  }

  Future<void> _loadTask() async {
    final doc = await firestore
        .collection('users')
        .doc(uid)
        .collection('tasks')
        .doc(widget.taskId)
        .get();

    final data = doc.data()!;
    titleController.text = data['title'] ?? '';
    noteController.text = data['note'] ?? '';
    isRepeat = data['isRepeat'] ?? false;
    repeatType = data['repeatType'] ?? 'Weekly';
    selectedDay = data['selectedDay'] ?? 'TUE';
    reminder = data['reminder'] ?? 'Nothing';

    setState(() => loading = false);
  }

  Future<void> _saveTask() async {
    await firestore
        .collection('users')
        .doc(uid)
        .collection('tasks')
        .doc(widget.taskId)
        .update({
      'title': titleController.text.trim(),
      'note': noteController.text.trim(),
      'isRepeat': isRepeat,
      'repeatType': repeatType,
      'selectedDay': selectedDay,
      'reminder': reminder,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF6FB),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            'تفاصيل المهمة',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          leading: const BackButton(color: Colors.black),
          actions: const [
            Icon(Icons.delete, color: Colors.red),
            SizedBox(width: 12),
          ],
        ),
        body: loading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// اسم المهمة
                    const Text('اسم المهمة'),
                    const SizedBox(height: 6),
                    _field(titleController),

                    const SizedBox(height: 16),

                    /// ملاحظة
                    const Text('إضافة ملاحظة'),
                    const SizedBox(height: 6),
                    _field(noteController, max: 4, hint: 'اكتب ملاحظاتك'),

                    const SizedBox(height: 20),

                    /// Repeat Task
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'تكرار المهمة',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Switch(
                          value: isRepeat,
                          activeColor: const Color(0xFF6C63FF),
                          onChanged: (v) => setState(() => isRepeat = v),
                        )
                      ],
                    ),

                    if (isRepeat) ...[
                      const SizedBox(height: 10),

                      /// نوع التكرار
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _repeatBtn('Daily', 'يومي'),
                          _repeatBtn('Weekly', 'أسبوعي'),
                          _repeatBtn('Monthly', 'شهري'),
                        ],
                      ),

                      const SizedBox(height: 14),

                      /// أيام الأسبوع
                      Wrap(
                        spacing: 8,
                        children: [
                          'SUN','MON','TUE','WED','THU','FRI','SAT'
                        ].map((d) => ChoiceChip(
                          label: Text(d),
                          selected: selectedDay == d,
                          selectedColor: const Color(0xFF6C63FF),
                          labelStyle: TextStyle(
                            color: selectedDay == d
                                ? Colors.white
                                : Colors.black,
                          ),
                          onSelected: (_) =>
                              setState(() => selectedDay = d),
                        )).toList(),
                      ),
                    ],

                    const SizedBox(height: 20),

                    /// Reminder
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'التذكير',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        DropdownButton<String>(
                          value: reminder,
                          underline: const SizedBox(),
                          items: [
                            'Nothing',
                            '10 minutes before',
                            '30 minutes before',
                            '1 hour before',
                            '1 day before'
                          ].map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          )).toList(),
                          onChanged: (v) =>
                              setState(() => reminder = v!),
                        )
                      ],
                    ),

                    const SizedBox(height: 30),

                    /// Save
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _saveTask,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C63FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'حفظ التغييراbhت',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _field(TextEditingController c,
      {int max = 1, String hint = ''}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextField(
        controller: c,
        maxLines: max,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _repeatBtn(String value, String text) {
    final selected = repeatType == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => repeatType = value),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFF6C63FF)
                : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: selected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}*/
