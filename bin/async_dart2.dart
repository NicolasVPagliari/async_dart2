void main() async {
  try {
    String token = await login('email@email.com', '123');
    print("Token: $token");
    num saldo = await consultarSaldo(token);
    print(saldo);
  } catch (error) {
    print(error);
  }
}

Future<String> login(String email, String senha) async {
  // Simulando um atraso de download de 2 segundos
  await Future.delayed(Duration(seconds: 2));

  if (email != 'email@email.com' || senha != '123') {
    throw Exception('email ou senha inválida');
  }

  // Simulando informações de token de acesso do usuário
  final token = 'bas89e8ahdkkdassd';

  return token;
}

Future<num> consultarSaldo(String token) async {
  // Simulando um atraso de download de 3 segundos
  await Future.delayed(Duration(seconds: 3));

  return 2000;
}
