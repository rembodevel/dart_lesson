//! Урок 27:
//!        по Dart - Переопределение операторов
//!        по Flutter - нечего
// + Сложение
// - Вычитание
// * Умножение
// / Деление
// ~ Побитовая инверсия
// ==  Проверка на равенство
// <, >, <=, >=  Сравнение
// [] и []=  Доступ к элементу по индексу
// ^, &, ` `
// <<, >>  Побитовые сдвиги
// unary-  Унарный минус

// Оператор == требует переопределения hashCode. Если вы переопределяете ==, обязательно переопределяйте hashCode,
// чтобы ваш объект корректно работал в коллекциях (Set, Map).

class Vector {
  int x;
  int y;
  Vector(this.x, this.y);

  Vector operator +(Vector other) {
    return Vector(x + other.x, y + other.y);
  }

  Vector operator -(Vector other) {
    return Vector(x - other.x, y - other.y);
  }

  @override
  bool operator ==(Object other) {
    if (other is! Vector) {
      return false;
    }
    if (x == other.x && y == other.y) {
      return true;
    }
    return false;
  }

  @override
  //int get hashCode => x.hashCode ^ y.hashCode;
  int get hashCode => Object.hash(x, y);

  @override
  String toString() {
    return "Вектор равен ($x, $y)";
  }
}

void main() {
  Vector vector = Vector(5, 7);
  Vector vector2 = Vector(4, 8);
  print(vector + vector2);
  print(vector - vector2);
  print(vector == vector2);

  Vector vector3 = Vector(5, 5);
  Vector vector4 = Vector(5, 5);
  print(vector3 == vector4);
}
