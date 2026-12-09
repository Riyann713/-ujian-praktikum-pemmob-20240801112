import 'package:flutter/material.dart';
import '../providers/app_provider.dart';
import '../models/task.dart';

class TaskDetailScreen extends StatelessWidget {
  final AppProvider provider;

  const TaskDetailScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final taskArg = ModalRoute.of(context)?.settings.arguments as Task?;

    if (taskArg == null) {
      return Scaffold(
        appBar: AppBar(title: Text(provider.tr('taskDetails'))),
        body: const Center(child: Text('Data tugas tidak ditemukan.')),
      );
    }

    final task = provider.tasks.firstWhere(
      (t) => t.id == taskArg.id,
      orElse: () => taskArg,
    );

    final isCompleted = task.completed;

    return Scaffold(
      appBar: AppBar(
        title: Text(provider.tr('taskDetails')),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.redAccent),
            tooltip: provider.tr('delete'),
            onPressed: () {
              provider.deleteTask(task.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(provider.tr('taskDeletedSuccess'))),
              );
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isCompleted ? Colors.green.shade700 : Colors.orange.shade800,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    isCompleted ? Icons.check_circle : Icons.pending_actions,
                    color: Colors.white,
                    size: 36,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        provider.tr('taskStatus'),
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      Text(
                        isCompleted ? provider.tr('completed') : provider.tr('pending'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Judul Tugas Kuliah',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      task.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.pin_drop, color: Colors.indigo),
                        const SizedBox(width: 8),
                        Text(
                          provider.tr('coordinates'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Latitude:'),
                        Text(
                          '${task.latitude}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Longitude:'),
                        Text(
                          '${task.longitude}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  provider.toggleTaskStatus(task.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(provider.tr('taskUpdatedSuccess'))),
                  );
                },
                icon: Icon(isCompleted ? Icons.undo : Icons.check_circle_outline),
                label: Text(
                  '${provider.tr('toggleStatus')}: ${isCompleted ? provider.tr('pending') : provider.tr('completed')}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isCompleted ? Colors.orange.shade800 : Colors.green.shade700,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
