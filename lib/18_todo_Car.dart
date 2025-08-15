// TODO 2.
// Управление топливом в автомобиле
// Напишите класс Car (машина), который во время поездки расходует топливо.

// Требования:
// • Константа fuelPerKm равная 3 (расход топлива в литрах на километр).
// • Приватное поле _fuelLevel, хранящее текущий уровень топлива.
// • Публичный метод refuel(int amount), который добавляет топливо в бак и выводит текст:
// print("Заправлено $amount литров. Текущий уровень топлива: $_fuelLevel л.");
// • Публичный метод drive(int distance), который расчитывает сколько нужно потратить  топлива на заданное расстояние:
// int amount = distance * fuelPerKm и вызывает _consumeFuel(int amount).
// Если в баке топлива хватает, то выводит текст:
// print("Проехали $distance км. Потрачено $amount литров топлива.");
// Если топлива не хватит на заданное расстояние, то выводит текст:
// print("Не смогу проехать $distance км. Низкий уровень топлива: $_fuelLevel л");
// • Приватный метод _consumeFuel(int amount), который уменьшает уровень топлива на значение amount.

void main() {
  Car car = Car(
    "BMW",
    7,
  ); // (название машины, топливо в машине, уровень топливо)
  car.refuel(7); // добавляем топливо в бак
  car.drive(10); // прописываем сколько км проехала машина
  //car._consumeFuel(10);
}

class Car {
  String name; // название машины
  //int fuel; // топливо
  static const int _fuelPerKm =
      3; // расход топливо на километр // 3 литра на 1 км
  int _fuelLevel; // уровень топливо

  Car(
    this.name,
    this._fuelLevel,
  );

  void refuel(int amount) {
    // метод который добавляет топливо в бак (refuel - заправка)
    _fuelLevel = amount + _fuelLevel;
    print("Заправлено $amount литров. Текущий уровень топлива: $_fuelLevel л.");
  }

  void drive(int distance) {
    // метод который расчитывает сколько нужно потратить топлива на заданное расстояние
    // (drive - проезжает)
    int amount = distance * _fuelPerKm;
    // int remains = _fuelLevel - amount; // остаток топливо после движение
    int amounts = amount - _fuelLevel;
    _consumeFuel(amount);
    if (_fuelLevel > 0) {
      print(
          "Проехали $distance км. Потрачено $amount литров топлива. Осталось в баке $_fuelLevel л.");
    } else {
      print(
          "Не смогу проехать $distance км. Низкий уровень топлива: $_fuelLevel л. Чтобы проехать нужно $amounts л.");
    }
  }

  void _consumeFuel(int amount) {
    // метод который уменьшает уровень топлива на значение amount.
    // приватный метод _consumeFuel - потребляет топливо
    // amount - кол-во
    _fuelLevel = _fuelLevel - amount;
    if (_fuelLevel < 0) {
      _fuelLevel = 0;
    }
    //print('');
  }
}
