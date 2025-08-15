//! Урок 27:
//!        по Dart - Generics
//!        по Flutter - нечего

// Generics (обобщённые типы) — это механизм, позволяющий создавать компоненты (классы, методы),
// которые работают с разными типами данных, но при этом сохраняют типобезопасность.
void main() {
  List list = [];
  list.add(12);
  list.add('Ramazan');
  print(list);

  List<String> strings = [];
  strings.add('value');
  // strings.add(150); // ошибка

  Container pin = Container(4244);
  Container login = Container('Text');

  pin.register();
  login.register();

  print(takeFirst(list));

  //Animal cat = Animal('Cat');
  Animal dog = Animal('Dog', 16);
  Animal dog2 = Animal('Dog', 7);

  //print(cat == dog);
  //print(dog == dog2);

  //print(dog.compareTo(dog2));

  List<Animal> animals = [dog, dog2, Animal('Dog', 25)];
  animals.sort();
  for (var animal in animals) {
    print(animal.weight);
  }
}

T takeFirst<T>(List<T> list) {
  // Обобщенный метод
  return list.first;
}

class Container<T> {
  // Обобщенный класс
  T content;
  Container(this.content);

  register() {
    print('Регистрироваться: $content');
  }
}

// Ограничение обобщений
// F-bounds (self referential type parametr restriction)
// Ограничения ссылающихся на себя параметров типа (F-границы)
// Comparable<Animal> — это пример использования F-bound (F-bounded polymorphism).
// Мы используем параметр типа, который ограничен ссылкой на сам себя.

class Animal implements Comparable<Animal> {
  String type;
  int weight;
  Animal(this.type, this.weight);

  @override
  compareTo(Animal drugoeZhivotnoe) {
    if (weight == drugoeZhivotnoe.weight) {
      return 0;
    } else if (weight > drugoeZhivotnoe.weight) {
      return 1;
    }
    return -1;
  }
}
