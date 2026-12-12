import "dart:io";

void main(){
  stdout.write("Enter the Number 1:");
  int num1= int.parse(stdin.readLineSync()!);

  stdout.write("Enter the Number 2:");
  int num2= int.parse(stdin.readLineSync()!);

  stdout.write("Enter the choice\n1 for Add\n2 for sub\n3 for mul\n4 for div:");
  int choice= int.parse(stdin.readLineSync()!);

  switch(choice){
    case 1:
       print("Addition is:${num1+num2}");
       break;
    case 2:
      print("Sunstraction is:${num1-num2}");
      break;
    case 3:
      print("Multiplication is:${num1*num2}");
      break;
    case 4:
      print("Division is:${num1/num2}");
      break;
      default:
        print("Invalid Choice");
        break;
  }

}