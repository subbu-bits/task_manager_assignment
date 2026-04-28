import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class TaskModel extends ParseObject implements ParseCloneable {
  TaskModel() : super('Task');

  TaskModel.clone() : this();

  @override
  clone(Map<String, dynamic> map) => TaskModel.clone()..fromJson(map);

  // ✅ CORRECT mapping
  String get title => get<String>('title') ?? '';
  String get description => get<String>('description') ?? '';

  set title(String value) => set<String>('title', value);
  set description(String value) => set<String>('description', value);
 ParseUser? get user => get<ParseUser>('user');

set user(ParseUser? value) {
  if (value != null) {
    set<ParseUser>('user', value);
  }
}
}