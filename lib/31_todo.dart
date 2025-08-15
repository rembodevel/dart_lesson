// 1) Напишите расширение для класса double, которое округляет число до заданного количества знаков после запятой.
//    Например: 3.14159.roundTo(2) должно вернуть 3.14.
// 2) Напишите расширение для String, которое транслитерирует строку с кириллицы на латиницу. Например Привет,
//    мир = Privet, mir. (Нужно составить собственный словарь соответствия символов на кириллице - символам на латинице.
//    Пример: Map<String, String> vocabulary = {"a":"а", "б":"b", ...};)
import 'dart:math';

extension on double {
  double roundTo(int place) {
    //? Первый способ
    double factor = pow(10, place).toDouble();
    return (this * factor).round() / factor;
    //? Второй способ
    // var factor = toString().split(".");
    // String str = "${factor[0]}.${factor[1].substring(0, place)}";
    // return double.parse(str);
  }
}

extension on String {
  static Map<String, String> vocabulary = {
    "а": "a",
    "б": "b",
    "в": "v",
    "г": "g",
    "д": "d",
    "е": "e",
    "ё": "yo",
    "ж": "zh",
    "з": "z",
    "и": "i",
    "й": "y",
    "к": "k",
    "л": "l",
    "м": "m",
    "н": "n",
    "о": "o",
    "п": "p",
    "р": "r",
    "с": "s",
    "т": "t",
    "у": "u",
    "ф": "f",
    "х": "kh",
    "ц": "ts",
    "ч": "ch",
    "ш": "sh",
    "щ": "sch",
    "ъ": "",
    "ы": "y",
    "ь": "",
    "э": "e",
    "ю": "yu",
    "я": "ya",
    "А": "A",
    "Б": "B",
    "В": "V",
    "Г": "G",
    "Д": "D",
    "Е": "E",
    "Ё": "Yo",
    "Ж": "Zh",
    "З": "Z",
    "И": "I",
    "Й": "Y",
    "К": "K",
    "Л": "L",
    "М": "M",
    "Н": "N",
    "О": "O",
    "П": "P",
    "Р": "R",
    "С": "S",
    "Т": "T",
    "У": "U",
    "Ф": "F",
    "Х": "Kh",
    "Ц": "Ts",
    "Ч": "Ch",
    "Ш": "Sh",
    "Щ": "Sch",
    "Ъ": "",
    "Ы": "Y",
    "Ь": "",
    "Э": "E",
    "Ю": "Yu",
    "Я": "Ya",
  };
  String toLatin() {
    // Проходим по каждому символу строки и заменяем его на соответствующий латинский символ
    String result = '';
    for (int i = 0; i < length; i++) {
      String char = this[i];
      // Если символ есть в словаре, заменяем его, иначе оставляем как есть
      result += vocabulary[char] ?? char;
    }
    return result;
  }
}

void main() {
  // 1.
  double num = 3.14159;
  print(num.roundTo(2));
  print(num.roundTo(4));

  // 2.
  String text = 'Привет мир!';
  String text2 = text.toLatin();
  print(text2);

  // 3.
  Person person = Person('Alice', 1996);
  person.name;
  person.age;
  print(person.credentials);
}

// 3) Напишите расширение PersonCredentials для класса Person, которое добавит вычисление credentials (логина и пароля)
//    для Person.
// В credentials реализуйте генерацию логина и пароля по следующим правилам:
// Логин формируется из имени (name) в нижнем регистре и года рождения (год рождения = текущий год - возраст).
// Пароль рассчитывается как произведение возраста и текущего года.
// Логин и пароль объединяются через двоеточие (:).
// В main создайте несколько объектов Person и выведите их credentials в консоль.

class Person {
  String name;
  int age;

  Person(this.name, this.age);
}

extension PersonCredentials on Person {
  String get credentials {
    int year = DateTime.now().year; // Получаем текущий год
    int brith = year - age; // Вычисляем год рождения

    String login = name.toLowerCase() +
        brith
            .toString(); // Генерируем логин: имя в нижнем регистре + год рождения
    int password = age * year; // Генерируем пароль: возраст * текущий год

    return '$login:$password';
  }
}
