import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_task_manager/features/tasks/presentation/pages/create_task_page.dart';
import 'package:smart_task_manager/features/tasks/presentation/pages/edit_task_page.dart'; // Import EditTaskPage
import 'package:smart_task_manager/features/tasks/presentation/providers/tasks_provider.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

class TasksOverviewPage extends ConsumerStatefulWidget {
  const TasksOverviewPage({super.key});

  @override
  ConsumerState<TasksOverviewPage> createState() => _TasksOverviewPageState();
}

class _TasksOverviewPageState extends ConsumerState<TasksOverviewPage> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasksAsyncValue = ref.watch(tasksProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Manager'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search tasks...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surfaceVariant,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(searchQueryProvider.notifier).state = '';
                        },
                      )
                    : null,
              ),
              onChanged: (query) {
                ref.read(searchQueryProvider.notifier).state = query;
              },
            ),
          ),
        ),
      ),
      body: tasksAsyncValue.when(
        data: (tasks) {
          final filteredTasks = tasks.where((task) {
            final lowerCaseQuery = searchQuery.toLowerCase();
            return task.title.toLowerCase().contains(lowerCaseQuery) ||
                task.description.toLowerCase().contains(lowerCaseQuery);
          }).toList();

          if (filteredTasks.isEmpty) {
            return Center(
              child: Text(
                searchQuery.isEmpty
                    ? 'Your tasks will appear here!'
                    : 'No tasks found for "$searchQuery"!',
              ),
            );
          }
          return ListView.builder(
            itemCount: filteredTasks.length,
            itemBuilder: (context, index) {
              final task = filteredTasks[index];
              return Dismissible(
                key: ValueKey(task.id), // Unique key for Dismissible
                direction:
                    DismissDirection.endToStart, // Swipe from right to left
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) async {
                  if (task.id != null) {
                    await ref
                        .read(tasksProvider.notifier)
                        .deleteTask(task.id!); // Delete task
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Task \'\'${task.title}\'\' dismissed'),
                      ),
                    );
                  }
                },
                child: Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(task.title),
                    subtitle: Text(task.description),
                    leading: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: task.completed,
                          onChanged: (bool? value) async {
                            if (task.id != null && value != null) {
                              final updatedTask = task.copyWith(
                                completed: value,
                              );
                              await ref
                                  .read(tasksProvider.notifier)
                                  .editTask(updatedTask);
                            }
                          },
                        ),
                        if (task.completed) // Conditionally show delete button
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              if (task.id != null) {
                                await ref
                                    .read(tasksProvider.notifier)
                                    .deleteTask(task.id!); // Delete task
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Task \'\'${task.title}\'\' deleted',
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditTaskPage(
                              task: task,
                            ), // Pass the task to EditTaskPage
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateTaskPage()),
          );
          ref.invalidate(tasksProvider);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
