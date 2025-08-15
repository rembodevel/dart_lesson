//! Урок 17:
//!        по Dart - ООП. Инкапсуляция, приватные поля и методы
//!        по Flutter - нечего

void main() {
  Animal dog = Animal(
    'male',
    14,
    type: 'dog',
    name: 'Jak',
  );
  print(dog.gender);
  dog.gender = 'fddf';
  //print(dog.gender);
  dog.age = 1555;
}

class Animal {
  String type;
  String name;
  String _gender;
  final int _age;

  Animal(
    this._gender,
    this._age, {
    required this.type,
    required this.name,
  });

  get gender => _gender;
  set gender(value) {
    if (value == 'male') {
      _gender = value;
    } else if (value == 'female') {
      _gender = value;
    } else
      print('Gender error');
  }

  get age => _age;
  set age(value) {
    if (value > 0 && value < 200) {
      print('Действительный возраст');
    } else {
      print('Ошибка, не реальный возраст');
    }
  }
}
