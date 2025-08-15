//! Урок 12:
//!        по Dart - ООП на практике
//!        по Flutter - нечего
// Абстракция
// Инкапсуляция
// Полиморфизм
// Наследования

//? Определение:

void main() {
  // реализация абстрактции
  Vehicle car = Car();
  Vehicle bicycle = Bicycle();

  car.showVehicleType();
  car.start();
  car.stop();

  bicycle.showVehicleType();
  bicycle.start();
  bicycle.stop();

  // Полиморфизм
  List<Animals> animals = [Cat(), Dog()];
  for (Animals animal in animals) {
    animal.makeSound(); // вызов переопределенного метода
    animal.sleep(); // вызов общего метода

    // Наследование
    Student student = Student('Антон', 22, 'МГУ');
    student.display();
  }
}

// АБСТРАКЦИЯ
abstract class Vehicle {
  // Абстрактный класс не имеет реализации, определяет общие методы если их несколько то не возможно
  // унаследовать,
  void start(); // абстрактный метод (Пустой метод)

  void stop();

  // метод для всей доступности
  void showVehicleType() {
    print('Это транспортное средство');
  }
}

class Car extends Vehicle {
  @override
  void start() {
    // здесь мы его переопределяем то есть переделаем
    print('Машина заводится ключем или кнопкой');
  }

  @override
  void stop() {
    print('Машина тормозит и останавливается');
  }
}

class Bicycle extends Vehicle {
  @override
  void start() {
    print('Велосипед начинает движение');
  }

  @override
  void stop() {
    print('Велосипед останавливается');
  }
}

// ПОЛИМОРФИЗМ
// Означает много форм то есть один интерфес используем для разных объектов

abstract class Animals {
  void makeSound();

  void sleep() {
    print('Животное спит...');
  }
}

class Cat extends Animals {
  @override
  void makeSound() {
    print('Кошка говорит мяу...');
  }
}

class Dog extends Animals {
  @override
  void makeSound() {
    print('Песик говорит Гафф...');
  }
}

// НАСЛЕДОВАНИЕ - помогает создать новый класс на основе существующего то есть унаследует функции, методы
// dart использует ключевое слово extends

class Person {
  String name;
  int age;

  Person(this.name, this.age);

  void display() {
    print('Name: $name, Age: $age');
  }
}

class Student extends Person {
  // class Student унаследует у class Person,
  String university;

  // конструктор для класса Student
  Student(String name, int age, this.university) : super(name, age);

  @override
  void display() {
    super.display();
    print('Name: $name, Age: $age, $university');
  }
}
