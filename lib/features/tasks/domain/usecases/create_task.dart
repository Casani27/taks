import '../entities/task.dart';
import '../repositories/tasks_repository.dart';

class CreateTask {
  final TasksRepository repository;

  CreateTask(this.repository);

  Future<Task> call(String title, String description) {
    return repository.createTask(Task(title: title, description: description));
  }
}
