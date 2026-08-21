import 'package:hive_flutter/hive_flutter.dart';

class HiveBoxes {
  const HiveBoxes._();

  static const String workspaceBoxName = 'workspace_box';
  static const String syncQueueBoxName = 'sync_queue_box';
  static const String expenseBoxName = 'expense_box';
  static const String taskBoxName = 'task_box';

  static late Box<dynamic> workspaceBox;
  static late Box<dynamic> syncQueueBox;
  static late Box<dynamic> expenseBox;
  static late Box<dynamic> taskBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    workspaceBox = await Hive.openBox<dynamic>(workspaceBoxName);
    syncQueueBox = await Hive.openBox<dynamic>(syncQueueBoxName);
    expenseBox = await Hive.openBox<dynamic>(expenseBoxName);
    taskBox = await Hive.openBox<dynamic>(taskBoxName);
  }
}
