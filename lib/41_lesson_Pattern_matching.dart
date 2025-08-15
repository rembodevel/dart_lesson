//! Урок 41:
//!        по Dart - Pattern matching
//!        по Flutter - нечего
//? Определиние:

void main() {
  // int number = 10;
  // if (number case 10) {
  //   // Сопоставление с литералами
  //   print('Number is exactly 10!');
  // }

  // const adminRole = 'admin';
  // var userRole = 'admin';
  // if (userRole case adminRole) {
  //   // Сопоставление с константами
  //   print('Welcome, Admin!');
  // }

  // var currentStatus = Status.success;
  // switch (currentStatus) {
  //   // Пример с enum
  //   case Status.loading:
  //     print('Loading...');
  //   case Status.success:
  //     print('Success!');
  //   case Status.error:
  //     print('Error occurred.');
  // }

  // print(calculateShippingCost(0));
  // print(calculateShippingCost(4));
  // print(calculateShippingCost(18));
  // print(calculateShippingCost(25));

  print(checkTemperature(-70));
  print(checkTemperature(-40));
  print(checkTemperature(15));
  print(checkTemperature(50));
}

enum Status { loading, success, error }

//* Реляционный паттерн ==, !=, <, >, <=, и >=
double calculateShippingCost(double weight) {
  return switch (weight) {
    <= 0 => 0, // если вес меньше или равен 0 кг
    < 5 => weight * 200, // если вес меньше 5 кг
    < 20 => weight * 150, // если вес меньше 20 кг
    _ => weight * 100, // если вес 20 кг и больше
  };
}

//* Логический паттерн ||-или, &&-и.
String checkTemperature(int temp) {
  return switch (temp) {
    < -50 || > 60 => "Неверная температура", // меньше -50 или больше 60
    >= -50 && < 0 => "Очень холодно", // от -50 до -1
    >= 0 && < 30 => "Комфортная погода", // от 0 до 29
    _ => "Жарко" // 30 и выше
  };
}
