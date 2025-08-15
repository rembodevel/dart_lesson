//! Урок 24:
//!        по Dart - Наследование.
//!        по Flutter - нечего

class Person {
  String name = '';
  int age = 0;

  Person(this.name, this.age);

  void display() => print('$name, $age');
}

class Employee extends Person {
  String company = '';

  Employee(
    name,
    age,
    this.company,
  ) : super(name, age);

  @override
  void display() {
    print('$name, $age, $company');
  }

  void work() {
    print('$name работает в $company');
  }
}

void main() {
  Person person = Person("Ramazan", 29);
  Employee employee = Employee('Tom', 25, 'It');
  person.display();
  employee.display();
  employee.work();
}