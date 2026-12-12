import "dart:io";
void main(){
  stdout.write("Enter in Meter: ");
  int m=int.parse(stdin.readLineSync()!);
  double f=(m*3.28084);
  print("feet : $f");
}