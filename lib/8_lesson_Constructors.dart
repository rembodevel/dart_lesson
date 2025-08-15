//! Урок 8:
//!        по Dart - Конструкторы. Упрощенные конструкторы.
//!        по Flutter - нечего

//? Определение:

// Задание:

void main() {
  // теперь будем его использовать и вызываем объект
  Person tom = Person('Tom', 23)
    // сразу прописываем каскадную аннотацию
    ..display();

  Person sam = Person('Sam', 23)
    // сразу прописываем каскадную аннотацию
    ..display();

  Person bob = Person('Bob', 23)
    // сразу прописываем каскадную аннотацию
    ..display();

  //просто так вывел
  print('$tom,$bob,$sam');
}

class Person {
  String? name = '';
  int? age = 0;

  Person(String personName, int personAge) {
    // это самая простая начальная форма конструкции
    name = personName;
    age = personAge;
  }

  void display() {
    print('Name: $name, Age: $age');
  }
}
