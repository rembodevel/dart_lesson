// TODO 1
// bool getGenderName() {
//}
class Person1 {
  String name = '';
  int age = 0;
  bool genger = true;
  Person1({required this.name, required this.age, required this.genger});

  String getGenderName() {
    if (genger == true) {
      return "Man";
    } else {
      return "Woman";
    }
  }

  void hi() {
    genger == true
        ? print('Hello Alina. My name is $name, Im $age, I am man')
        : print('Error. because Ramazan is a man');
  }
}

// Задание 2
// создать еще один экземпляр класса например лучший друг
class Friend {
  String name;
  int age;
  var id;
  var family;
  Friend(
      {required this.name,
      required this.age,
      required this.id,
      required this.family});

  void myFriend() {
    print('My best friend $name, he is $age old,  lives in $id, is $family');
  }
}

// Задание 2
// Создать еще один экземпляр класса (Ваш сосед). И написать метод класса Person, который будет “прощаться” - назовите его goodbye()
class Neighbour {
  String name, hello;
  int age;
  bool actions;
  Neighbour({
    required this.name,
    required this.hello,
    required this.age,
    required this.actions,
  });

  void goodbye() {
    print(
        "Goodbye $name, have a nice evening. You're $age years old and baby time is over, it's time for you to sleep.");
    actions == true // If he's not offended, he'll say hello tomorrow.
        ? print(
            "Hi, I went to bed early yesterday and had a good night's sleep")
        : print("I didn't say anything.");
  }
}

// Задание 3
// Попробовать использовать другие конструкторы для создания экземпляра класса Person.

// Задание 4
// Знать что такое ООП. Понимать что такое конструктор класса и что такое экземпляр класса.

// ООП (объектно-ориентированное программирование) — это парадигма программирования, основанная на концепции объектов, которые
// объединяют в себе данные (свойства) и методы (функции, работающие с этими данными).

// Конструктор — это метод, который вызывается при создании объекта и выполняет его инициализацию.
// class Person{} // создали пустой класс
// void main() {
// Person tom= Person() - создали конструктор }

// Экземпляр класса — это созданный объект, который хранит данные и может вызывать методы класса.
// Person tom= Person(); // экзепляр класса

void main() {
  Person1 remzik = Person1(name: 'Ramazan', age: 29, genger: true);
  remzik.hi();
  print(remzik.getGenderName());

  Friend bestFriend = Friend(
      name: 'Rustam',
      age: 30,
      id: 'Tashkent',
      family: 'married and has 2 children');
  bestFriend.myFriend();

  Neighbour joni =
      Neighbour(name: 'Joni', hello: 'hello', age: 18, actions: true);
  joni.goodbye();
}
