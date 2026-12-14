class SignInModle {
  final String email;
  final String password;

  const SignInModle({required this.email, required this.password});

  factory SignInModle.fromJson(Map<String, dynamic> json) {
    return SignInModle(
      email: json['email'] as String,
      password: json['password'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }
}
