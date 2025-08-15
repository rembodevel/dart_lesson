//todo 1: Расчёт среднего балла с обработкой Null и FormatException
// Напишите функцию calculateAverage(List<String?> grades).
// Функция получает список оценок в виде строк, которые могут быть null или нечисловыми, и выводит средний балл.
// Преобразуя элементы списка в числа, игнорируя null, обработайте ошибки:

// - если элемент null — пропустите;
// - если FormatException — выведите "Некорректный формат оценки" и продолжайте работу;
// - если нет ни одной корректной оценки — выведите "Нет данных для расчёта"

// Пример №1 строки и результат, который нужно получить:
// calculateAverage(["5", null, "4", "abc", "3"]);
// Вывод:
//  Некорректный формат оценки
//  Средний балл: 4.0

// Пример №2
// calculateAverage(["abc", null]);
// Вывод:
//  Некорректный формат оценки
//  Нет данных для расчёта

calculateAverage(List<String?> grades) {
  List<double> validGrades = []; // Список для корректных чисел

  for (String? grade in grades) {
    if (grade == null) continue;

    try {
      validGrades.add(double.parse(grade)); // Добавляем только корректные
    } on FormatException {
      print("Некорректный формат оценки");
    }
  }

  if (validGrades.isEmpty) {
    print("Нет данных для расчёта");
  } else {
    double sum = validGrades.reduce((a, b) => a + b); // reduce = суммирование
    double average = sum / validGrades.length;
    print("Средний балл: ${average.toStringAsFixed(1)}");
  }
}

//todo Задание 2: Конвертация валюты с finally
// Напишите функцию convertCurrency(String amount) для конвертации рублей в доллары (курс фиксированный в виде константы).
// Используйте try-catch-finally для безопасной обработки ввода пользователя.
// Обработка ошибок:
// - если строка не может быть преобразована в double, вывести: "Ошибка ввода суммы".
// В finally — всегда выводить: "Конвертация завершена"

convertCurrency(String amount) {
  const double dollar = 86.15;
  try {
    double number = double.parse(amount);
    print('$number долларов = ${dollar * number} рублей');
  } catch (e) {
    print("Ошибка ввода суммы");
  } finally {
    print("Конвертация завершена");
  }
}

void main() {
  calculateAverage(["5", null, "4", "abc", "3"]);
  print('');

  calculateAverage(["abc", null]);
  print('');

  convertCurrency('100');
}
