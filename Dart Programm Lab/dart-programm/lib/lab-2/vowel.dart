import 'dart:io';

void main(){

  stdout.write("Enter the Character:");
  String ch= stdin.readLineSync()!;

  ch= ch.toLowerCase();

  switch(ch){
    case "a":
       print("$ch is Vowel");
       break;
    case "i":
      print("$ch is Vowel");
      break;
    case "o":
      print("$ch is Vowel");
      break;
    case "e":
      print("$ch is Vowel");
      break;
    case "u":
      print("$ch is Vowel");
      break;
      default:
        print("$ch is Consonant");

  }
}