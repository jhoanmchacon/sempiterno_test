import 'package:equatable/equatable.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/entities/task_entity.dart';

abstract class ProjectsState extends Equatable {
  const ProjectsState();

  @override
  List<Object?> get props => [];
}

// Project states
class ProjectsInitial extends ProjectsState {}

class ProjectsLoading extends ProjectsState {}

class ProjectsLoaded extends ProjectsState {
  final List<ProjectEntity> projects;

  const ProjectsLoaded(this.projects);

  @override
  List<Object?> get props => [projects];
}

class ProjectsError extends ProjectsState {
  final String message;

  const ProjectsError(this.message);

  @override
  List<Object?> get props => [message];
}

// Task states
class TasksInitial extends ProjectsState {}

class TasksLoading extends ProjectsState {}

class TasksLoaded extends ProjectsState {
  final List<TaskEntity> tasks;

  const TasksLoaded(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

class TasksError extends ProjectsState {
  final String message;

  const TasksError(this.message);

  @override
  List<Object?> get props => [message];
}
