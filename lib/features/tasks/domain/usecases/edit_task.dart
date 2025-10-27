import '../entities/task.dart';
import '../repositories/tasks_repository.dart';

class EditTask {
  final TasksRepository repository;

  EditTask(this.repository);

  Future<Task> call(Task task) {
    return repository.editTask(task);
  }
}
