// 1. Напишите функцию, которая имеет два входящих параметра - name строкового типа и необязательный параметр age
//    целочисленного типа по умолчанию равный 0. Эта функция должна выводить на консоль строку: "Привет! Меня зовут
//    <значение параметра name>. Мой возраст <значение параметра age>."  - если заданы значения и для name и для age.
//    Если же значение параметра age не передано - выводить только "Привет! Меня зовут <значение параметра name>."
void user(String name, {int age = 0}) {
  if (age > 0) {
    print('Имя: $name, возраст: $age');
  } else {
    print('Имя: $name');
  }
}

// 2. Напишите функцию, которая принимает список целых чисел и возвращает их сумму. Вызовите эту функцию из другой
//    функции, которая выводит на консоль текст: "Сумма чисел <перечисление всех чисел из списка через ,> равна
//    <результат вычислений первой функции>."

int listSum(List<int> num) {
  // return num.fold(0, (sum, num) => sum + num);
  int sum = 0;
  for (int i in num) {
    sum = sum + i;
  }
  return sum;
}

void printSum(List<int> nums) {
  int sum = listSum(nums);
  String numString =
      nums.join(','); // Преобразует каждый элемент в строку и объединяет строки
  print("Сумма чисел $numString равна $sum");
}

// 3. Используя класс Animal из прошлых уроков, напишите функцию, которая принимает обязательный параметр список животных
//    и необязательный параметр - любимое животное. Если необязательный параметр указан, функция должна найти и вернуть
//    номер позиции любимого животного в списке. Если не указан, то вернуть последнее животное из списка.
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

int myAnimal(List<Animal> allAnimals, {Animal? fawAnimal}) {
  if (fawAnimal != null) {
    int index = allAnimals.indexOf(fawAnimal);
    return index;
  } else {
    int index = allAnimals.indexOf(allAnimals.last);
    return index;
  }
}

// 4. Напишите функцию, которая в качестве входящего параметра принимает функцию и два числа. Функция, которая является
//    входящем параметром должна выполнять арифметические операции с числами: сложение, вычитание, умножение. А основная
//    функция должна выводить информацию об этой арифметической операции и результат ее выполнения.
void numbs(
  int a,
  int b,
  int Function(int, int) operation,
) {
  operation(a, b);
}

int mult(int a, int b) {
  int i = a * b;
  print('Умножение двух чисел $a и $b, равна $i');
  return i;
}

int minus(int a, int b) {
  int i = a - b;
  print('Вычитание двух чисел $a и $b, равна $i');
  return i;
}
// 5. Напишите класс для описания параллелепипеда. Поля класса должны быть: длины сторон, площадь поверхности
//    параллелепипеда, объем параллелепипеда. напишите функцию, которая принимает длины сторон будущего параллелепипеда,
//    вычисляет площадь поверхности и объем параллелепипеда, создает объект параллелепипеда и возвращает его.

class Parallelepiped {
  int length; // длина
  int width; // ширина
  int height; // высота
  int? square; // площадь
  int? volume; // объем

  Parallelepiped(this.length, this.width, this.height, this.square, this.volume);

  // Вы написали метод внутри класса. А по заданию нужно написать отдельную функцию, 
  //которая вернет объект параллелепипед с уже рассчитанными площадб и объемом. 

  // void calculation() {
  //   dynamic square = 2 * (length * width + width * height + height * length);
  //   dynamic volume = length * width * height;
  //   print('Площадь параллелепипеда: $square и объем параллелепипеда $volume');
  // }
}

Parallelepiped createParallelepipedWithVolumeAndSquare(int length, int width, int height) {
  int square = 2 * (length * width + width * height + height * length);
  int volume = length * width * height;
  return Parallelepiped(length, width, height, square, volume);
}

void main() {
  // 1.
  user('Alice');
  user('John', age: 18);

  // 2.
  List<int> numbers = [12, 15, 15];
  printSum(numbers);

  // 3.
  Animal cat = Animal('Cat', 9);

  List<Animal> allAnimals = [Animal('Dog', 17), cat, Animal('Sheep', 17)];
  print(myAnimal(allAnimals));
  print(myAnimal(allAnimals, fawAnimal: cat));

  // 4.
  numbs(4, 5, (a, b) {
    int i = a + b;
    print('Сложение чисел: $a и $b, $i');
    return i;
  });

  numbs(
    8,
    7,
    minus,
  );
  numbs(
    7,
    3,
    mult,
  );

  // 5.
  Parallelepiped parallelepiped = createParallelepipedWithVolumeAndSquare(4, 5, 7);
  print('Площадь параллелепипеда: ${parallelepiped.square} и объем параллелепипеда ${parallelepiped.volume}');
}
