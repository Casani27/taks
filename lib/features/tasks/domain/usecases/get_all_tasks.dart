import '../entities/task.dart';
import '../repositories/tasks_repository.dart';

class GetAllTasks {
  final TasksRepository repository;

  GetAllTasks(this.repository);

  Future<List<Task>> call() {
    return repository.getAllTasks();
  }
}
