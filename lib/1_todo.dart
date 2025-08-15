//TODO
//? Определение:

// Задание:
// 'Меня зовут _____, мне ___ лет. Я живу ___ улице __ № дома'
// Создать два числа и сравнить (==) между собой ответ буде в виде bool переменной

void main() {
    String name0 =
      'Меня зовут Рамазан, мне 28 лет. Я живу на улице Амира Темура, дом № 7';
  print('$name0 \n');

  int a = 12, b = 15;
  bool c = a == b;
  print(c);
  // Объявите три переменных для хранения имени, возраста и роста человека.
  // Для имени используйте тип String, для возраста - тип int, а для роста - тип double (значение в метрах).
  // Выведите значения констант на консоль:
  String name = 'Ramazan';
  int age = 28;
  double height = 1.72;
  print('Name $name \n Age $age \n Height $height');
  print('');

  // Переменные String, int, double, bool
  final i = -34;
  int num = 4;
  String tip = 'R';
  double ci = 23.093433;
  bool yes = true;
  const masiv = [15, 125, 648, 977];

  print('$i \n $num \n $tip \n $ci \n $yes \n $masiv');
  print('\n');

  // Переменная dynamic
  dynamic name1 = "Tom";
  print(name1);
  name1 = 45;
  print(name1);
  print('\n');

  // Переменная final
  final String res;
  res = 'Moskva';
  print(res);
  print('\n');

  //Переменная const
  const catName = 'murka';
  print(catName);
  print('\n');
}