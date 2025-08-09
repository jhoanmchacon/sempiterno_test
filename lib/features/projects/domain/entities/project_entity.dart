import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'project_entity.g.dart';

@HiveType(typeId: 0)
enum ProjectStatus {
  @HiveField(0)
  active,
  @HiveField(1)
  completed,
  @HiveField(2)
  archived,
}

@HiveType(typeId: 1)
class ProjectEntity extends Equatable {
  @HiveField(0)
  final String? id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String description;
  @HiveField(3)
  final DateTime createdAt;
  @HiveField(4)
  final DateTime? updatedAt;
  @HiveField(5)
  final ProjectStatus status;
  @HiveField(6)
  final String userId;
  @HiveField(7)
  final int totalTasks;
  @HiveField(8)
  final int completedTasks;

  const ProjectEntity({
    this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.updatedAt,
    this.status = ProjectStatus.active,
    required this.userId,
    this.totalTasks = 0,
    this.completedTasks = 0,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        createdAt,
        updatedAt,
        status,
        userId,
        totalTasks,
        completedTasks,
      ];

  ProjectEntity copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
    ProjectStatus? status,
    String? userId,
    int? totalTasks,
    int? completedTasks,
  }) {
    return ProjectEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      status: status ?? this.status,
      userId: userId ?? this.userId,
      totalTasks: totalTasks ?? this.totalTasks,
      completedTasks: completedTasks ?? this.completedTasks,
    );
  }

  double get progress {
    if (totalTasks == 0) return 0.0;
    return completedTasks / totalTasks;
  }

  bool get isCompleted => status == ProjectStatus.completed;
  bool get isActive => status == ProjectStatus.active;
  bool get isArchived => status == ProjectStatus.archived;
}
