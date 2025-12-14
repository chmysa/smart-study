import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';

class TaskService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String get userId => _auth.currentUser!.uid;

  CollectionReference get _taskRef =>
      _db.collection('users').doc(userId).collection('tasks');

  Future<void> addTask(
      String title, DateTime date, int priority) async {
    await _taskRef.add({
      'title': title,
      'dueDate': Timestamp.fromDate(date),
      'priority': priority,
      'completed': false,
    });
  }

  Stream<List<Task>> getTasks() {
    return _taskRef
        .orderBy('dueDate')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((e) => Task.fromDoc(e)).toList());
  }

  Future<void> toggleTask(Task task) async {
    await _taskRef.doc(task.id).update({
      'completed': !task.completed,
    });
  }

  Future<void> deleteTask(String id) async {
    await _taskRef.doc(id).delete();
  }

  Task? getSuggestedTask(List<Task> tasks) {
    final pending = tasks.where((t) => !t.completed).toList();
    if (pending.isEmpty) return null;

    pending.sort((a, b) {
      if (a.dueDate != b.dueDate) {
        return a.dueDate.compareTo(b.dueDate);
      }
      return b.priority.compareTo(a.priority);
    });

    return pending.first;
  }
}
