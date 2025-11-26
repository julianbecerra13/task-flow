import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider with ChangeNotifier {
  final List<Task> _tasks = [
    Task(
      title: 'Completar informe mensual',
      description: 'Preparar el informe de ventas del mes',
      category: TaskCategory.work,
      priority: Priority.high,
      dueDate: DateTime.now().add(const Duration(days: 2)),
    ),
    Task(
      title: 'Comprar víveres',
      description: 'Leche, pan, frutas y verduras',
      category: TaskCategory.shopping,
      priority: Priority.medium,
      dueDate: DateTime.now().add(const Duration(days: 1)),
    ),
    Task(
      title: 'Hacer ejercicio',
      description: '30 minutos de cardio',
      category: TaskCategory.health,
      priority: Priority.medium,
      dueDate: DateTime.now(),
    ),
    Task(
      title: 'Estudiar Flutter',
      description: 'Completar módulo de animaciones',
      category: TaskCategory.study,
      priority: Priority.low,
      dueDate: DateTime.now().add(const Duration(days: 5)),
    ),
    Task(
      title: 'Llamar a mamá',
      category: TaskCategory.personal,
      priority: Priority.high,
      dueDate: DateTime.now(),
    ),
    Task(
      title: 'Revisar código del proyecto',
      description: 'Code review pendiente',
      category: TaskCategory.work,
      priority: Priority.medium,
      isCompleted: true,
    ),
    Task(
      title: 'Pagar servicios',
      category: TaskCategory.personal,
      priority: Priority.high,
      isCompleted: true,
    ),
  ];

  TaskCategory? _filterCategory;
  Priority? _filterPriority;
  bool _showCompleted = true;

  List<Task> get tasks {
    return _tasks.where((task) {
      if (!_showCompleted && task.isCompleted) return false;
      if (_filterCategory != null && task.category != _filterCategory) return false;
      if (_filterPriority != null && task.priority != _filterPriority) return false;
      return true;
    }).toList()
      ..sort((a, b) {
        if (a.isCompleted != b.isCompleted) {
          return a.isCompleted ? 1 : -1;
        }
        return b.priority.index.compareTo(a.priority.index);
      });
  }

  List<Task> get pendingTasks => _tasks.where((t) => !t.isCompleted).toList();
  List<Task> get completedTasks => _tasks.where((t) => t.isCompleted).toList();

  int get totalTasks => _tasks.length;
  int get pendingCount => pendingTasks.length;
  int get completedCount => completedTasks.length;
  double get completionRate => totalTasks > 0 ? completedCount / totalTasks : 0;

  TaskCategory? get filterCategory => _filterCategory;
  Priority? get filterPriority => _filterPriority;
  bool get showCompleted => _showCompleted;

  Map<TaskCategory, int> get tasksByCategory {
    final map = <TaskCategory, int>{};
    for (final task in pendingTasks) {
      map[task.category] = (map[task.category] ?? 0) + 1;
    }
    return map;
  }

  List<Task> get todayTasks {
    final today = DateTime.now();
    return pendingTasks.where((task) {
      if (task.dueDate == null) return false;
      return task.dueDate!.year == today.year &&
          task.dueDate!.month == today.month &&
          task.dueDate!.day == today.day;
    }).toList();
  }

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void updateTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      notifyListeners();
    }
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(isCompleted: !_tasks[index].isCompleted);
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void setFilterCategory(TaskCategory? category) {
    _filterCategory = category;
    notifyListeners();
  }

  void setFilterPriority(Priority? priority) {
    _filterPriority = priority;
    notifyListeners();
  }

  void toggleShowCompleted() {
    _showCompleted = !_showCompleted;
    notifyListeners();
  }

  void clearFilters() {
    _filterCategory = null;
    _filterPriority = null;
    _showCompleted = true;
    notifyListeners();
  }
}
