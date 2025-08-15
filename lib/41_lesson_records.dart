//! Урок 41:
//!        по Dart - Кортеж и Деструктуризация
//!        по Flutter - нечего
//? Определение:

// Кортеж в Dart — это способ объединить несколько значений разных (или одинаковых) типов в одну структуру без создания
// отдельного класса.
var tuple = (
  name: 'Alice',
  age: 30,
  gender: true
); // Можно давать имена полям (name:'Alice', 30, true)
void main() {
  print(tuple.name); // Alice
  print(tuple.age); // 30
  print(tuple.gender); // true

  var user = getUser();
  print(user.$1); // Charlie
  print(user.$2); // 28

  // Деструктуризация пример
  var record = ('Dart', 2023);
  var (language, year) = record;
  print('$language was updated in $year');

  // Деструктуризация списка
  var list = [1, 2, 3];
  var [first, second, third] = list;

  print(first); // 1
  print(second); // 2
  print(third); // 3

  // Игнорирование лишних элементов
  var list2 = [10, 20, 30];
  // Только второй элемент
  var [_, second2, _] = list2;
  print(second2); // 20

}

(String, int) getUser() {
  // Пример функции, возвращающей кортеж:
  return ('Charlie', 28);
}

// Деструктуризация — это когда ты "распаковываешь" содержимое объекта, списка или кортежа в отдельные переменные.
// Деструктуризация в Dart работает с:
// Кортежами (Records)
// Списками (List)
// Мапами (Map) (в будущем будет расширяться)
// Кастомными объектами через Object pattern

// Деструктуризация кортежа

// Код становится короче и понятнее.
// Не нужно писать .name, .age, .first, .second.
// Работает в var, final, for, if-case, switch-case.
