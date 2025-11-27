import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../models/account_model.dart';
import 'account_storage_provider.dart';

final userProvider = StateProvider<User?>((ref) => null);

final authProvider = Provider<bool>((ref) {
  final user = ref.watch(userProvider);
  return user != null;
});

// Helper function to login
void loginUser(WidgetRef ref, String email, String password) {
  final accountStorage = ref.read(accountStorageProvider.notifier);
  
  if (accountStorage.validateLogin(email, password)) {
    final account = accountStorage.getAccountByEmail(email);
    if (account != null) {
      ref.read(userProvider.notifier).state = User(
        name: account.name,
        email: account.email,
      );
    }
  } else {
    throw Exception('Invalid email or password');
  }
}

// Helper function to create account and login
void createAccountAndLogin(WidgetRef ref, Account account) {
  final accountStorage = ref.read(accountStorageProvider.notifier);
  accountStorage.createAccount(account);
  
  ref.read(userProvider.notifier).state = User(
    name: account.name,
    email: account.email,
  );
}

