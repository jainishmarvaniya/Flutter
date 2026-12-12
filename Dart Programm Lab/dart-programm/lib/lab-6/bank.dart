//WAP to create a BankAccount class with deposit and withdrawal methods.
import 'dart:io';
class BankAccount{
    double? amount;
    BankAccount(double amount){
        this.amount=amount;
    }

    void deposit(double damount){
        if(damount<0){
           print("Amount cant be Negtive");
           return;
        }
        this.amount= (this.amount!+damount)!;

        print("Total Amount is:${this.amount}");
    }

    void withdrawal(double wamount){
        if(wamount>this.amount!){
           print("Insufficient Balance");
           return;
        }

        this.amount= (this.amount!-wamount)!;

        print("Total Amount is:${this.amount}");
    }
}

void main(){
    double? amount;
    stdout.write("Enter your amount :");
    amount = double.parse(stdin.readLineSync()!);
    stdout.write("Enter 1 for deposit and 2 for withdraw ");
    BankAccount b1 = BankAccount(amount);
    int choice = int.parse(stdin.readLineSync()!);
    double? damount;
    double? wamount;
    switch(choice){

      case 1:
        stdout.write("Enter deposit amount :");
        damount = double.parse(stdin.readLineSync()!);
        b1.deposit(damount);
        break;
      case 2:
        stdout.write("Enter withdraw amount :");
        wamount = double.parse(stdin.readLineSync()!);
        b1.withdrawal(wamount);
        break;

    }
}