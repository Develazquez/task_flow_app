import 'package:flutter/foundation.dart';
import '../../../../core/utils/view_state.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/usecases/get_projects_usecase.dart';
import '../../domain/usecases/create_project_usecase.dart';
import '../../domain/usecases/update_project_usecase.dart';
import '../../domain/usecases/delete_project_usecase.dart';

class ProjectProvider extends ChangeNotifier {
  final GetProjectsUseCase _getProjectsUseCase;
  final CreateProjectUseCase _createProjectUseCase;
  final UpdateProjectUseCase _updateProjectUseCase;
  final DeleteProjectUseCase _deleteProjectUseCase;

  ViewState _state = ViewState.idle;
  String? _errorMessage;
  List<ProjectEntity> _projects = [];

  ProjectProvider({
    required GetProjectsUseCase getProjectsUseCase,
    required CreateProjectUseCase createProjectUseCase,
    required UpdateProjectUseCase updateProjectUseCase,
    required DeleteProjectUseCase deleteProjectUseCase,
  })  : _getProjectsUseCase = getProjectsUseCase,
        _createProjectUseCase = createProjectUseCase,
        _updateProjectUseCase = updateProjectUseCase,
        _deleteProjectUseCase = deleteProjectUseCase;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  List<ProjectEntity> get projects => _projects;

  Future<void> loadProjects() async {
    _setState(ViewState.loading);
    try {
      _projects = await _getProjectsUseCase();
      _setState(ViewState.success);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Error inesperado al cargar proyectos');
    }
  }

  Future<void> createProject(String name, String? description) async {
    _setState(ViewState.loading);
    try {
      final newProject = await _createProjectUseCase(name, description);
      _projects.add(newProject);
      _setState(ViewState.success);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Error al crear proyecto');
    }
  }

  Future<void> updateProject(int id, String name, String? description) async {
    _setState(ViewState.loading);
    try {
      final updated = await _updateProjectUseCase(id, name, description);
      final index = _projects.indexWhere((p) => p.id == id);
      if (index != -1) {
        _projects[index] = updated;
      }
      _setState(ViewState.success);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Error al actualizar proyecto');
    }
  }

  Future<void> deleteProject(int id) async {
    _setState(ViewState.loading);
    try {
      await _deleteProjectUseCase(id);
      _projects.removeWhere((p) => p.id == id);
      _setState(ViewState.success);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Error al eliminar proyecto');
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
