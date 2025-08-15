//! Урок 16:
//!        по Dart - ООП. Классы и объекты, конструкторы
//!        по Flutter - нечего

//? Определение:

void main() {
  Person ramazan = Person(name: 'Ramazan', age: 29, gender: true);
  ramazan.hello();
  Person alina = Person(name: 'Alina', age: 25, gender: false);
  alina.hello();
  alina.goodbye();
}

class Person {
  String name = "";
  int? age;
  bool? gender;

  // Person(String name, int age, bool gender) {
  //   this.name = name;
  //   this.age = age;
  //   this.gender = gender;
  // }
  // Person(this.name, this.age, this.gender); // упрощ. конструктор
  Person({required this.name, required this.age, required this.gender});

  void hello() {
    print("Hello Alina. My name is $name, I'm $age years old.");
  }

  void goodbye() {
    print("Goodbye $name");
  }
}
