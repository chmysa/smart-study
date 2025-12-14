import 'package:flutter/material.dart';
import '../services/task_service.dart';
import '../models/task_model.dart';
import 'package:lottie/lottie.dart';

class TasksScreen extends StatelessWidget {
  TasksScreen({super.key});

  final TaskService taskService = TaskService();

  void showAddTaskSheet(BuildContext context) {
    final titleController = TextEditingController();
    int priority = 2;
    DateTime selectedDate = DateTime.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Nouvelle tâche",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: "Titre",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: priority,
                items: const [
                  DropdownMenuItem(value: 1, child: Text("Basse")),
                  DropdownMenuItem(value: 2, child: Text("Moyenne")),
                  DropdownMenuItem(value: 3, child: Text("Haute")),
                ],
                onChanged: (value) => priority = value!,
                decoration: InputDecoration(
                  labelText: "Priorité",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue.shade300,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () async {
                    if (titleController.text.isEmpty) return;

                    await taskService.addTask(
                      titleController.text,
                      selectedDate,
                      priority,
                    );

                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Ajouter",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("Mes Tâches"),
        centerTitle: true,
        backgroundColor: Colors.grey.shade50,
        elevation: 0,
        foregroundColor: Colors.black87,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lightBlue.shade300,
        onPressed: () => showAddTaskSheet(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: StreamBuilder<List<Task>>(
        stream: taskService.getTasks(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final tasks = snapshot.data!;
          final suggested = taskService.getSuggestedTask(tasks);

          return Column(
            children: [

              SizedBox(
                height: 180,
                child: Lottie.asset(
                  'assets/Note2.json',
                  fit: BoxFit.contain,
                ),
              ),

              if (suggested != null)
                Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  color: Colors.lightBlue.shade50,
                  elevation: 1.5,
                  child: ListTile(
                    leading: const Icon(Icons.lightbulb, color: Colors.blueAccent),
                    title: const Text(
                      "Tâche suggérée",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(suggested.title),
                  ),
                ),

              Expanded(
                child: ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: tasks.length,
                  itemBuilder: (_, index) {
                    final task = tasks[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 1.5,
                      shadowColor: Colors.grey.shade200,
                      child: CheckboxListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        title: Text(
                          task.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        value: task.completed,
                        onChanged: (_) => taskService.toggleTask(task),
                        secondary: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () => taskService.deleteTask(task.id),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
