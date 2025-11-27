class Account {
  final String email;
  final String password;
  final String name;

  Account({
    required this.email,
    required this.password,
    required this.name,
  });

  Account copyWith({
    String? email,
    String? password,
    String? name,
  }) {
    return Account(
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
    );
  }
}

