
import 'dart:io';

void main() {
  double numeroUm = 0;
  double numeroDois = 0;
  String operacao = "";
  String? entrada = "";
  List<String> operacoes = <String>["+","-","*","/"];
  void divisao(){
    print(numeroUm/numeroDois);
  }
  void multiplicar(){
    print(numeroUm*numeroDois);
  }
  void subtrair(){
    print(numeroUm-numeroDois);
  }
  void soma(){
    print(numeroUm+numeroDois);
  }

  void calcular(){
    switch(operacao){
      case  "+":{
        soma();
        break;
      }
      case "-":{
        subtrair();
        break;
      }
      case "*":{
        multiplicar();
        break;
      }
      case "/":{
        divisao();
        break;
      }
    }
  }


  void getOperacao(){
    print("digite uma operacao ${operacoes.toString()}");
    entrada = stdin.readLineSync();
    if (entrada != null){
      if (operacoes.contains(entrada)){
        operacao = entrada!;
      } else{
        print("operacao invalida");
        getOperacao();
      }
    }
  }
  
  print("digite o primeiro valor:");
  entrada = stdin.readLineSync();

  if(entrada != null){
    if(entrada != ""){
        numeroUm = double.parse(entrada!);
    }
  }

  getOperacao();

  print("digite o segundo valor:");
  entrada = stdin.readLineSync();
    if  (entrada != null){
    if (entrada != ""){
        numeroDois = double.parse(entrada!);
    }
  }
  print("O resultado e:");
  calcular();
}
