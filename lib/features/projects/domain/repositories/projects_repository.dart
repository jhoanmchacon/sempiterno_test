import '../entities/project_entity.dart';
import '../entities/task_entity.dart';

abstract class ProjectsRepository {
  // Project operations
  Future<List<ProjectEntity>> getProjects(String userId);
  Future<ProjectEntity?> getProject(String projectId);
  Future<ProjectEntity> createProject(ProjectEntity project);
  Future<ProjectEntity> updateProject(ProjectEntity project);
  Future<void> deleteProject(String projectId);
  
  // Task operations
  Future<List<TaskEntity>> getTasksByProject(String projectId);
  Future<TaskEntity?> getTask(String taskId);
  Future<TaskEntity> createTask(TaskEntity task);
  Future<TaskEntity> updateTask(TaskEntity task);
  Future<void> deleteTask(String taskId);
  
  // Analytics
  Future<Map<String, dynamic>> getProjectStats(String projectId);
  Future<Map<String, dynamic>> getUserStats(String userId);
}
