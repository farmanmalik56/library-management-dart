import 'dart:io';
import 'dart:math';

void main() {
  BankAccount account = BankAccount();
  print("Enter  how many user data you want store ");
  int f = int.parse(stdin.readLineSync()!);
  for (int i = 1; i <= f; i++) {
    BankAccount account = BankAccount();
    print("Plz Enter your name ");
    account.onwerName = stdin.readLineSync();
    print(
      "plz choose your work in bank \npress 1 for deposit money \npress 2 for withdraw \n press 3 for checking ",
    );
    int x = int.parse(stdin.readLineSync()!);
    if (x == 1) {
      print("Plz enter amount that you want deposit");
      double x = double.parse(stdin.readLineSync()!);
      print("Your ownerName ${account.onwerName}");
      account.deposit(x);
    } else if (x == 2) {
      print("Plz enter amount that you want withdraw");
      double x = double.parse(stdin.readLineSync()!);
      print("Your ownerName ${account.onwerName}");
      account.withdraw(x);
    } else if (x == 3) {
      print("Your ownerName ${account.onwerName}");
      account.checkBalance();
    }
  }
}

class BankAccount {
  String? onwerName;
  double balance = 0;

  void deposit(double x) {
    double y = x;
    balance = balance + x;
    print("The deposit money is $y");
    print("total balance $balance");
  }

  void withdraw(double x) {
    double withdraw;
    withdraw = x;
    if (balance >= x) {
      balance = balance - x;
      print("The amonut of withdraw$withdraw");
      print("total balance $balance");
    } else
      print("Your withdraw amount $x less then your your bankbalance $balance");
  }

  void checkBalance() {
    //balance = balance + deposit;
    print("total balance $balance");
  }
}
