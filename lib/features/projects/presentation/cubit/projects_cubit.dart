import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/projects_repository.dart';
import 'projects_state.dart';

class ProjectsCubit extends Cubit<ProjectsState> {
  final ProjectsRepository _projectsRepository;

  ProjectsCubit({required ProjectsRepository projectsRepository})
    : _projectsRepository = projectsRepository,
      super(ProjectsInitial());

  Future<void> loadProjects(String userId) async {
    try {
      emit(ProjectsLoading());
      final projects = await _projectsRepository.getProjects(userId);
      emit(ProjectsLoaded(projects));
    } catch (e) {
      emit(ProjectsError(e.toString()));
    }
  }

  Future<void> createProject(ProjectEntity project) async {
    try {
      emit(ProjectsLoading());
      final createdProject = await _projectsRepository.createProject(project);
      final currentState = state;
      if (currentState is ProjectsLoaded) {
        final updatedProjects = [...currentState.projects, createdProject];
        emit(ProjectsLoaded(updatedProjects));
      } else {
        // Si no hay proyectos cargados, emitir solo el proyecto creado
        emit(ProjectsLoaded([createdProject]));
      }
    } catch (e) {
      emit(ProjectsError(e.toString()));
    }
  }

  Future<void> updateProject(ProjectEntity project) async {
    try {
      final currentState = state;
      if (currentState is ProjectsLoaded) {
        // Actualizar el proyecto en el repositorio
        final updatedProject = await _projectsRepository.updateProject(project);
        
        // Actualizar la lista de proyectos manteniendo todos los proyectos
        final updatedProjects = currentState.projects.map((p) {
          return p.id == updatedProject.id ? updatedProject : p;
        }).toList();
        
        emit(ProjectsLoaded(updatedProjects));
      } else {
        // Si no hay proyectos cargados, solo actualizar en el repositorio
        await _projectsRepository.updateProject(project);
        // Recargar todos los proyectos
        await loadProjects(project.userId);
      }
    } catch (e) {
      emit(ProjectsError(e.toString()));
    }
  }

  Future<void> deleteProject(String projectId) async {
    try {
      final currentState = state;
      if (currentState is ProjectsLoaded) {
        // Filtrar el proyecto a eliminar de la lista actual
        final updatedProjects =
            currentState.projects
                .where((project) => project.id != projectId)
                .toList();

        // Eliminar del repositorio
        await _projectsRepository.deleteProject(projectId);

        // Emitir la lista actualizada
        emit(ProjectsLoaded(updatedProjects));
      } else {
        // Si no hay proyectos cargados, solo eliminar del repositorio
        await _projectsRepository.deleteProject(projectId);
        // Emitir estado inicial para que la UI sepa que debe recargar
        emit(ProjectsInitial());
      }
    } catch (e) {
      emit(ProjectsError(e.toString()));
    }
  }

  Future<void> loadTasksByProject(String projectId) async {
    try {
      emit(TasksLoading());
      final tasks = await _projectsRepository.getTasksByProject(projectId);
      emit(TasksLoaded(tasks));
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }

  Future<void> createTask(TaskEntity task) async {
    try {
      final currentState = state;
      if (currentState is TasksLoaded) {
        // Crear la tarea en el repositorio
        final createdTask = await _projectsRepository.createTask(task);

        // Agregar la nueva tarea a la lista existente
        final updatedTasks = [...currentState.tasks, createdTask];
        emit(TasksLoaded(updatedTasks));
      } else {
        // Si no hay tareas cargadas, crear la tarea y recargar todas
        await _projectsRepository.createTask(task);
        await loadTasksByProject(task.projectId);
      }

      // También actualizar el estado de los proyectos si están cargados
      await _updateProjectsState();
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }

  Future<void> updateTask(TaskEntity task) async {
    try {
      final currentState = state;
      if (currentState is TasksLoaded) {
        // Actualizar la tarea en el repositorio
        final updatedTask = await _projectsRepository.updateTask(task);
        // Actualizar la lista de tareas manteniendo todas las tareas
        final updatedTasks =
            currentState.tasks.map((t) {
              return t.id == updatedTask.id ? updatedTask : t;
            }).toList();
        emit(TasksLoaded(updatedTasks));
        // También actualizar el estado de los proyectos si están cargados
        await _updateProjectsState();
      } else {
        // Si no hay tareas cargadas, solo actualizar en el repositorio
        await _projectsRepository.updateTask(task);
        // Recargar todas las tareas del proyecto
        await loadTasksByProject(task.projectId);
      }
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      final currentState = state;

      if (currentState is TasksLoaded) {
        // Eliminar la tarea del repositorio
        await _projectsRepository.deleteTask(taskId);

        // Filtrar la tarea eliminada de la lista actual
        final updatedTasks =
            currentState.tasks.where((task) => task.id != taskId).toList();
        emit(TasksLoaded(updatedTasks));

        // NO actualizar el estado de los proyectos inmediatamente
        // await _updateProjectsState();
      } else {
        // Si no hay tareas cargadas, solo eliminar del repositorio
        await _projectsRepository.deleteTask(taskId);
      }
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }

  void clearError() {
    final currentState = state;
    if (currentState is ProjectsError) {
      emit(ProjectsInitial());
    } else if (currentState is TasksError) {
      emit(TasksInitial());
    }
  }

  /// Actualiza el estado de los proyectos si están cargados
  Future<void> _updateProjectsState() async {
    final currentState = state;
    if (currentState is ProjectsLoaded) {
      // Recargar todos los proyectos para obtener las estadísticas actualizadas
      // Usar el userId del primer proyecto como referencia
      if (currentState.projects.isNotEmpty) {
        final userId = currentState.projects.first.userId;
        final projects = await _projectsRepository.getProjects(userId);
        emit(ProjectsLoaded(projects));
      }
    }
  }

  /// Obtiene las estadísticas del usuario
  Future<Map<String, dynamic>> getUserStats(String userId) async {
    return await _projectsRepository.getUserStats(userId);
  }
}
