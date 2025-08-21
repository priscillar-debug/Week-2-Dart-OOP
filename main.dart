// 🎉 Dart OOP Adventure

// 1. Encapsulation 🔒
class BankAccount {
  // Private variable (encapsulation)
  double _balance = 0;

  // Getter
  double get balance => _balance;

  // Controlled access via methods
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("Deposited: \$${amount.toStringAsFixed(2)}");
    } else {
      print("Invalid deposit amount.");
    }
  }

  void withdraw(double amount) {
    if (amount <= _balance) {
      _balance -= amount;
      print("Withdrew: \$${amount.toStringAsFixed(2)}");
    } else {
      print("Insufficient funds!");
    }
  }
}

// 2. Inheritance 🌳
class SavingsAccount extends BankAccount {
  double interestRate;

  SavingsAccount(this.interestRate);

  void addInterest() {
    double interest = balance * interestRate;
    deposit(interest);
    print("Interest added: \$${interest.toStringAsFixed(2)}");
  }
}

// 3. Abstraction 🎨
abstract class Animal {
  void makeSound(); // abstract method (no body)
}

// 4. Polymorphism 🎭
class Dog extends Animal {
  @override
  void makeSound() => print("Woof! Woof!");
}

class Cat extends Animal {
  @override
  void makeSound() => print("Meow! Meow!");
}

void main() {
  // Encapsulation demo
  var account = BankAccount();
  account.deposit(100);
  account.withdraw(40);
  print("Balance: \$${account.balance}");

  // Inheritance demo
  var savings = SavingsAccount(0.05);
  savings.deposit(200);
  savings.addInterest();
  print("Savings Balance: \$${savings.balance}");

  // Polymorphism + Abstraction demo
  List<Animal> animals = [Dog(), Cat()];
  for (var animal in animals) {
    animal.makeSound(); // dynamic behavior
  }
}
