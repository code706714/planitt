import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:planit/feature/main/addtask.dart'; // تأكد من المسار الصحيح

class MyTasksScreen extends StatefulWidget {
  const MyTasksScreen({super.key});

  @override
  State<MyTasksScreen> createState() => _MyTasksScreenState();
}

class _MyTasksScreenState extends State<MyTasksScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String _selectedFilter = 'All';
  String _searchQuery = '';
  DateTime _selectedDate = DateTime.now();

  final List<String> _filters = ['All', 'In Progress', 'Not Started', 'Completed'];

  List<Widget> _buildWeekDays() {
    final days = ['SUT', 'SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI'];
    final startOfWeek = _selectedDate.subtract(Duration(days: _selectedDate.weekday % 7));
    final dayNumbers = List.generate(7, (i) => startOfWeek.add(Duration(days: i)));

    return List.generate(7, (index) {
      final date = dayNumbers[index];
      final isSelected = date.day == _selectedDate.day &&
          date.month == _selectedDate.month &&
          date.year == _selectedDate.year;

      return GestureDetector(
        onTap: () => setState(() => _selectedDate = date),
        child: Column(
          children: [
            Text(
              days[index],
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 4),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFF6C63FF) : Colors.transparent,
              ),
              child: Center(
                child: Text(
                  '${date.day}',
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final userId = _auth.currentUser?.uid;
    if (userId == null) {
      return const Scaffold(body: Center(child: Text('يرجى تسجيل الدخول')));
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('مهامي', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // شريط البحث
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value.toLowerCase()),
              decoration: InputDecoration(
                hintText: 'ابحث في المهام',
                hintStyle: TextStyle(color: Colors.grey.shade400),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // أيام الأسبوع
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _buildWeekDays(),
            ),
          ),

          const SizedBox(height: 16),

          // الفلاتر
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filters.map((filter) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: _selectedFilter == filter,
                      onSelected: (_) => setState(() => _selectedFilter = filter),
                      backgroundColor: Colors.grey.shade100,
                      selectedColor: const Color(0xFF6C63FF),
                      labelStyle: TextStyle(
                        color: _selectedFilter == filter ? Colors.white : Colors.black,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // قائمة المهام
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _firestore
                  .collection('users')
                  .doc(userId)
                  .collection('tasks')
                  .where('createdAt',
                      isGreaterThanOrEqualTo: Timestamp.fromDate(DateTime(
                          _selectedDate.year, _selectedDate.month, _selectedDate.day)),
                      isLessThan: Timestamp.fromDate(DateTime(
                          _selectedDate.year, _selectedDate.month, _selectedDate.day + 1)))
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('حدث خطأ في تحميل المهام'));
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                var tasks = snapshot.data?.docs ?? [];

                // فلتر البحث
                if (_searchQuery.isNotEmpty) {
                  tasks = tasks.where((doc) {
                    final title = (doc.data() as Map<String, dynamic>)['title']
                            ?.toString()
                            .toLowerCase() ??
                        '';
                    return title.contains(_searchQuery);
                  }).toList();
                }

                // فلتر الحالة
                if (_selectedFilter != 'All') {
                  tasks = tasks.where((doc) {
                    final status =
                        (doc.data() as Map<String, dynamic>)['status'] ?? 'Not Started';
                    return status == _selectedFilter;
                  }).toList();
                }

                if (tasks.isEmpty) {
                  return const Center(
                    child: Text(
                      'لا توجد مهام',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final taskData = tasks[index].data() as Map<String, dynamic>;
                    final taskId = tasks[index].id;

                    final priority = taskData['priority']?.toString() ?? 'Medium';
                    final status = taskData['status']?.toString() ?? 'Not Started';
                    final title = taskData['title']?.toString() ?? 'No Title';
                    final xp = taskData['xp']?.toString() ?? '30 XP';

                    final priorityColors = {
                      'High': Colors.red,
                      'Medium': Colors.orange,
                      'Low': Colors.green,
                    };

                    final statusColors = {
                      'In Progress': Colors.blue,
                      'Not Started': Colors.orange,
                      'Completed': Colors.green,
                    };

                    final priorityColor = priorityColors[priority] ?? Colors.grey;
                    final statusColor = statusColors[status] ?? Colors.grey;

                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TaskDetailsScreen(taskId: taskId),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [Colors.purple.withOpacity(0.05), Colors.white],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Checkbox منفصل لتجنب التعارض
                            GestureDetector(
                              onTap: () async {
                                final newStatus = status == 'Completed' ? 'Not Started' : 'Completed';
                                try {
                                  await _firestore
                                      .collection('users')
                                      .doc(_auth.currentUser!.uid)
                                      .collection('tasks')
                                      .doc(taskId)
                                      .update({'status': newStatus});
                                } catch (e) {
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('فشل تحديث الحالة: $e')),
                                    );
                                  }
                                }
                              },
                              child: Checkbox(
                                value: status == 'Completed',
                                onChanged: null, // معطل لأننا نتحكم يدويًا
                                activeColor: const Color(0xFF6C63FF),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                title,
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: statusColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    status,
                                    style: TextStyle(color: statusColor, fontSize: 12),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: priorityColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    priority,
                                    style: TextStyle(color: priorityColor, fontSize: 12),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  xp,
                                  style: const TextStyle(fontSize: 12, color: Color(0xFF6C63FF)),
                                ),
                                const Icon(Icons.edit, size: 20, color: Colors.grey),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );
        },
        backgroundColor: const Color(0xFF6C63FF),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

// ==================== TaskDetailsScreen ====================

class TaskDetailsScreen extends StatefulWidget {
  final String taskId;

  const TaskDetailsScreen({super.key, required this.taskId});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final _titleController = TextEditingController();
  final _noteController = TextEditingController();
  String _priority = 'Medium';
  bool _repeat = false;
  String _repeatType = 'Daily';
  double _everyValue = 1;
  String _reminder = 'Nothing';

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTaskData();
  }

  Future<void> _loadTaskData() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) {
      Navigator.pop(context);
      return;
    }

    try {
      final taskDoc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('tasks')
          .doc(widget.taskId)
          .get();

      if (taskDoc.exists) {
        final data = taskDoc.data()!;
        _titleController.text = data['title']?.toString() ?? 'No Title';
        _noteController.text = data['note']?.toString() ?? '';
        _priority = data['priority']?.toString() ?? 'Medium';
        _repeat = data['isRepeat'] ?? false;
        _repeatType = data['repeatType']?.toString() ?? 'Daily';
        _everyValue = (data['everyValue'] as num?)?.toDouble() ?? 1.0;
        _reminder = data['reminder']?.toString() ?? 'Nothing';
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('المهمة غير موجودة'), backgroundColor: Colors.red),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ في تحميل المهمة: $e'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _saveChanges() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('tasks')
          .doc(widget.taskId)
          .update({
        'title': _titleController.text.trim(),
        'note': _noteController.text.trim(),
        'priority': _priority,
        'isRepeat': _repeat,
        'repeatType': _repeatType,
        'everyValue': _everyValue,
        'reminder': _reminder,
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حفظ التغييرات!'), backgroundColor: Colors.green),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ في الحفظ: $e'), backgroundColor: Colors.red),
      );
    }
  }

  Future<void> _deleteTask() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('tasks')
          .doc(widget.taskId)
          .delete();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حذف المهمة'), backgroundColor: Colors.green),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ في الحذف: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('تفاصيل المهمة', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: _deleteTask,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('اسم المهمة', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'مراجعة خريطة الدراسات الاجتماعية',
                hintStyle: TextStyle(color: Colors.grey.shade400),
                filled: true,
                fillColor: Colors.grey.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 2),
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Text('إضافة ملاحظة', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            TextField(
              controller: _noteController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'اكتب ملاحظاتك',
                hintStyle: TextStyle(color: Colors.grey.shade400),
                filled: true,
                fillColor: Colors.grey.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),

            // يمكنك إضافة باقي العناصر (Priority, Repeat, Reminder) من الكود السابق هنا

            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  'حفظ التغييرات',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}