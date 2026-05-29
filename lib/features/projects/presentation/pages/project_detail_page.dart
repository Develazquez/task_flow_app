import 'package:flutter/material.dart';

import '../../domain/entities/project_entity.dart';
import '../../../tasks/presentation/pages/tasks_page.dart';

class ProjectDetailPage extends StatelessWidget {
  final ProjectEntity project;

  const ProjectDetailPage({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    // TasksPage debe ser capaz de recibir un projectId
    return TasksPage(projectId: project.id, projectName: project.name);
  }
}
