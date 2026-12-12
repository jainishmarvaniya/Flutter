import "dart:io";
void main(){
  int f=int.parse(stdin.readLineSync()!);
  double c=((f-32)/(1.8));
  print("C : $c");
}