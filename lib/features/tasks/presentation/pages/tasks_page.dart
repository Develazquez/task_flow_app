import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/view_state.dart';
import '../providers/task_provider.dart';

class TasksPage extends StatefulWidget {
  final int? projectId;
  final String? projectName;

  const TasksPage({super.key, this.projectId, this.projectName});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TaskProvider>().loadTasks(projectId: widget.projectId);
    });
  }

  void _showTaskDialog({int? id, String? currentTitle, String? currentDesc, bool currentCompleted = false}) {
    final titleCtrl = TextEditingController(text: currentTitle);
    final descCtrl = TextEditingController(text: currentDesc);

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(id == null ? 'Nueva Tarea' : 'Editar Tarea'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Título'),
              ),
              TextField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: 'Descripción'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                final provider = context.read<TaskProvider>();
                if (id == null) {
                  provider.createTask(titleCtrl.text, descCtrl.text, projectId: widget.projectId);
                } else {
                  provider.updateTask(id, titleCtrl.text, descCtrl.text, currentCompleted, projectId: widget.projectId);
                }
                Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.projectName != null ? 'Tareas de ${widget.projectName}' : 'Todas las Tareas'),
      ),
      body: provider.state == ViewState.loading && provider.tasks.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : provider.state == ViewState.error && provider.tasks.isEmpty
              ? Center(child: Text(provider.errorMessage ?? 'Error'))
              : ListView.builder(
                  itemCount: provider.tasks.length,
                  itemBuilder: (context, index) {
                    final task = provider.tasks[index];
                    return ListTile(
                      leading: Checkbox(
                        value: task.completed,
                        onChanged: (val) {
                          provider.toggleTaskComplete(task.id);
                        },
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.completed ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      subtitle: Text(task.description),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _showTaskDialog(
                              id: task.id,
                              currentTitle: task.title,
                              currentDesc: task.description,
                              currentCompleted: task.completed,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              provider.deleteTask(task.id);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
