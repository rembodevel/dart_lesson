// TODO
// 2) Создайте абстрактный класс Transport (Транспортное средство)
// В нем должны быть:
// Абстрактное свойство String brand (бренд транспорта).
// Абстрактный метод void move() (описывает, как транспорт движется).
// Обычный метод describe() — выводит информацию о транспорте (например, "Это транспорт марки: $brand").

// Создайте абстрактный интерфейс Fuelable  с методом refuel()— который отвечает за заправку транспорта. Велосипед — не
// заправляется, а машина — да.
// Реализуйте этот интерфейс для машины.
// В main() создайте  List<Transport> transports. наполните его различными транспортными средствами разнообразных марок.
// пройдите по списку и выводите на экран описание транспорта, способ его движения и, если транспорт может заправляться
// (проверка) - то выводить информацию о том, что транспорт был заправлен.

abstract class Transport {
  String brand;
  Transport(this.brand);
  void move(); // описывает, как транспорт движется
  describe() {
    print('Это транспорт марки: $brand');
  }

  parking() {
    print('Парковаться ');
  }
}

abstract interface class Fuelable {
  closeBag();
  refuel(); // отвечает за заправку транспорта. Велосипед — не заправляется, а машина — да.
}

class Bicycle extends Transport {
  Bicycle(super.brand);
  @override
  void move() {
    print("$brand движется за счет кручения педалей.");
  }
}

class Car extends Transport implements Fuelable { // implements - реализация
// Transport implements Fuelable - класс Транспорт реализует интерфейс Fuelable
  Car(super.brand);
  @override
  void move() {
    print("$brand движется за счет двигателя.");
  }

  @override
  refuel() {
    print("$brand был заправлен топливом.");
  }

  @override
  closeBag() {
    print('Закрыть баг');
  }
}

void main() {
  List<Transport> transports = [
    Bicycle('Ural'),
    Car('BMW'),
    Car('Lada'),
  ];

  for (Transport transport in transports) {
    transport.describe();
    transport.move();
    if (transport is Fuelable) {
      (transport as Car).refuel();
    }
  }
}
