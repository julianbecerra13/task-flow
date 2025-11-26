import 'package:uuid/uuid.dart';

enum Priority { low, medium, high }

enum TaskCategory {
  work,
  personal,
  shopping,
  health,
  study,
  other,
}

extension TaskCategoryExtension on TaskCategory {
  String get name {
    switch (this) {
      case TaskCategory.work:
        return 'Trabajo';
      case TaskCategory.personal:
        return 'Personal';
      case TaskCategory.shopping:
        return 'Compras';
      case TaskCategory.health:
        return 'Salud';
      case TaskCategory.study:
        return 'Estudio';
      case TaskCategory.other:
        return 'Otro';
    }
  }

  String get icon {
    switch (this) {
      case TaskCategory.work:
        return '💼';
      case TaskCategory.personal:
        return '👤';
      case TaskCategory.shopping:
        return '🛒';
      case TaskCategory.health:
        return '🏥';
      case TaskCategory.study:
        return '📚';
      case TaskCategory.other:
        return '📌';
    }
  }

  int get color {
    switch (this) {
      case TaskCategory.work:
        return 0xFF6366F1;
      case TaskCategory.personal:
        return 0xFF8B5CF6;
      case TaskCategory.shopping:
        return 0xFFEC4899;
      case TaskCategory.health:
        return 0xFF10B981;
      case TaskCategory.study:
        return 0xFFF59E0B;
      case TaskCategory.other:
        return 0xFF6B7280;
    }
  }
}

extension PriorityExtension on Priority {
  String get name {
    switch (this) {
      case Priority.low:
        return 'Baja';
      case Priority.medium:
        return 'Media';
      case Priority.high:
        return 'Alta';
    }
  }

  int get color {
    switch (this) {
      case Priority.low:
        return 0xFF10B981;
      case Priority.medium:
        return 0xFFF59E0B;
      case Priority.high:
        return 0xFFEF4444;
    }
  }
}

class Task {
  final String id;
  final String title;
  final String? description;
  final TaskCategory category;
  final Priority priority;
  final DateTime createdAt;
  final DateTime? dueDate;
  final bool isCompleted;

  Task({
    String? id,
    required this.title,
    this.description,
    required this.category,
    required this.priority,
    DateTime? createdAt,
    this.dueDate,
    this.isCompleted = false,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  Task copyWith({
    String? title,
    String? description,
    TaskCategory? category,
    Priority? priority,
    DateTime? dueDate,
    bool? isCompleted,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      createdAt: createdAt,
      dueDate: dueDate ?? this.dueDate,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
