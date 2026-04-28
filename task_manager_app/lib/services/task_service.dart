import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';
import '../models/task_model.dart';

class TaskService {
  Future<void> createTask(String title, String desc) async {
  final user = await ParseUser.currentUser() as ParseUser?;

  final task = TaskModel()
    ..title = title
    ..description = desc
    ..user = user; // ✅ LINK USER

  await task.save();
}
Future<List<TaskModel>> getTasks() async {
  final user = await ParseUser.currentUser() as ParseUser?;

  QueryBuilder<TaskModel> query =
      QueryBuilder<TaskModel>(TaskModel())
        ..whereEqualTo('user', user); // ✅ FILTER

  final response = await query.query();

  if (response.success && response.results != null) {
    return response.results!.cast<TaskModel>();
  }
  return [];
}

  Future<void> deleteTask(TaskModel task) async {
    await task.delete();
  }

  Future<void> updateTask(TaskModel task, String title, String desc) async {
    task.title = title;
    task.description = desc;
    await task.save();
  }
}