import 'package:dart_lesson/23_todo_Person.dart';

void main() {
  Person person = Person('Alice');
  print(person);

  Person person2 = Person('Alice');
  print(person == person2);

  // Экзмепляра класса от Фабричного конструктора
  String jsonString = '{"name": "Ramazan"}';
  var person3 = Person.fromJson(jsonString);
  print(person3.name);
}
