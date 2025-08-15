//! Урок 30:
//!        по Dart - Enum (Перечисления)
//!        по Flutter - нечего

enum Week {
  Monday,
  Tuesday,
  Wednesday,
  Thursday,
  Friday,
  Saturday,
  Sunday,
}

String checkWeekDay(Week day) {
  switch (day) {
    case Week.Sunday:
    case Week.Saturday:
      return 'Выходной';
    default:
      return 'Рабочий день';
  }
}

void main() {
  print(checkWeekDay(Week.Monday));
  print(checkWeekDay(Week.Sunday));
}
