//todo 1) Создайте три функции:

// serverA() — возвращает "Server A response" через 3 секунды
// serverB() — возвращает "Server B response" через 2 секунды
// serverC() — возвращает "Server C response" через 5 секунд

// В функции main необходимо получить ответ самого быстрого сервера. Для этого используйте Future.any.

Future<String> serverA() async {
  await Future.delayed(Duration(seconds: 3));
  return 'Server A response';
}

Future<String> serverB() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Server B response';
}

Future<String> serverC() async {
  await Future.delayed(Duration(seconds: 5));
  return 'Server C response';
}

// void main() async {
//   print("Ожидаем самого быстрого сервера");

//   String fastest = await Future.any([
//     serverA(),
//     serverB(),
//     serverC(),
//   ]);
//   print(fastest);
// }

//todo 2) Напишите программу, которая имитирует заказ еды:

// Пользователь "заказывает" пиццу (fetchPizza() — выполняется 2 сек.)
// Пока пицца готовится, параллельно готовится напиток (fetchDrink() — выполняется 1 сек.)
// Когда оба заказа готовы, напечатай сообщение: "Your order is ready: Pizza + Drink".
//  Используй Future.wait.
Future<String> featchPizza() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Pizza';
}

Future<String> fetchDrink() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Drink';
}
// void main() async {
//   List<String> response = await Future.wait([featchPizza(), fetchDrink()]);
//   print('Your order is ready: $response');
// }

//todo 3) Создай словарь для хранения цен на различные гаджеты:
// final Map<String, int> products = {
//   'Phone': 500,
//   'Laptop': 1200,
//   'Tablet': 800,
//   'Smartwatch': 300,
// };

// Создай функцию fetchProductPrice(String productName), которая ищет товар и через 1 секунду возвращает его цену, если найдет.
// Если товар не найден — выбрасывает ошибку:
// throw Exception('Product not found: $productName').

// Напишите два варианта решения - через try/catch и через then/catchError.

final Map<String, int> products = {
  'Phone': 500,
  'Laptop': 1200,
  'Tablet': 800,
  'Smartwatch': 300,
};
Future<int> fetchProductPrice(String productName) async {
  await Future.delayed(Duration(seconds: 1)); //
  return products[productName]!;
}

void main() async {
  // I способ
  try {
    int price = await fetchProductPrice('Laptop');
    print('Цена: $price');
  } catch (e) {
    print('Ошибка $e');
  }
  // II способ
  fetchProductPrice('Laptop').then((price) {
    print('Цена: $price');
  }).catchError((error) {
    print("Ошибка: $error");
  });
}
