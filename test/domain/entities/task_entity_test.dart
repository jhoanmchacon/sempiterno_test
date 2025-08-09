import 'package:flutter_test/flutter_test.dart';
import 'package:sempiterno_test/features/projects/domain/entities/task_entity.dart';

void main() {
  group('TaskEntity', () {
    test('should create a task with required fields', () {
      // Arrange
      const id = 'task-id';
      const title = 'Test Task';
      const description = 'Test Task Description';
      const projectId = 'project-123';
      const userId = 'user-123';
      final createdAt = DateTime.now();
      final updatedAt = DateTime.now();
      final dueDate = DateTime.now().add(const Duration(days: 7));

      // Act
      final task = TaskEntity(
        id: id,
        title: title,
        description: description,
        projectId: projectId,
        userId: userId,
        priority: TaskPriority.high,
        status: TaskStatus.pending,
        createdAt: createdAt,
        updatedAt: updatedAt,
        dueDate: dueDate,
      );

      // Assert
      expect(task.id, equals(id));
      expect(task.title, equals(title));
      expect(task.description, equals(description));
      expect(task.projectId, equals(projectId));
      expect(task.userId, equals(userId));
      expect(task.priority, equals(TaskPriority.high));
      expect(task.status, equals(TaskStatus.pending));
      expect(task.createdAt, equals(createdAt));
      expect(task.updatedAt, equals(updatedAt));
      expect(task.dueDate, equals(dueDate));
    });

    test('should create a task with default values', () {
      // Act
      final task = TaskEntity(
        title: 'Test Task',
        description: 'Test Task Description',
        projectId: 'project-123',
        userId: 'user-123',
        createdAt: DateTime.now(),
      );

      // Assert
      expect(task.id, isNull);
      expect(task.title, equals('Test Task'));
      expect(task.description, equals('Test Task Description'));
      expect(task.projectId, equals('project-123'));
      expect(task.userId, equals('user-123'));
      expect(task.priority, equals(TaskPriority.medium));
      expect(task.status, equals(TaskStatus.pending));
      expect(task.createdAt, isNotNull);
      expect(task.updatedAt, isNull);
      expect(task.dueDate, isNull);
    });

    test('should create a copy of task with updated fields', () {
      // Arrange
      final originalTask = TaskEntity(
        id: 'original-task-id',
        title: 'Original Task',
        description: 'Original Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.medium,
        status: TaskStatus.pending,
        createdAt: DateTime.now(),
      );

      // Act
      final updatedTask = originalTask.copyWith(
        title: 'Updated Task',
        description: 'Updated Description',
        priority: TaskPriority.high,
        status: TaskStatus.completed,
        dueDate: DateTime.now().add(const Duration(days: 5)),
      );

      // Assert
      expect(updatedTask.id, equals('original-task-id'));
      expect(updatedTask.title, equals('Updated Task'));
      expect(updatedTask.description, equals('Updated Description'));
      expect(updatedTask.projectId, equals('project-123'));
      expect(updatedTask.userId, equals('user-123'));
      expect(updatedTask.priority, equals(TaskPriority.high));
      expect(updatedTask.status, equals(TaskStatus.completed));
      expect(updatedTask.createdAt, equals(originalTask.createdAt));
      expect(updatedTask.updatedAt, isNull);
      expect(updatedTask.dueDate, isNotNull);
    });

    test('should return correct isCompleted value', () {
      // Arrange
      final pendingTask = TaskEntity(
        title: 'Pending Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        status: TaskStatus.pending,
        createdAt: DateTime.now(),
      );

      final completedTask = TaskEntity(
        title: 'Completed Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        status: TaskStatus.completed,
        createdAt: DateTime.now(),
      );

      final inProgressTask = TaskEntity(
        title: 'In Progress Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        status: TaskStatus.inProgress,
        createdAt: DateTime.now(),
      );

      // Assert
      expect(pendingTask.isCompleted, isFalse);
      expect(completedTask.isCompleted, isTrue);
      expect(inProgressTask.isCompleted, isFalse);
    });

    test('should be equal when all properties are the same', () {
      // Arrange
      final fixedDate = DateTime(2023, 1, 1);
      final task1 = TaskEntity(
        id: 'task-id',
        title: 'Test Task',
        description: 'Test Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.high,
        status: TaskStatus.pending,
        createdAt: fixedDate,
      );

      final task2 = TaskEntity(
        id: 'task-id',
        title: 'Test Task',
        description: 'Test Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.high,
        status: TaskStatus.pending,
        createdAt: fixedDate,
      );

      // Assert
      expect(task1, equals(task2));
      expect(task1.hashCode, equals(task2.hashCode));
    });

    test('should not be equal when properties are different', () {
      // Arrange
      final task1 = TaskEntity(
        id: 'task-id-1',
        title: 'Test Task 1',
        description: 'Test Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.high,
        status: TaskStatus.pending,
        createdAt: DateTime.now(),
      );

      final task2 = TaskEntity(
        id: 'task-id-2',
        title: 'Test Task 2',
        description: 'Test Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.high,
        status: TaskStatus.pending,
        createdAt: DateTime.now(),
      );

      // Assert
      expect(task1, isNot(equals(task2)));
    });

    test('should convert to string correctly', () {
      // Arrange
      final task = TaskEntity(
        id: 'task-id',
        title: 'Test Task',
        description: 'Test Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.high,
        status: TaskStatus.pending,
        createdAt: DateTime.now(),
      );

      // Act
      final string = task.toString();

      // Assert
      expect(string, contains('TaskEntity'));
      expect(string, contains('task-id'));
      expect(string, contains('Test Task'));
      expect(string, contains('high'));
      expect(string, contains('pending'));
    });

    test('should handle null dueDate correctly', () {
      // Arrange
      final task = TaskEntity(
        title: 'Test Task',
        description: 'Test Description',
        projectId: 'project-123',
        userId: 'user-123',
        dueDate: null,
        createdAt: DateTime.now(),
      );

      // Assert
      expect(task.dueDate, isNull);
    });

    test('should handle different priority levels', () {
      // Arrange & Act
      final lowPriorityTask = TaskEntity(
        title: 'Low Priority Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.low,
        createdAt: DateTime.now(),
      );

      final mediumPriorityTask = TaskEntity(
        title: 'Medium Priority Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.medium,
        createdAt: DateTime.now(),
      );

      final highPriorityTask = TaskEntity(
        title: 'High Priority Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.high,
        createdAt: DateTime.now(),
      );

      final urgentPriorityTask = TaskEntity(
        title: 'Urgent Priority Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        priority: TaskPriority.urgent,
        createdAt: DateTime.now(),
      );

      // Assert
      expect(lowPriorityTask.priority, equals(TaskPriority.low));
      expect(mediumPriorityTask.priority, equals(TaskPriority.medium));
      expect(highPriorityTask.priority, equals(TaskPriority.high));
      expect(urgentPriorityTask.priority, equals(TaskPriority.urgent));
    });

    test('should handle different status values', () {
      // Arrange & Act
      final pendingTask = TaskEntity(
        title: 'Pending Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        status: TaskStatus.pending,
        createdAt: DateTime.now(),
      );

      final inProgressTask = TaskEntity(
        title: 'In Progress Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        status: TaskStatus.inProgress,
        createdAt: DateTime.now(),
      );

      final completedTask = TaskEntity(
        title: 'Completed Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        status: TaskStatus.completed,
        createdAt: DateTime.now(),
      );

      final cancelledTask = TaskEntity(
        title: 'Cancelled Task',
        description: 'Description',
        projectId: 'project-123',
        userId: 'user-123',
        status: TaskStatus.cancelled,
        createdAt: DateTime.now(),
      );

      // Assert
      expect(pendingTask.status, equals(TaskStatus.pending));
      expect(inProgressTask.status, equals(TaskStatus.inProgress));
      expect(completedTask.status, equals(TaskStatus.completed));
      expect(cancelledTask.status, equals(TaskStatus.cancelled));
    });
  });
}
