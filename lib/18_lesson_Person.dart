class Person {
  String name;
  int age;
  int _stress;

  Person(this.name, this.age, this._stress);

  void _changeStress(int value) {
    // Приватный метод который измеряет уровень стресс
    _stress += value;
    if (_stress < 0) {
      _stress = 0;
    }
  }

  void addTask() {
    _changeStress(10);
    print('Добавим задачу. Уровень стресса равна $_stress');
  }

  void completeTask() {
    _changeStress(-10);
    print('Выполнено задача. Уровень стресса $_stress');
  }
}

void main() {
  Person alina = Person('Alina', 25, 3);
  alina._changeStress(5);
}
