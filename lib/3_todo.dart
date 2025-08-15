import 'dart:io';

void main() {
  //? Задание по List массив

  // var name = ['Sam', 'Tom', 'Bob', 'Alise', 'Sergey'] необходимо
  // 1 - вывести 'Hello Sam', 'Hello Bob', 'Hello Sergey' в ряд все вывести в одной программе
  // 2 - небходимо добавить имена 'Helen', 'Jorge',
  // 3 - необходимо удалить 'Bob',
  // 4 - дан список var num = [2, 6, 8, 1, 3, 5, 7, 9, 0] необходимо отсортировать список
  // и отдельным принтом вывести список в обратном порядке

  var name = ['Sam', 'Tom', 'Bob', 'Alise', 'Sergey'];

  //var items = name.join(', ');
  //print(items);

  for (var i in name) {
    var a = ' Hello ', b = ',';
    stdout.write(a + i + b);
  }

  print('');
  name.addAll(['Helen', 'Jorge']);
  print(name);

  name.remove('Bob');
  print(name);

  var num1 = [2, 6, 8, 1, 3, 5, 7, 9, 0];
  print(num1.reversed);
  print('');

  //? Задание по Map словарь

  // К пустой Map добавить элементы ключ - фирма а значение - имя, добавить 6 элементов
  // Второе: найти элемент по ключу и поприветствовать по имени
  // Третье: нужно вывести через цикл только ключи элементов и потом вывести только значение ключей

  var farm = {};
  farm.addAll({
    1: 'Tim',
    2: 'Bob',
    3: 'David',
    4: 'Tom',
    5: 'Helen',
    6: 'Samir',
  });
  print("$farm \n");

  for (var a in farm.values) {
    print("Hello $a");
  }
  print('');

  for (var i in farm.keys) {
    print(i);
  }
}
