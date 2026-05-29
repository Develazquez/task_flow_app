import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'injection_container.dart';
import 'app.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/projects/presentation/providers/project_provider.dart';
import 'features/tasks/presentation/providers/task_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => sl<AuthProvider>()),
        ChangeNotifierProvider(create: (_) => sl<ProjectProvider>()),
        ChangeNotifierProvider(create: (_) => sl<TaskProvider>()),
      ],
      child: const TaskFlowApp(),
    ),
  );
}
