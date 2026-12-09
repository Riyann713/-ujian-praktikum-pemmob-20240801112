import 'package:flutter/material.dart';
import '../providers/app_provider.dart';
import '../models/task.dart';

class TaskListScreen extends StatelessWidget {
  final AppProvider provider;

  const TaskListScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tasks = provider.filteredTasks;

    return Scaffold(
      appBar: AppBar(
        title: Text(provider.tr('appTitle')),
        actions: [
          IconButton(
            icon: Icon(provider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            tooltip: provider.tr(provider.isDarkMode ? 'lightMode' : 'darkMode'),
            onPressed: () => provider.toggleTheme(),
          ),
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: provider.tr('language'),
            onPressed: () {
              final newLang = provider.languageCode == 'id' ? 'en' : 'id';
              provider.setLanguage(newLang);
            },
          ),
          IconButton(
            icon: const Icon(Icons.insights),
            tooltip: provider.tr('summary'),
            onPressed: () {
              Navigator.pushNamed(context, '/summary');
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: provider.refreshTasks,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: provider.tr('searchHint'),
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    onChanged: (val) => provider.setSearchQuery(val),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterChip(
                          label: Text(provider.tr('all')),
                          selected: provider.filterStatus == 'all',
                          onSelected: (_) => provider.setFilterStatus('all'),
                        ),
                        const SizedBox(width: 8),
                        FilterChip(
                          label: Text(provider.tr('pending')),
                          selected: provider.filterStatus == 'pending',
                          onSelected: (_) => provider.setFilterStatus('pending'),
                        ),
                        const SizedBox(width: 8),
                        FilterChip(
                          label: Text(provider.tr('completed')),
                          selected: provider.filterStatus == 'completed',
                          onSelected: (_) => provider.setFilterStatus('completed'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: provider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : tasks.isEmpty
                      ? Center(
                          child: Text(
                            provider.tr('noTasksYet'),
                            style: theme.textTheme.bodyLarge,
                          ),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.9,
                          ),
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            final task = tasks[index];
                            return _buildTaskGridCard(context, task);
                          },
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, '/add-task');
        },
        icon: const Icon(Icons.add),
        label: Text(provider.tr('addTask')),
      ),
    );
  }

  Widget _buildTaskGridCard(BuildContext context, Task task) {
    final isCompleted = task.completed;
    final cardColor = isCompleted
        ? Colors.green.withValues(alpha: 0.08)
        : Colors.indigo.withValues(alpha: 0.05);

    return Card(
      elevation: 3,
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isCompleted ? Colors.green.shade300 : Colors.indigo.shade200,
          width: 1.5,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.pushNamed(
            context,
            '/task-detail',
            arguments: task,
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isCompleted ? Colors.green.shade600 : Colors.orange.shade800,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      isCompleted
                          ? provider.tr('completed')
                          : provider.tr('pending'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                    onPressed: () => _showDeleteConfirmation(context, task.id),
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Expanded(
                child: Text(
                  task.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                  ),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const SizedBox(height: 4),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 14, color: Colors.grey),
                      const SizedBox(width: 2),
                      Text(
                        '${task.latitude.toStringAsFixed(2)}, ${task.longitude.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                  Checkbox(
                    value: task.completed,
                    activeColor: Colors.green,
                    onChanged: (_) {
                      provider.toggleTaskStatus(task.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(provider.tr('taskUpdatedSuccess')),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, int taskId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(provider.tr('confirmDelete')),
        content: Text(provider.tr('deleteMessage')),
        actions: [
          TextButton(
            child: Text(provider.tr('cancel')),
            onPressed: () => Navigator.pop(ctx),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(provider.tr('delete'), style: const TextStyle(color: Colors.white)),
            onPressed: () {
              Navigator.pop(ctx);
              provider.deleteTask(taskId);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(provider.tr('taskDeletedSuccess'))),
              );
            },
          ),
        ],
      ),
    );
  }
}
