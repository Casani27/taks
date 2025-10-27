import '../models/task_model.dart';

class TasksLocalDataSource {
  final List<TaskModel> _tasks = [
    TaskModel(
      id: 1,
      title: 'Buy groceries',
      description: 'Milk, eggs, bread, and fruits',
      completed: false,
    ),
    TaskModel(
      id: 2,
      title: 'Finish project report',
      description: 'Complete the analysis section and conclusions',
      completed: false,
    ),
    TaskModel(
      id: 3,
      title: 'Call mom',
      description: 'Wish her a happy birthday',
      completed: true,
    ),
  ];
  int _nextId = 4; // Start nextId after the predetermined tasks

  Future<TaskModel> createTask(TaskModel task) async {
    final newTask = TaskModel(
      id: _nextId++,
      title: task.title,
      description: task.description,
      completed: task.completed,
    );
    _tasks.add(newTask);
    return newTask;
  }

  Future<List<TaskModel>> getAllTasks() async {
    return Future.value(List.from(_tasks));
  }

  Future<TaskModel> getTaskDetails(int taskId) async {
    return Future.value(_tasks.firstWhere((task) => task.id == taskId));
  }

  Future<void> deleteTask(int taskId) async {
    _tasks.removeWhere((task) => task.id == taskId);
  }

  Future<TaskModel> editTask(TaskModel updatedTask) async {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      return updatedTask;
    } else {
      throw Exception('Task not found');
    }
  }
}
