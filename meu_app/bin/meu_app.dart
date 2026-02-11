
import 'dart:io';

void main() {
  print("Hello, eu sou o  Dart! Qual é o seu nome?");
  var nome =  stdin.readLineSync();
  print("Qual é a sua idade?");
  var idade = stdin.readLineSync();
  print("Ola: $nome,  sua idade e: $idade");
}
