// TODO
// Работа с коллекциями в Dart. List<Object>.
// 1) Создать два класса:
// Course – класс, описывающий учебный курс (название, преподаватель, длительность в неделях). Course может быть null.
// Student – класс, описывающий студента (имя, возраст, средний балл, курс, который он проходит).
// 2) Создать список студентов, каждый из которых записан на определенный курс.
// 3) Заполнить список студентов данными, используя методы add(), addAll().
// 4) Вывести список студентов, используя метод forEach(print).
// 5) Используя метод where() найти и вывести всех студентов, проходящих курс Mathematics (любой из созданных).
// 6) Используя метод sort() отсортировать студентов по среднему баллу в порядке убывания и вывести на экран имя, курс, средний балл.
// 7) Используя метод first и last вывести на экран лучшего и худшего студента курса (самый высокий средний балл и самый низкий балл).
// 8) Удалить студента под номером 2 с помощью removeAt().
// 9) Удалить всех студентов со средним баллом ниже 5.
// 10) С помощью contains узнать есть ли в списке определенный студент и с помощью indexWhere вывести его позицию.
// contains()
// equal()

class Course {
  String name;
  String teacher;
  int durationWeeks;

  Course(this.name, this.teacher, this.durationWeeks);
  // Перезаписываем наш класс в строку.
  // @override
  // String toString() {
  //   return name; // Упрощенный вывод курса
  // }
}

class Student {
  String name;
  int age;
  int averageGrade;
  Course? course; // Курс может быть null

  Student(this.name, this.age, this.averageGrade, [this.course]);

  // Перезаписываем наш класс в строку.
  @override
  String toString() {
    return "$name, Курс: ${course?.name ?? "Без курса"}, Средний балл: $averageGrade";
  }
}

void main() {
  Course mathCourse = Course('Mathematics', "Анна", 12);
  Course dartCourse = Course('Dart', "Анна", 12);

  List<Student> students = [
    Student("Анна", 22, 4, mathCourse),
    Student("Рамазан", 25, 11, mathCourse),
    Student("Алина", 21, 15, dartCourse),
    Student("Тимур", 21, 9, mathCourse),
  ];

  // Вывод список студентов
  List<Student> mathStudents = students
      .where((student) => student.course?.name == "Mathematics")
      .toList();
  print("Студенты, записанные на курс Mathematics: ");
  for (var s in mathStudents) {
    print(s.name);
  }

  students.sort((student1, student2) =>
      student2.averageGrade.compareTo(student1.averageGrade));
  students.forEach(print);
  print(students.first);
  print(students.last);
  print('\n');
  print(students.removeAt(1));
  print(students);
  print('\n');
  students.removeWhere(
      (item) => item.averageGrade < 5); //((item) => item.length == 3)
  print(students);
  //students.indexWhere(test);

  // print("Студенты, отсортированные по среднему баллу (по убыванию):");
  // students.forEach(print);

  // print("\nСписок студентов после удаления:");
  // students.forEach(print);
}
