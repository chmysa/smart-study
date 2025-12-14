import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  String id;
  String title;
  DateTime dueDate;
  int priority; 
  bool completed;

  Task({
    required this.id,
    required this.title,
    required this.dueDate,
    required this.priority,
    required this.completed,
  });

  factory Task.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Task(
      id: doc.id,
      title: data['title'],
      dueDate: (data['dueDate'] as Timestamp).toDate(),
      priority: data['priority'],
      completed: data['completed'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'dueDate': Timestamp.fromDate(dueDate),
      'priority': priority,
      'completed': completed,
    };
  }
}
