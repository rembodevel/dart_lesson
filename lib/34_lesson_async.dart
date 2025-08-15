//! Урок 34:
//!        по Dart - Асинхронность и многопоточность
//!        по Flutter - нечего

// Event
// Event Loop
// Event Queue
// Future, Stream, async/await.
// future = будущее
// await ждёт завершения Future
// async делает функцию асинхронной.

Future<String> fetchUserData() {
  return Future.delayed(
      Duration(seconds: 2), () => 'Данные пользователя загружены');
}

void main() async {
  //!
  // fetchUserData().then((data) => print(data));
  // String data = await fetchUserData();
  // print(data);

  //!
  // print('Начало');
  // Future.delayed(Duration(seconds: 1), () => print('Асинхронная операция'));
  // print('Конец');
  // Dart выполняет синхронный код.
  // Когда встречает Future, ставит его в очередь на выполнение после завершения текущего кода.
  // Когда Future завершён, результат помещается обратно в очередь событий.

  //!
  // Future result = costlyQuery(url);
  // result
  //   .then((value) => expensiveWork(value))
  //   .then((_) => lengthyComputation())
  //   .then((_) => print('Done!'))
  //   .catchError((exception) {
  //     /* Handle exception... */
  //   });
  // try {
  //   final value = await costlyQuery(url);
  //   await expensiveWork(value);
  //   await lengthyComputation();
  //   print('Done!');
  // } catch (e) {
  // /* Handle exception... */
  // }

  //!
  Future<void> deleteLotsOfFiles() async {
    await Future.delayed(Duration(seconds: 5));
    print('Файлы удалены');
  }

  Future<void> copyLotsOfFiles() async {
    await Future.delayed(Duration(seconds: 4));
    print('Копирование файла');
  }

  Future<void> checksumLotsOfOtherFiles() async {
    await Future.delayed(Duration(seconds: 2));
    print('Проверка контрольной суммы файла');
    throw Exception('Произошла ошибка');
  }

  //! 1 способ
  await Future.wait([
    deleteLotsOfFiles(),
    copyLotsOfFiles(),
    checksumLotsOfOtherFiles().onError((error, stackTrace) {
      print('Произошла ошибка: $error');
      // Можно здесь выбросить ошибку снова, если нужно
      // throw error!;
    }),
  ]);
  print('');

  //! 2 способ
  try {
    await Future.wait([
      deleteLotsOfFiles(),
      copyLotsOfFiles(),
      checksumLotsOfOtherFiles(),
    ]);
  } catch (e) {
    print('Произошла ошибка');
  }
}
