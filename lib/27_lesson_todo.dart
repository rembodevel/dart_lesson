//todo 1. Создайте обобщённый класс DataStorage<T>, который хранит элементы любого типа в списке.
// Реализуйте методы:
// void addItem(T item) — добавляет элемент в хранилище.
// T getItem(int index) — возвращает элемент по индексу.
// List<T> getAllItems() — возвращает все элементы.
 
class DataStorage<T> {
  List<T> list = [];

  void addItem(T item) {
    // добавляет элемент в хранилище.
    list.add(item);
  }

  void getItem(int index) {
    // возвращает элемент по индексу.
    list.indexOf(index as T);
  }

  List<T> getAllItems() {
    // возвращает все элементы.
    return List<T>.from(list);
  }
}

void main() {
  DataStorage dataStorage = DataStorage();
  dataStorage.list;
  dataStorage.addItem(1);
  dataStorage.addItem(4);
  dataStorage.addItem('Строка');
  print(dataStorage.getAllItems());


   List<Animal> animals = [
     Animal('Dog', 15),
     Animal('Cat', 7),
     Animal('Horse', 40),
   ];
   Animal biggest = findBiggest<Animal>(animals);
   print('Самая тяжелое животное: ${biggest.name} с весом ${biggest.weight}');
}

//todo) 2. T findBiggest<T extends Comparable<T>>(List<T> items) используя сигнатуру напишите обощенный метод для поиска
// самого тяжелого животного (используйте класс Animal ).

class Animal implements Comparable<Animal> { // <--- Ваш класс Animal должен переопределать метод compareTo
//  из интерфейса Comparable
  String name;
  int weight;
  Animal(this.name, this.weight);
  
  @override
  int compareTo(other) { // <--- здесь переопределен метод compareTo, который позволяет сравнивать животных по весу
    if (weight > other.weight) {
      return 1;
    } else if (weight == other.weight) {
      return 0;
    } else {
      return -1;
    }
  }
}

T findBiggest<T extends Comparable<T>>(List<T> items) { // <--- сигнатура (подпись) метода пердполагает, 
// что класс T реализует интерфейс Comparable. 
  T biggest = items.first;
  for (T item in items) {
    // Перебираем все элементы списка
    if (item.compareTo(biggest) > 0) {
      // Если текущий элемент больше сохраненного, обновляем biggest
      biggest = item;
    }
  }
  return biggest;
}

// void main() {
//   List<Animal> animals = [
//     Animal('Dog', 15),
//     Animal('Cat', 7),
//     Animal('Horse', 40),
//   ];
//   Animal biggest = findBiggest(animals);
//   print('Самая тяжелое животное: ${biggest.name} с весом $biggest');
// }


//todo 3. Ответьте на вопрос: для чего нужны ограничения обобщений (F-bounds или F-границы)?

// Ограничения обобщений (F-bounds) используются, когда мы хотим, чтобы параметр типа (T) наследовался от определенного
// класса или реализовывал определенный интерфейс. Это позволяет нам гарантировать, что обобщенный тип поддерживает
// нужные методы и свойства.

// Ограничения обобщений полезны, когда:

// 1 Мы хотим использовать методы или свойства определенного типа внутри обобщенного класса.

// 2 Нужно заставить обобщенный параметр соответствовать определенному интерфейсу или суперклассу.

// 3 Мы хотим ограничить возможные типы, которые можно подставить в обобщенный параметр.