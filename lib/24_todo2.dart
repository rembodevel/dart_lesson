//TODO
//В Dart фабричный конструктор может возвращать не обязательно сам экземпляр того класса, в котором он определён,
// а экземпляр любого подкласса (подтипа). Это удобно, когда нам нужно решить, какой конкретный подкласс создать,
// исходя из каких-то условий.

//Напишите родительский класс Shape - геометрическая фигура. Задайте ему метод describe() - он должен выводить текст
//"Геометрическая фигура". Создайте два дочерних класса - Square (квадрат) и Circle (круг). И напишите фабричный
//конструктор, который будет принимать входящий параметра String type - и и сходя из его значений определять объект
//какого подкласса надо вернуть пользователя. Если type == "circle" - возвращайте Circle(). Если type == "square" -
//возвращайте Square().
//Создайте по одному экземпляру обоих классов и вызовите у них метод describe.

class Shape {
  String type;
  Shape(this.type);

  void describe() {
    print('Геометрическая фигура');
  }

  factory Shape.fromType(String type) {
    //!fromType (от типа) собств. название можно что угодно написать  
    if (type == "circle") {
      return Circle(type);
    } else if (type == "square") {
      return Square(type);
    } else {
      throw ArgumentError("Неизвестный тип фигуры: $type");
    }
  }
}

class Square extends Shape {
  Square(super.type);

  @override
  void describe() {
    print('Square');
  }
}

class Circle extends Shape {
  Circle(super.type);

  @override
  void describe() {
    print('Circle');
  }
}

void main() {
  Shape square = Shape.fromType("square");
  square.describe();
  Shape circle = Shape.fromType('circle');
  circle.describe();

  print(square is Square); // true
  print(circle is Circle); // true
}
