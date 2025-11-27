import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/account_model.dart';

class AccountStorageNotifier extends StateNotifier<List<Account>> {
  AccountStorageNotifier() : super([]);

  void createAccount(Account account) {
    // Check if account already exists
    if (state.any((acc) => acc.email == account.email)) {
      throw Exception('Account with this email already exists');
    }
    state = [...state, account];
  }

  bool validateLogin(String email, String password) {
    final account = state.firstWhere(
      (acc) => acc.email == email,
      orElse: () => Account(email: '', password: '', name: ''),
    );
    return account.email.isNotEmpty && account.password == password;
  }

  Account? getAccountByEmail(String email) {
    try {
      return state.firstWhere((acc) => acc.email == email);
    } catch (e) {
      return null;
    }
  }
}

final accountStorageProvider =
    StateNotifierProvider<AccountStorageNotifier, List<Account>>((ref) {
  return AccountStorageNotifier();
});

