import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/app.dart';
import 'core/di/injection_container.dart' as di;
import 'data/sources/local/todo_local_datasource.dart';
import 'domain/entities/todo.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register Hive adapters
  Hive.registerAdapter(TodoAdapter());

  // Initialize dependency injection
  await di.init();

  // Initialize local datasource
  final localDatasource =
      di.sl<TodoLocalDatasource>() as TodoLocalDatasourceImpl;
  await localDatasource.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(final BuildContext context) => const App();
}
