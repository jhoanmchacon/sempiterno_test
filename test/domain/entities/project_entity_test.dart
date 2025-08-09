import 'package:flutter_test/flutter_test.dart';
import 'package:sempiterno_test/features/projects/domain/entities/project_entity.dart';

void main() {
  group('ProjectEntity', () {
    test('should create a project with required fields', () {
      // Arrange
      const id = 'test-id';
      const title = 'Test Project';
      const description = 'Test Description';
      const userId = 'user-123';
      final createdAt = DateTime.now();
      final updatedAt = DateTime.now();

      // Act
      final project = ProjectEntity(
        id: id,
        title: title,
        description: description,
        userId: userId,
        status: ProjectStatus.active,
        createdAt: createdAt,
        updatedAt: updatedAt,
        totalTasks: 5,
        completedTasks: 2,
      );

      // Assert
      expect(project.id, equals(id));
      expect(project.title, equals(title));
      expect(project.description, equals(description));
      expect(project.userId, equals(userId));
      expect(project.status, equals(ProjectStatus.active));
      expect(project.createdAt, equals(createdAt));
      expect(project.updatedAt, equals(updatedAt));
      expect(project.totalTasks, equals(5));
      expect(project.completedTasks, equals(2));
    });

    test('should create a project with default values', () {
      // Act
      final project = ProjectEntity(
        title: 'Test Project',
        description: 'Test Description',
        userId: 'user-123',
        createdAt: DateTime.now(),
      );

      // Assert
      expect(project.id, isNull);
      expect(project.title, equals('Test Project'));
      expect(project.description, equals('Test Description'));
      expect(project.userId, equals('user-123'));
      expect(project.status, equals(ProjectStatus.active));
      expect(project.createdAt, isNotNull);
      expect(project.updatedAt, isNull);
      expect(project.totalTasks, equals(0));
      expect(project.completedTasks, equals(0));
    });

    test('should create a copy of project with updated fields', () {
      // Arrange
      final originalProject = ProjectEntity(
        id: 'original-id',
        title: 'Original Title',
        description: 'Original Description',
        userId: 'user-123',
        status: ProjectStatus.active,
        totalTasks: 5,
        completedTasks: 2,
        createdAt: DateTime.now(),
      );

      // Act
      final updatedProject = originalProject.copyWith(
        title: 'Updated Title',
        description: 'Updated Description',
        status: ProjectStatus.completed,
        totalTasks: 10,
        completedTasks: 8,
      );

      // Assert
      expect(updatedProject.id, equals('original-id'));
      expect(updatedProject.title, equals('Updated Title'));
      expect(updatedProject.description, equals('Updated Description'));
      expect(updatedProject.userId, equals('user-123'));
      expect(updatedProject.status, equals(ProjectStatus.completed));
      expect(updatedProject.totalTasks, equals(10));
      expect(updatedProject.completedTasks, equals(8));
      expect(updatedProject.createdAt, equals(originalProject.createdAt));
      expect(updatedProject.updatedAt, isNull);
    });

    test('should calculate progress percentage correctly', () {
      // Arrange
      final project = ProjectEntity(
        title: 'Test Project',
        description: 'Test Description',
        userId: 'user-123',
        totalTasks: 10,
        completedTasks: 5,
        createdAt: DateTime.now(),
      );

      // Act
      final progress = project.progress;

      // Assert
      expect(progress, equals(0.5));
    });

    test('should return 0 progress when no tasks', () {
      // Arrange
      final project = ProjectEntity(
        title: 'Test Project',
        description: 'Test Description',
        userId: 'user-123',
        totalTasks: 0,
        completedTasks: 0,
        createdAt: DateTime.now(),
      );

      // Act
      final progress = project.progress;

      // Assert
      expect(progress, equals(0.0));
    });

    test('should return 100 progress when all tasks completed', () {
      // Arrange
      final project = ProjectEntity(
        title: 'Test Project',
        description: 'Test Description',
        userId: 'user-123',
        totalTasks: 5,
        completedTasks: 5,
        createdAt: DateTime.now(),
      );

      // Act
      final progress = project.progress;

      // Assert
      expect(progress, equals(1.0));
    });

    test('should be equal when all properties are the same', () {
      // Arrange
      final fixedDate = DateTime(2023, 1, 1);
      final project1 = ProjectEntity(
        id: 'test-id',
        title: 'Test Project',
        description: 'Test Description',
        userId: 'user-123',
        status: ProjectStatus.active,
        totalTasks: 5,
        completedTasks: 2,
        createdAt: fixedDate,
      );

      final project2 = ProjectEntity(
        id: 'test-id',
        title: 'Test Project',
        description: 'Test Description',
        userId: 'user-123',
        status: ProjectStatus.active,
        totalTasks: 5,
        completedTasks: 2,
        createdAt: fixedDate,
      );

      // Assert
      expect(project1, equals(project2));
      expect(project1.hashCode, equals(project2.hashCode));
    });

    test('should not be equal when properties are different', () {
      // Arrange
      final project1 = ProjectEntity(
        id: 'test-id-1',
        title: 'Test Project 1',
        description: 'Test Description',
        userId: 'user-123',
        status: ProjectStatus.active,
        createdAt: DateTime.now(),
      );

      final project2 = ProjectEntity(
        id: 'test-id-2',
        title: 'Test Project 2',
        description: 'Test Description',
        userId: 'user-123',
        status: ProjectStatus.active,
        createdAt: DateTime.now(),
      );

      // Assert
      expect(project1, isNot(equals(project2)));
    });

    test('should convert to string correctly', () {
      // Arrange
      final project = ProjectEntity(
        id: 'test-id',
        title: 'Test Project',
        description: 'Test Description',
        userId: 'user-123',
        status: ProjectStatus.active,
        totalTasks: 5,
        completedTasks: 2,
        createdAt: DateTime.now(),
      );

      // Act
      final string = project.toString();

      // Assert
      expect(string, contains('ProjectEntity'));
      expect(string, contains('test-id'));
      expect(string, contains('Test Project'));
      expect(string, contains('active'));
    });
  });
}
