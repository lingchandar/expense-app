import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'core/database/hive_boxes.dart';
import 'core/database/local_database.dart';
import 'core/services/sync_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveBoxes.init();
  await LocalDatabase.instance.database; // opens/creates the SQLite DB

  SyncService.instance.startAutoSync();

  runApp(const ProviderScope(child: ExpenseManagerApp()));
}
