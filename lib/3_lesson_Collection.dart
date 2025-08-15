//! Урок 3:
//!        по Dart - Коллекции List массив, SET-множество, Map-словарь.
//!        по Flutter - нечего

//? Определение:

void main() {
  //! List массив
  //List<int> name = [4, 45, 557, 589, 57];
  //List<int> name2 = [47, 89, 63, 47, 32];
  var num = [42, 15, 44, 55, 48];
  num[1] = 100; // заменить 1 индекс
  num.sort(); // сортировка
  num.removeAt(0); // удаление первого элемента
  num.removeLast(); // удаление последного элемента
  num.removeRange(1, 3); // удаление интервала от 1 индекса до 3 индекса
  //num.retainAll([3, 4, 5]); // оставляет только те элементы, которые есть в списке
  num.clear(); // очистка массива
  //num.sublist(1, 3).sort(); // сортировка подсписка с индексом 1 по 3 включительно
  num.addAll([200, 300, 400]); // добавление массива у в конец в списке num
  num.insert(2, 1996); // вставка число 1196 на позицию 2 не по индексу
  print('');

  //! Set множество
  //Set<String> set1 = {};
  //var set2 = <String>{};
  //var set3 = {};
  //var names = {'Sam', 'Tom', 'Bob', 'Sam', 'Tom'};
  // print(names.elementAt(2)); // вывести 3- по индексу элемент
  // names.add('Helen'); // добавить элемент в список names
  // names.add('Jorge'); // добавить элемент в список names
  // names.remove('Bob'); // удалить элемент ('Bob') в список names
  //print(names.contains('Sam')); // проверка есть ли этот элемент "true, false"

  //! Map словарь
  Map<int, String> namesMap = {1: 'Sam', 2: 'Tom', 3: 'Bob'};
  //print(namesMap[2]); // Выведит на консоль второй элемент то есть 'Tom'
  //namesMap[2] = 'Helen'; // Заменит второй элемент 'Тоm' на 'Helen'
  //namesMap.remove(3); // удаление третьего элемента
  //print(namesMap.values.length); // длина количество элементов

  //перебор словаря
  for (var key in namesMap.keys) {
    print('Key: $key Value: ${namesMap[key]}');
  }
}
