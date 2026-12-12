import "dart:io";
void main() {
  int a = int.parse(stdin.readLineSync()!);
  int b = int.parse(stdin.readLineSync()!);
  print("Add : ${a + b}");
  print("Sub : ${a - b}");
  print("Mul : ${a * b}");
  print("Div : ${a / b}");
}