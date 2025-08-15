// TODO
//1) Создайте два дочерних класса для Person: Student у которого есть информация об учебном заведении и класс HouseWife
// у которого есть информация о кулинарных навыках. Для родительского класса добавьте метод greeting() - приветствие.
// Не перелопределяте его в дочерних классах, вызовите как есть.
// Для дочерних классов напишите собственные методы, которых нет в родительском - касательно их персональных полей.
// Напишите общий метод, который будет реализован в родительском классе и переопределен в дочерних.

class Person {
  String name;
  int age;
  Person(this.name, this.age);
  greeting() {
    print('Hello');
  }

  person() {
    print('$name, $age');
  }
}

class Student extends Person {
  int cours;

  Student(super.name, super.age, this.cours);
  
  @override
  void person() {
    print('Name: $name, Age: $age');
  }

  void methodStudent() {
    print('Student $name, studying at the $cours department');
  }
}

class HouseWife extends Person {
  String certificate = 'cooking certificate';

  HouseWife(super.name, super.age, this.certificate);

  void methodWife() {
    print('HouseWife $name, I have $certificate');
  }

  @override
  void person() {
    print('Name: $name, Age: $age');
  }
}

void main() {
  Student student = Student('Alice', 25, 2);
  student.greeting();
  student.methodStudent();
  student.person();
  HouseWife houseWife = HouseWife('Alana', 27, 'certificate');
  houseWife.greeting();
  houseWife.methodWife();
  houseWife.person();
}
