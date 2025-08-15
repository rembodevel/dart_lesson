//! Урок 33:
//!        по Dart - Исключение
//!        по Flutter - нечего

void main() {
  // Создание экземпляра класса Animal
  // Animal animal = Animal();

  // Попытка вызвать метод makeSound у animal 
  // try {
  //   animal.makeSound(); // Этот метод выбрасывает исключение UnimplementedError
  // } catch (e) {
  //   print(e); // Выводим ошибку, если метод не реализован
  // }

  // Запуск функции runProcess, которая вызывает process
  // runProcess();

  // Попытка вызвать функцию checkAge с разными значениями
  try {
    checkAge(1);   // Корректный возраст, будет выведен 
    checkAge(-2);  // Отрицательный возраст, вызовет исключение
  } catch (e) {
    print(e); // Выводит ошибку, если возраст отрицательный
  }
}

// Класс Animal с методом makeSound
class Animal {
  // Метод makeSound выбрасывает исключение, так как не реализован
  makeSound() {
    throw UnimplementedError("Метод не реализован");
  }
}

// Функция process, которая выбрасывает FormatException
void process() {
  try {
    // Генерация исключения FormatException
    throw FormatException("текст ошибки");
  } catch (exception) {
    print('Ошибка поймана внутри process');
    rethrow; // Проброс исключения дальше по стеку вызова
  }
}

// Функция runProcess, которая вызывает process
void runProcess() {
  try {
    process(); // Вызов функции, генерирующей исключение
  } catch (e, stackTrace) {
    // Обработка исключения и вывод трассировки стека
    print('Ошибка поймана внутри runProcess $e');
    print(stackTrace);
  }
}

// собственный класс исключения, которое создаётся при передаче отрицательного возраста
class NegativeNumberException implements Exception {
  String message; // Сообщение об ошибке

  // Конструктор, принимающий сообщение
  NegativeNumberException(this.message);

  // Переопределение метода toString для красивого вывода
  @override
  String toString() {
    return "NegativeNumberException: $message";
  }
}

// Функция проверки возраста
void checkAge(int age) {
  // Если возраст меньше нуля, выбрасываем кастомное исключение
  if (age < 0) {
    throw NegativeNumberException('Возраст не может быть отрицательным');
  }
  // Если всё ок — выводим возраст
  print('$age');
}