import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/projects_repository.dart';

class ProjectsRepositoryImpl implements ProjectsRepository {
  static const String _projectsBoxName = 'projects';
  static const String _tasksBoxName = 'tasks';
  
  Box<ProjectEntity>? _projectsBox;
  Box<TaskEntity>? _tasksBox;

  Future<void> initialize() async {
    if (!Hive.isBoxOpen(_projectsBoxName)) {
      _projectsBox = await Hive.openBox<ProjectEntity>(_projectsBoxName);
    } else {
      _projectsBox = Hive.box<ProjectEntity>(_projectsBoxName);
    }
    
    if (!Hive.isBoxOpen(_tasksBoxName)) {
      _tasksBox = await Hive.openBox<TaskEntity>(_tasksBoxName);
    } else {
      _tasksBox = Hive.box<TaskEntity>(_tasksBoxName);
    }
  }

  @override
  Future<List<ProjectEntity>> getProjects(String userId) async {
    await initialize();
    final projects = _projectsBox!.values
        .where((project) => project.userId == userId)
        .toList();
    return projects;
  }

  @override
  Future<ProjectEntity?> getProject(String projectId) async {
    await initialize();
    try {
      return _projectsBox!.values.firstWhere((project) => project.id == projectId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<ProjectEntity> createProject(ProjectEntity project) async {
    await initialize();
    
    // Generate a temporary ID
    final newProject = project.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
    );
    
    await _projectsBox!.add(newProject);
    return newProject;
  }

  @override
  Future<ProjectEntity> updateProject(ProjectEntity project) async {
    await initialize();
    
    final key = _projectsBox!.keys.firstWhere(
      (key) => _projectsBox!.get(key)?.id == project.id,
      orElse: () => throw Exception('Project not found'),
    );
    
    final updatedProject = project.copyWith(
      updatedAt: DateTime.now(),
    );
    
    await _projectsBox!.put(key, updatedProject);
    return updatedProject;
  }

  @override
  Future<void> deleteProject(String projectId) async {
    await initialize();
    
    final key = _projectsBox!.keys.firstWhere(
      (key) => _projectsBox!.get(key)?.id == projectId,
      orElse: () => throw Exception('Project not found'),
    );
    
    await _projectsBox!.delete(key);
    
    // Also remove associated tasks
    final taskKeys = _tasksBox!.keys.where((key) {
      final task = _tasksBox!.get(key);
      return task?.projectId == projectId;
    }).toList();
    
    for (final taskKey in taskKeys) {
      await _tasksBox!.delete(taskKey);
    }
  }

  @override
  Future<List<TaskEntity>> getTasksByProject(String projectId) async {
    await initialize();
    return _tasksBox!.values
        .where((task) => task.projectId == projectId)
        .toList();
  }

  @override
  Future<TaskEntity?> getTask(String taskId) async {
    await initialize();
    try {
      return _tasksBox!.values.firstWhere((task) => task.id == taskId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<TaskEntity> createTask(TaskEntity task) async {
    await initialize();
    
    final newTask = task.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
    );
    
    await _tasksBox!.add(newTask);
    
    // Actualizar estadísticas del proyecto
    await _updateProjectStats(task.projectId);
    
    return newTask;
  }

  @override
  Future<TaskEntity> updateTask(TaskEntity task) async {
    await initialize();
    
    final key = _tasksBox!.keys.firstWhere(
      (key) => _tasksBox!.get(key)?.id == task.id,
      orElse: () => throw Exception('Task not found'),
    );
    
    final updatedTask = task.copyWith(
      updatedAt: DateTime.now(),
    );
    
    await _tasksBox!.put(key, updatedTask);
    
    // Actualizar estadísticas del proyecto
    await _updateProjectStats(task.projectId);
    
    return updatedTask;
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await initialize();
    
    final key = _tasksBox!.keys.firstWhere(
      (key) => _tasksBox!.get(key)?.id == taskId,
      orElse: () => throw Exception('Task not found'),
    );
    
    final task = _tasksBox!.get(key);
    final projectId = task?.projectId;
    
    await _tasksBox!.delete(key);
    
    // Actualizar estadísticas del proyecto si existe
    if (projectId != null) {
      await _updateProjectStats(projectId);
    }
  }

  @override
  Future<Map<String, dynamic>> getProjectStats(String projectId) async {
    await initialize();
    final projectTasks = _tasksBox!.values
        .where((task) => task.projectId == projectId)
        .toList();
    
    return {
      'totalTasks': projectTasks.length,
      'completedTasks': projectTasks.where((task) => task.isCompleted).length,
      'pendingTasks': projectTasks.where((task) => task.isPending).length,
      'inProgressTasks': projectTasks.where((task) => task.isInProgress).length,
    };
  }

  @override
  Future<Map<String, dynamic>> getUserStats(String userId) async {
    await initialize();
    final userProjects = _projectsBox!.values
        .where((project) => project.userId == userId)
        .toList();
    final userTasks = _tasksBox!.values
        .where((task) => task.userId == userId)
        .toList();
    
    return {
      'totalProjects': userProjects.length,
      'activeProjects': userProjects.where((project) => project.isActive).length,
      'completedProjects': userProjects.where((project) => project.isCompleted).length,
      'totalTasks': userTasks.length,
      'completedTasks': userTasks.where((task) => task.isCompleted).length,
    };
  }

  /// Actualiza las estadísticas de un proyecto basándose en sus tareas
  Future<void> _updateProjectStats(String projectId) async {
    await initialize();
    
    final projectTasks = _tasksBox!.values
        .where((task) => task.projectId == projectId)
        .toList();
    
    final totalTasks = projectTasks.length;
    final completedTasks = projectTasks.where((task) => task.isCompleted).length;
    
    // Encontrar y actualizar el proyecto
    final projectKey = _projectsBox!.keys.firstWhere(
      (key) => _projectsBox!.get(key)?.id == projectId,
      orElse: () => throw Exception('Project not found'),
    );
    
    final project = _projectsBox!.get(projectKey);
    if (project != null) {
      final updatedProject = project.copyWith(
        totalTasks: totalTasks,
        completedTasks: completedTasks,
        updatedAt: DateTime.now(),
      );
      
      await _projectsBox!.put(projectKey, updatedProject);
    }
  }
}
