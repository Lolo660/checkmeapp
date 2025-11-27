import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/todo_model.dart';

class TodoNotifier extends StateNotifier<List<Todo>> {
  TodoNotifier() : super([]);

  void addTodo(Todo todo) {
    state = [...state, todo];
  }

  void updateTodo(Todo updatedTodo) {
    state = state.map((todo) {
      return todo.id == updatedTodo.id ? updatedTodo : todo;
    }).toList();
  }

  void deleteTodo(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }

  void toggleTodo(String id) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(isCompleted: !todo.isCompleted);
      }
      return todo;
    }).toList();
  }
}

final todoProvider = StateNotifierProvider<TodoNotifier, List<Todo>>((ref) {
  return TodoNotifier();
});

final filteredTodosProvider = Provider<List<Todo>>((ref) {
  final todos = ref.watch(todoProvider);
  final searchQuery = ref.watch(searchQueryProvider);
  final selectedCategory = ref.watch(selectedCategoryProvider);

  var filtered = todos;

  // Filter by search query
  if (searchQuery.isNotEmpty) {
    filtered = filtered.where((todo) {
      return todo.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          todo.description.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
  }

  // Filter by category
  if (selectedCategory != null) {
    filtered = filtered.where((todo) => todo.category == selectedCategory).toList();
  }

  return filtered;
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final selectedCategoryProvider = StateProvider<TodoCategory?>((ref) => null);

