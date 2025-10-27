import 'package:flutter/foundation.dart'; // Import for debugPrint
import '../../domain/entities/task.dart';
import '../../domain/repositories/tasks_repository.dart';
import '../datasources/tasks_local_datasource.dart'; // Changed from remote
import '../models/task_model.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TasksLocalDataSource _localDataSource; // Changed from remote

  TasksRepositoryImpl(this._localDataSource); // Changed from remote

  @override
  Future<Task> createTask(Task task) async {
    final taskModel = await _localDataSource.createTask(
      TaskModel(
        title: task.title,
        description: task.description,
        completed: task.completed,
      ),
    );
    return Task(
      id: taskModel.id,
      title: taskModel.title,
      description: taskModel.description,
      completed: taskModel.completed,
    );
  }

  @override
  Future<Task> getTaskDetails(int taskId) async {
    final taskModel = await _localDataSource.getTaskDetails(taskId);
    return Task(
      id: taskModel.id,
      title: taskModel.title,
      description: taskModel.description,
      completed: taskModel.completed,
    );
  }

  @override
  Future<List<Task>> getAllTasks() async {
    final taskModels = await _localDataSource.getAllTasks();

    debugPrint('TasksRepositoryImpl: Received taskModels: $taskModels');

    return taskModels
        .map(
          (taskModel) => Task(
            id: taskModel.id,

            title: taskModel.title,

            description: taskModel.description,

            completed: taskModel.completed,
          ),
        )
        .toList();
  }

  @override
  Future<void> deleteTask(int taskId) async {
    await _localDataSource.deleteTask(taskId);
  }

  @override
  Future<Task> editTask(Task task) async {
    final taskModel = await _localDataSource.editTask(
      TaskModel(
        id: task.id,
        title: task.title,
        description: task.description,
        completed: task.completed,
      ),
    );
    return Task(
      id: taskModel.id,
      title: taskModel.title,
      description: task.description,
      completed: task.completed,
    );
  }
}
