// TODO
// 1) Упражнение на приведение типов данных для пользовательских классов. Для работы используйте классы, которые
//    создавали в рамках прошлого домашнего задания - Shape, Circle, Square.

// Определить тип объекта с помощью is и привести тип.
// Задание: Создайте список объектов типа Shape - List<Shape>, который содержит как объекты типа Circle, так и Square.
// Пройдитесь по списку в цикле и для каждого объекта:

// -Определите его реальный тип с помощью оператора is.
// -Если это Circle, приведите его к типу Circle и вызовите метод, который есть только у класса Circle (например,
//  showCircleRadius() - вывести радиус круга).
// -Если это Square, аналогично вызовите метод, который есть только у Square. (например showSquareSideLength() - вывести
//  длину одной стороны квадрата).
// -Используйте оператор as для приведения типа.

class Shape {}

class Circle extends Shape {
  int radius;
  Circle(this.radius);
  showCircleRadius() {
    print('Радиус круга $radius');
  }
}

class Square extends Shape {
  int wid;
  Square(this.wid);
  showSquareSideLength() {
    print('Длина стороны квадрата $wid');
  }
}

void main() {
  List<Shape> shapes = [
    Circle(3),
    Square(5),
    Circle(7),
  ];

  for (Shape shape in shapes) {
    if (shape is Circle) {
      shape.showCircleRadius();
    } else if (shape is Square) {
      shape.showSquareSideLength();
    }
  }
}
