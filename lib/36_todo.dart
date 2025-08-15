//! Домашнее задание по теме Stream. Цель научиться использовать различные операторы для преобразования потоковых данных.

//! 1)
// Создайте функцию Stream<int> numbers() async* {}. Эта функция должна генерировать поток чисел от 1 до 5.
// С помощью оператора map() преобразуйте числа, которые возвращает функиця numbers(). Каждое число должно быть
// умножено на 2  и выведено на экран.
Stream<int> number() async* {
  for (int i = 0; i <= 5; i++) {
    yield i;
  }
}

//! 2)
// Создайте поток чисел от 1 до 10. Используя оператор .where(), отфильтруйте поток так, чтобы остались только чётные
// числа. Выведи каждое из них в консоль.
void number2() {
  Stream<int> stream = Stream.fromIterable([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
  stream
      .where((n) => n % 2 == 0) // фильтруем и оставим только четные числа
      .map((n) => 'Число: $n') // преобразуем в строку
      .listen((value) {
    print(value); // выводим число
  });
}

//! 3)
// Есть два набора данных: ["A", "B", "C"] и ["D", "E"]. Создайте два отдельных потока и объедините их в один так,
// чтобы сначала шли данные из первого потока, а затем из второго. Используй yield* внутри функции для каждого потока и
// combinedStreams() для их объединения в один поток.

Stream<String> streamFirst = Stream.fromIterable(["A", "B", "C"]);
Stream<String> streamSecond = Stream.fromIterable(["D", "E"]);
Stream<String> combinedStreams() async* {
  // yield* — вставляет весь другой поток внутрь текущего
  yield* streamFirst;
  yield* streamSecond;
}

//! 4)
// Создайте поток чисел от 1 до 10. Пропустите первые 5 значений, а затем возьмите только следующие 3 значения.
// Используйте.skip() и .take(). Выведите результат в консоль.
Stream<int> streamInt = Stream.fromIterable([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);

//! 6)
// Вам дан исходный код, но при выбрасывании Exception (на числе 8 - восемь) обработка оптока через listen() прервертся.
// Исправьте эту проблему. Добавьте try/catch вокруг строк:
// if (i == 8) throw Exception('I hate 8');
// yield i;
// и внутри catch передайте ошибку в Ваш поток через yield* Stream.error(e);

Stream<int> countStream() async* {
  // for (int i = 1; i <= 10; i++) {
  //   await Future.delayed(Duration(seconds: 1));
  //   if (i == 8) throw Exception('I hate 8');
  //   yield i;
  // }
  for (int i = 1; i <= 10; i++) {
    await Future.delayed(Duration(seconds: 1));
    try {
      if (i == 8) throw Exception('I hate 8');
    } catch (e) {
      yield* Stream.error(e);
    }

    yield i;
  }
}

void main() async {
//todo 1)
  number()
      .map(
    (num) => num * 2,
  )
      .listen(
    (event) {
      print('Число умножено на два: $event');
    },
  );

//todo 2)
  number2();

//todo 3)
  // combinedStreams()	Вызывает функцию, которая возвращает объединённый поток из 'A', 'B', 'C', 'D', 'E'
  combinedStreams().listen((value) {
    // .listen(...) Подписывается на этот поток (начинает его "слушать")
    // (value) { print(value); } Анонимная функция: вызывается каждый раз, когда приходит новое значение из потока
    print(value);
  });

// todo 4)
  await for (int val in streamInt.skip(5).take(3)) {
    print(val);
  }
// todo 6)
  countStream().listen(
    (value) => print('Значение: $value'),
    onError: (error) => print('Ошибка: $error'),
    onDone: () => print('Поток завершён'),
  );
}
