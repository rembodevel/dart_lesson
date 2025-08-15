//! Урок 18:
//!        по Dart - ООП. Инкапсуляция, приватные поля и методы (Продолжение)
//!        по Flutter - нечего
import '18_lesson_Person.dart';

void main() {
  Person ramazan = Person('Ramazan', 29, 4);
  for (int a = 0; a < 5; a++) {
    ramazan.addTask();
  }
  ramazan.completeTask();
}
