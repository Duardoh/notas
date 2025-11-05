import 'dart:io';

void main() {
  List<String> notas = <String>[];
  print("");
  cabecalho();
  menu(notas);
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
//Adicionar a nota

List<String> adicionaNota(List<String> notas) {
  print("Escreva uma nota:");
  String? nota = "";
  nota = stdin.readLineSync();

  if (nota == null || nota.isEmpty) {
    print("Não é possível adicionar uma nota vazia.");
    adicionaNota(notas);
  }

  notas.add(nota!);

  return notas;
}

//Já que não vamos modificar nada na função, ele é void
void listarNotas(List<String> notas) {
  for(var i = 0; i < notas.length; i++) {
    print(notas[i]);
  }
}

void menu(List<String> notas) {
  print("");
  String comando = getComando();
  print("");

  switch (comando) {
    case "1":
      adicionaNota(notas);
      menu(notas);
    case "2":
      listarNotas(notas);
      menu(notas);
    case "3":
      print("Até breve!");
  }
}

void cabecalho() {
  print("  _   _       _            ");
  print( " | \\ | |     | |           ");
  print( " |  \\| | ___ | |_ __ _ ___ ");
  print( " | . \` |/ _ \\| __/ _\` / __|");
  print( " | |\\  | (_) | || (_| \\__ \\");
  print( " |_| \\_|\\___/ \\__\\__,_|___/");
  print( "                           ");
}