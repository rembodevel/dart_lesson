//! Урок 10:
//!        по Dart - Конструкторы this.
//!        по Flutter - нечего

// Именованные параметры и не именованные параметры Обязательные и не обязательные параметры
// Инкапсуляция.
// Инициализация - самому изучить
// Приватные параметры
// В метаните нет темы Полиморфизм

//? Определение:

void main() {
  // КОНСТРУКТОРЫ
  Animals cat = Animals('Tom', 'Siamese', 5);
  cat.display();
  Animals dog = Animals('Max', 'Golden Retriever', 7);
  dog.display();

  // ИМЕННОВАННЫЕ КОНСТРУКТОРЫ
  Animals2 cat2 = Animals2.undefined();
  cat2.displays();
  Animals2 fish = Animals2.withName('Max');
  fish.displays();
  Animals2 dogs = Animals2.withBreedName('Goold Retriewer', 'Bob');
  dogs.displays();
  Animals2 shark = Animals2('Shakr', 'Shark', 100);
  shark.displays();

  // ОбЯЗАТЕЛЬНЫЕ И НЕОБЯЗАТЕЛЬНЫЕ ПАРАМЕТРЫ
  Animals3 cat3 = Animals3(name3: 'Tom', age3: 3);
  cat3.display3();

  // ИНКАПСУЛЯЦИЯ
  Animals4 dogs4 = Animals4('Jek', 'Golden', 3);
  dogs4.display4();
  // у нас приватные поля и реализованые другого класса файла то их мы не сможем поменять только можно
  // вывести
  dogs4._age = 7;
  dogs4.display4();
  dogs4._name = 'Bob';
  dogs4.display4();
}

// КОНСТРУКТОРЫ
class Animals {
  String name;
  String breed;
  int age;

  Animals(this.name, this.breed, this.age);
  void display() {
    print('Name: $name, Breed: $breed, Age: $age');
  }
}

// ИМЕННОВАННЫЕ КОНСТРУКТОРЫ
class Animals2 {
  String name;
  String breed;
  int age;

  Animals2.undefined() : this('Nemo', 'dvor', 1); // без параметра

  Animals2.withName(String name) : this(name, 'dvor', 1); // с одним параметром

  Animals2.withBreedName(String name, breed)
      : this(name, breed, 1); // c двумя параметрами

  Animals2(this.name, this.breed, this.age); // три параметра

  void displays() {
    print('Name: $name, Breed: $breed, Age: $age');
  }
}

// ИМЕННОВАННЫЕ И НЕИМЕННОВАННЫЕ ПАРАМЕТРЫ
// ОбЯЗАТЕЛЬНЫЕ И НЕОБЯЗАТЕЛЬНЫЕ ПАРАМЕТРЫ
class Animals3 {
  String name3;
  String? breed3;
  int age3;

  Animals3({required this.name3, this.breed3, this.age3 = 1});

  void display3() {
    print('$name3,$breed3,$age3');
  }
}

// ИНИЦИАЛИЗАЦИЯ - самому почитать
// ИНКАПСУЛЯЦИЯ - Поля и методы приватные
class Animals4 {
  String _name = 'Nemo';
  String _breed = 'Dvor';
  int _age = 1;

  Animals4(String name4, String breed4, int age4) {
    _name = name4;
    _breed = breed4;
    _age = age4;
  }

  void display4() {
    print('Name: $_name, $_breed, Age: $_age');
  }
}
