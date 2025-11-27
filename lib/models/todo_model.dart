import 'package:intl/intl.dart';

enum TodoCategory {
  personal,
  school,
  work,
  urgent,
  shopping,
  other,
}

extension TodoCategoryExtension on TodoCategory {
  String get displayName {
    switch (this) {
      case TodoCategory.personal:
        return 'Personal';
      case TodoCategory.school:
        return 'School';
      case TodoCategory.work:
        return 'Work';
      case TodoCategory.urgent:
        return 'Urgent';
      case TodoCategory.shopping:
        return 'Shopping';
      case TodoCategory.other:
        return 'Other';
    }
  }
}

class Todo {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? dueDate;
  final TodoCategory category;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
    this.dueDate,
    required this.category,
  });

  Todo copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? dueDate,
    TodoCategory? category,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      category: category ?? this.category,
    );
  }

  bool get isOverdue {
    if (dueDate == null || isCompleted) return false;
    return dueDate!.isBefore(DateTime.now());
  }

  String get formattedCreatedAt {
    return DateFormat('MMM dd, yyyy').format(createdAt);
  }

  String get formattedDueDate {
    if (dueDate == null) return 'No due date';
    return DateFormat('MMM dd, yyyy').format(dueDate!);
  }
}

