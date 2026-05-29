import 'package:flutter/foundation.dart';
import '../../../../core/utils/view_state.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/create_task_usecase.dart';
import '../../domain/usecases/update_task_usecase.dart';
import '../../domain/usecases/delete_task_usecase.dart';
import '../../domain/usecases/toggle_task_complete_usecase.dart';

class TaskProvider extends ChangeNotifier {
  final GetTasksUseCase _getTasksUseCase;
  final CreateTaskUseCase _createTaskUseCase;
  final UpdateTaskUseCase _updateTaskUseCase;
  final DeleteTaskUseCase _deleteTaskUseCase;
  final ToggleTaskCompleteUseCase _toggleTaskCompleteUseCase;

  ViewState _state = ViewState.idle;
  String? _errorMessage;
  List<TaskEntity> _tasks = [];

  TaskProvider({
    required GetTasksUseCase getTasksUseCase,
    required CreateTaskUseCase createTaskUseCase,
    required UpdateTaskUseCase updateTaskUseCase,
    required DeleteTaskUseCase deleteTaskUseCase,
    required ToggleTaskCompleteUseCase toggleTaskCompleteUseCase,
  })  : _getTasksUseCase = getTasksUseCase,
        _createTaskUseCase = createTaskUseCase,
        _updateTaskUseCase = updateTaskUseCase,
        _deleteTaskUseCase = deleteTaskUseCase,
        _toggleTaskCompleteUseCase = toggleTaskCompleteUseCase;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  List<TaskEntity> get tasks => _tasks;

  Future<void> loadTasks({int? projectId}) async {
    _setState(ViewState.loading);
    try {
      _tasks = await _getTasksUseCase(projectId: projectId);
      _setState(ViewState.success);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Error inesperado al cargar tareas');
    }
  }

  Future<void> createTask(String title, String description, {int? projectId}) async {
    _setState(ViewState.loading);
    try {
      final newTask = await _createTaskUseCase(title, description, projectId: projectId);
      _tasks.add(newTask);
      _setState(ViewState.success);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Error al crear tarea');
    }
  }

  Future<void> updateTask(int id, String title, String description, bool completed, {int? projectId}) async {
    _setState(ViewState.loading);
    try {
      final updated = await _updateTaskUseCase(id, title, description, completed, projectId: projectId);
      final index = _tasks.indexWhere((t) => t.id == id);
      if (index != -1) {
        _tasks[index] = updated;
      }
      _setState(ViewState.success);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Error al actualizar tarea');
    }
  }

  Future<void> deleteTask(int id) async {
    _setState(ViewState.loading);
    try {
      await _deleteTaskUseCase(id);
      _tasks.removeWhere((t) => t.id == id);
      _setState(ViewState.success);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Error al eliminar tarea');
    }
  }

  Future<void> toggleTaskComplete(int id) async {
    // Optimistic UI update
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = _tasks[index];
      _tasks[index] = task.copyWith(completed: !task.completed);
      notifyListeners();
      try {
        final updated = await _toggleTaskCompleteUseCase(id);
        _tasks[index] = updated;
      } catch (e) {
        // Revert on failure
        _tasks[index] = task;
        _setError('Error al actualizar estado de tarea');
      }
    }
  }

  void _setState(ViewState state) {
    _state = state;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _state = ViewState.error;
    _errorMessage = message;
    notifyListeners();
  }
}
