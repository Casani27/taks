import '../entities/task.dart';

abstract class TasksRepository {
  Future<Task> createTask(Task task);
  Future<Task> getTaskDetails(int taskId);
  Future<List<Task>> getAllTasks();
  Future<void> deleteTask(int taskId);
  Future<Task> editTask(Task task);
}
