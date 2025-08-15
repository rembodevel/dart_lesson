//! Урок 22:
//!        по Dart - Константы и константные конструкторы классов (Продолжение)
//!        по Flutter - нечего

// Тема: Статические параметры и методы классов
//  Следующая Тема: Публичные конструкторы

// Приложение общается сервером через API  обмен файлами с помощью JSON

class DateUtils {
  static DateTime fromStringToDate(String dateString) {
    // принимаем строку и возвращаем DateTime
    return DateTime.parse(dateString);
  }

  static String fromDateToString(DateTime dateTime) {
    return dateTime.toUtc().toIso8601String();
  }
}

class Response {
  int id;
  String name;
  DateTime createdAt;
  DateTime updatedAt;

  Response(this.name, this.id, this.createdAt, this.updatedAt);
}

void main() {
  final createdAt = "2025-03-11T12:34:56Z";
  final updatedAt = "2025-03-11T15:00:00Z";
  Response response = Response(
      'Alic',
      125,
      DateUtils.fromStringToDate(createdAt),
      DateUtils.fromStringToDate(updatedAt));

  print(response);
}
 //! Singleton - паттерн нужна для подключение к бд, подключение к интернету 

// {
//   "id": 123,
//   "name": "Sample Item",
//   "createdAt": "2025-03-11T12:34:56Z",
//   "updatedAt": "2025-03-11T15:00:00Z"
// }

//Это JSON - ответ API, по сути это все строка (STRING)

