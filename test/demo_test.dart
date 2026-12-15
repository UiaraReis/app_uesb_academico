import 'package:flutter_test/flutter_test.dart';
import 'package:app_uesb_academico/models/aluno.dart';

void main() {
  test('Demonstração com a aluna Maria', () {
    final ano = DateTime.now().year;
    final maria = Aluno(
        nome: 'Maria', id: 1234, anoLetivo: ano, nota1: 8.0, nota2: 6.0);
    print('Objeto criado: ${maria.nome}, matrícula ${maria.id}');
    print('Média: ${maria.media}');

    final mapa = maria.toMap();
    print('Map: $mapa');

    final copia = Aluno.fromMap(mapa);
    print('Reconstruído: ${copia.nome}, média ${copia.media}');

    try {
      Aluno(nome: 'Ana', id: -1, anoLetivo: ano);
    } on ArgumentError catch (e) {
      print('Matrícula inválida: ${e.message}');
    }

    try {
      Aluno(nome: 'Ana', id: 2, anoLetivo: 2010);
    } on ArgumentError catch (e) {
      print('Ano inválido: ${e.message}');
    }

    expect(maria.media, 7.0);
  });
}