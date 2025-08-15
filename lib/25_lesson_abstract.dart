//! Урок 25:
//!        по Dart - Преобразование типов. Абстрактные классы и методы
//!        по Flutter - нечего

abstract class Animal {
  void sound();
  void sleep() {
    print('Cпит');
  }
}

abstract class Flying {
  // у интерфейса нет полей у него есть только методы
  fly();
  makeNest(String fabric);
}

class Bird extends Animal implements Flying {
  // implements
  @override
  void sound() {
    print('Поет');
  }

  @override
  fly() {
    print('Летит');
  }

  @override
  makeNest(String fabric) {
    print('Вьет гнездо из $fabric');
  }
}

class Cat extends Animal {
  @override
  void sound() {
    print('Мяу');
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print('Гаф');
  }
}

void main() {
  // Cat cat = Cat();
  // cat.sound();
  // cat.sleep();
  // Dog dog = Dog();
  // dog.sound();
  // dog.sleep();

  // String num1 = '23';
  // String num2 = '32.3';
  // String num3 = 'fkl';

  // int ag = 24;
  // int a2 = 23;

  // Object str = 'Text';

  // dynamic number = 123;
  // dynamic number2 = "123";

  // print(num1 + num2);
  // print(double.parse(num1) +
  //     double.parse(num2) +
  //     (double.tryParse(num3) != null ? double.tryParse(num3)! : 0));

  // print(int.parse(num1) + double.parse(num2).toInt());
  // print(ag.toString() + a2.toString());
  // print(str as String);
  // if ((number is int) && (number2 is int)) {
  //   print(number + number2);
  // }
  Bird bird = Bird();
  bird.sound();
  bird.sleep();
  bird.fly();
  bird.makeNest('веток');
}
