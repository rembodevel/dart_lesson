//! Урок 19:
//!        по Dart - ООП. Отложенная инициализация. Ключевое слово late
//!        по Flutter - нечего

//? Отложенная инициализация помогает оптимизировать использование памяти и повысить производительность.
//? lazy-геттер: Используется если значение переменной требует сложных вычислений или загрузки данных.

void main() {
  Person ramazan = Person(1);
  ramazan.name = 'Ramazan';
  ramazan.age = 29;
  //ramazan.name = 'Alina'; // Поменять значение нельзя так как final
  ramazan.age = 25;
  ramazan.hello();

  print(ramazan.data);
}

class Person {
  late final String name;
  String? _data;
  late int age;
  int id;

  String? get data {
    _data = _data ?? "Загруженные данные";
    return _data;
  }

  set setData(data) => _data = data;

  get getName => name;

  set setName(name) => this.name = name;

  get getAge => age;

  set setAge(age) => this.age = age;

  get getId => id;

  Person(this.id);

  void hello() {
    print(name);
    print(age);
  }
}
