import 'dart:io';

void main() {
  getComando();
}

String getComando() {
  print("Digite um comando: 1 - Adicionar nota, 2 - Listar notas, 3 - Sair");
  List<String> comandos = <String>["1", "2", "3"];
  String? entrada = "";

  entrada = stdin.readLineSync();

  //Entrada nula OU não está na lista de comandos
  if(entrada == null || !comandos.contains(entrada)) {
    print("Comando inválido");
    getComando();
  }

  return entrada!;
}

//Pegar a entrada do comando
//Validar a entrada
//Fazer alguma coisa com o comando