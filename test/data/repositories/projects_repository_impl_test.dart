import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:sempiterno_test/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:sempiterno_test/features/projects/domain/entities/project_entity.dart';
import 'package:sempiterno_test/features/projects/domain/entities/task_entity.dart';

// Generate mocks
@GenerateMocks([ProjectsRepositoryImpl])
import 'projects_repository_impl_test.mocks.dart';

void main() {
  group('ProjectsRepositoryImpl', () {
    late ProjectsRepositoryImpl repository;

    setUp(() {
      repository = ProjectsRepositoryImpl();
    });

    group('Projects CRUD Operations', () {
      test('should create a project successfully', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Test Project',
          description: 'Test Description',
          userId: 'user-123',
        );

        // Act
        final result = await repository.createProject(project);

        // Assert
        expect(result, isA<ProjectEntity>());
        expect(result.title, equals('Test Project'));
        expect(result.description, equals('Test Description'));
        expect(result.userId, equals('user-123'));
        expect(result.id, isNotNull);
        expect(result.createdAt, isNotNull);
        expect(result.updatedAt, isNotNull);
      });

      test('should get all projects for a user', () async {
        // Arrange
        final project1 = ProjectEntity(
          title: 'Project 1',
          description: 'Description 1',
          userId: 'user-123',
        );
        final project2 = ProjectEntity(
          title: 'Project 2',
          description: 'Description 2',
          userId: 'user-123',
        );

        await repository.createProject(project1);
        await repository.createProject(project2);

        // Act
        final projects = await repository.getProjectsByUser('user-123');

        // Assert
        expect(projects, isA<List<ProjectEntity>>());
        expect(projects.length, equals(2));
        expect(projects[0].title, equals('Project 1'));
        expect(projects[1].title, equals('Project 2'));
      });

      test('should get project by id', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Test Project',
          description: 'Test Description',
          userId: 'user-123',
        );
        final createdProject = await repository.createProject(project);

        // Act
        final result = await repository.getProjectById(createdProject.id!);

        // Assert
        expect(result, isA<ProjectEntity>());
        expect(result!.title, equals('Test Project'));
        expect(result.description, equals('Test Description'));
        expect(result.userId, equals('user-123'));
      });

      test('should return null when project not found', () async {
        // Act
        final result = await repository.getProjectById('non-existent-id');

        // Assert
        expect(result, isNull);
      });

      test('should update project successfully', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Original Title',
          description: 'Original Description',
          userId: 'user-123',
        );
        final createdProject = await repository.createProject(project);

        final updatedProject = createdProject.copyWith(
          title: 'Updated Title',
          description: 'Updated Description',
          status: ProjectStatus.completed,
        );

        // Act
        final result = await repository.updateProject(updatedProject);

        // Assert
        expect(result, isA<ProjectEntity>());
        expect(result.title, equals('Updated Title'));
        expect(result.description, equals('Updated Description'));
        expect(result.status, equals(ProjectStatus.completed));
        expect(result.id, equals(createdProject.id));
      });

      test('should delete project successfully', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Test Project',
          description: 'Test Description',
          userId: 'user-123',
        );
        final createdProject = await repository.createProject(project);

        // Act
        await repository.deleteProject(createdProject.id!);

        // Assert
        final result = await repository.getProjectById(createdProject.id!);
        expect(result, isNull);
      });

      test('should get user statistics correctly', () async {
        // Arrange
        final project1 = ProjectEntity(
          title: 'Active Project',
          description: 'Description',
          userId: 'user-123',
          status: ProjectStatus.active,
        );
        final project2 = ProjectEntity(
          title: 'Completed Project',
          description: 'Description',
          userId: 'user-123',
          status: ProjectStatus.completed,
        );

        await repository.createProject(project1);
        await repository.createProject(project2);

        // Act
        final stats = await repository.getUserStats('user-123');

        // Assert
        expect(stats, isA<Map<String, dynamic>>());
        expect(stats['totalProjects'], equals(2));
        expect(stats['activeProjects'], equals(1));
        expect(stats['completedProjects'], equals(1));
      });
    });

    group('Tasks CRUD Operations', () {
      test('should create a task successfully', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Test Project',
          description: 'Test Description',
          userId: 'user-123',
        );
        final createdProject = await repository.createProject(project);

        final task = TaskEntity(
          title: 'Test Task',
          description: 'Test Task Description',
          projectId: createdProject.id!,
          userId: 'user-123',
        );

        // Act
        final result = await repository.createTask(task);

        // Assert
        expect(result, isA<TaskEntity>());
        expect(result.title, equals('Test Task'));
        expect(result.description, equals('Test Task Description'));
        expect(result.projectId, equals(createdProject.id));
        expect(result.userId, equals('user-123'));
        expect(result.id, isNotNull);
        expect(result.createdAt, isNotNull);
        expect(result.updatedAt, isNotNull);
      });

      test('should get tasks by project', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Test Project',
          description: 'Test Description',
          userId: 'user-123',
        );
        final createdProject = await repository.createProject(project);

        final task1 = TaskEntity(
          title: 'Task 1',
          description: 'Description 1',
          projectId: createdProject.id!,
          userId: 'user-123',
        );
        final task2 = TaskEntity(
          title: 'Task 2',
          description: 'Description 2',
          projectId: createdProject.id!,
          userId: 'user-123',
        );

        await repository.createTask(task1);
        await repository.createTask(task2);

        // Act
        final tasks = await repository.getTasksByProject(createdProject.id!);

        // Assert
        expect(tasks, isA<List<TaskEntity>>());
        expect(tasks.length, equals(2));
        expect(tasks[0].title, equals('Task 1'));
        expect(tasks[1].title, equals('Task 2'));
      });

      test('should update task successfully', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Test Project',
          description: 'Test Description',
          userId: 'user-123',
        );
        final createdProject = await repository.createProject(project);

        final task = TaskEntity(
          title: 'Original Task',
          description: 'Original Description',
          projectId: createdProject.id!,
          userId: 'user-123',
        );
        final createdTask = await repository.createTask(task);

        final updatedTask = createdTask.copyWith(
          title: 'Updated Task',
          description: 'Updated Description',
          status: TaskStatus.completed,
        );

        // Act
        final result = await repository.updateTask(updatedTask);

        // Assert
        expect(result, isA<TaskEntity>());
        expect(result.title, equals('Updated Task'));
        expect(result.description, equals('Updated Description'));
        expect(result.status, equals(TaskStatus.completed));
        expect(result.id, equals(createdTask.id));
      });

      test('should delete task successfully', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Test Project',
          description: 'Test Description',
          userId: 'user-123',
        );
        final createdProject = await repository.createProject(project);

        final task = TaskEntity(
          title: 'Test Task',
          description: 'Test Description',
          projectId: createdProject.id!,
          userId: 'user-123',
        );
        final createdTask = await repository.createTask(task);

        // Act
        await repository.deleteTask(createdTask.id!);

        // Assert
        final tasks = await repository.getTasksByProject(createdProject.id!);
        expect(tasks.isEmpty, isTrue);
      });

      test('should update project stats when task is created', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Test Project',
          description: 'Test Description',
          userId: 'user-123',
        );
        final createdProject = await repository.createProject(project);

        final task = TaskEntity(
          title: 'Test Task',
          description: 'Test Description',
          projectId: createdProject.id!,
          userId: 'user-123',
        );

        // Act
        await repository.createTask(task);

        // Assert
        final updatedProject = await repository.getProjectById(createdProject.id!);
        expect(updatedProject!.totalTasks, equals(1));
        expect(updatedProject.completedTasks, equals(0));
      });

      test('should update project stats when task is completed', () async {
        // Arrange
        final project = ProjectEntity(
          title: 'Test Project',
          description: 'Test Description',
          userId: 'user-123',
        );
        final createdProject = await repository.createProject(project);

        final task = TaskEntity(
          title: 'Test Task',
          description: 'Test Description',
          projectId: createdProject.id!,
          userId: 'user-123',
        );
        final createdTask = await repository.createTask(task);

        final completedTask = createdTask.copyWith(
          status: TaskStatus.completed,
        );

        // Act
        await repository.updateTask(completedTask);

        // Assert
        final updatedProject = await repository.getProjectById(createdProject.id!);
        expect(updatedProject!.totalTasks, equals(1));
        expect(updatedProject.completedTasks, equals(1));
      });
    });

    group('Error Handling', () {
      test('should handle errors when creating project with invalid data', () async {
        // Arrange
        final invalidProject = ProjectEntity(
          title: '', // Invalid empty title
          description: 'Test Description',
          userId: 'user-123',
        );

        // Act & Assert
        expect(
          () => repository.createProject(invalidProject),
          throwsA(isA<Exception>()),
        );
      });

      test('should handle errors when creating task with invalid project id', () async {
        // Arrange
        final task = TaskEntity(
          title: 'Test Task',
          description: 'Test Description',
          projectId: 'non-existent-project-id',
          userId: 'user-123',
        );

        // Act & Assert
        expect(
          () => repository.createTask(task),
          throwsA(isA<Exception>()),
        );
      });
    });
  });
}
