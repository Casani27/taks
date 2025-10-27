import '../../../../core/network/dio_client.dart';
import '../models/task_model.dart';

class TasksRemoteDataSource {
  final DioClient _dioClient;

  TasksRemoteDataSource(this._dioClient);

  // POST: Create a new task
  Future<TaskModel> createTask(TaskModel task) async {
    final response = await _dioClient.post(
      '/posts', // JSONPlaceholder endpoint
      data: task.toJson(),
    );
    return TaskModel.fromJson(response.data as Map<String, dynamic>);
  }

  // GET: Fetch task details
  Future<TaskModel> getTaskDetails(int taskId) async {
    final response = await _dioClient.get('/posts/$taskId');
    return TaskModel.fromJson(response.data as Map<String, dynamic>);
  }

  // GET: Fetch all tasks
  Future<List<TaskModel>> getAllTasks() async {
    final response = await _dioClient.get('/posts');
    return (response.data as List)
        .map((json) => TaskModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
