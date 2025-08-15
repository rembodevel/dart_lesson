// Создайте два класса.
// 1) Продукт (Product) с полями:
// name (наименование продукта)
// price (цена за единицу)

// Переопределите оператор ==, чтобы продукты считались одинаковыми, если совпадают их название и цена.

// 2) Продуктовая корзина (Cart), содержащая:
// _products — словарь (Map), где ключом является объект Product, а значением — количество этого продукта в корзине.

// Переопределите оператор +, чтобы при сложении двух корзин все товары из второй корзины добавлялись в первую.
// Если товар уже есть в первой корзине, его количество увеличивается.
// Если товара нет — он просто добавляется в корзину.
// Для одинаковых товаров итоговая цена должна быть пересчитана, исходя из нового общего количества (цена увеличивается пропорционально количеству).

// Переопределите метод toString, чтобы он выводил содержимое корзины в следующем формате:
// Яблоки (Цена за шт: 100) - 3 шт. (Всего: 300)
// Хлеб (Цена за шт: 50) - 2 шт. (Всего: 100)
// Где Всего — это цена за единицу, умноженная на количество товара.

class Product {
  String name;
  double price;
  Product(this.name, this.price);

  Product operator +(Product other) {
    return Product(name + other.name, price + other.price);
  }

  @override
  String toString() {
    return 'Product($name за шт: $price - )';
  }
}

class Cart {
  final Map<Product, int> _products = {};

  void addProduct(Product product, int quantity) {
    if (_products.containsKey(product)) {
      // Проверяем, есть ли уже продукт в корзине
      _products[product] = _products[product]! +
          quantity; // Увеличиваем количество, если товар уже есть
    } else {
      _products[product] = quantity; // Добавляем новый товар в корзину
    }
  }

// Переопределение оператора + для объединения двух корзин
  Cart operator +(Cart other) {
    Cart newCart = Cart(); // Создаем новую корзину
    newCart._products
        .addAll(_products); // Копируем текущие продукты в новую корзину
    for (MapEntry<Product, int> entry in other._products.entries) {
      if (newCart._products.containsKey(entry.key)) {
        newCart._products[entry.key] =
            newCart._products[entry.key]! + entry.value;
      } else {
        newCart._products[entry.key] = entry.value;
      }
    }
    return newCart;
  }

  //! Отнять одну корзину от другой
  // Cart operator -(Cart other) {
  //   Cart newCart = Cart();
  //   newCart._products.addAll(_products);
  //   for (MapEntry<Product, int> entry in other._products.entries) {
  //     if (newCart._products.containsKey(entry.key)) {
  //       newCart._products[entry.key] =
  //           newCart._products[entry.key]! - entry.value;
  //     } else {
  //       newCart._products[entry.key] = entry.value;
  //     }
  //   }
  //   return newCart;
  // }

  // Для класса Продуктовая корзина (Cart) Переопределите оператор -, чтобы при вычитании двух корзин выполнялась логика:
  // Если товар есть и в первой корзине и во второй корзине, то проверяем количество.
  // 1) Если в первой корзине товара больше, чем во второй, то находим разницу и сохраняем в итоговую корзину.
  // 2) Если в первой корзине товара меньше, чем во второй, то удаляем товар из итоговой корзины.
  // Если в первой корзине нет товара, который есть во второй, то не добавляем его в итоговую корзину.
  // Метод toString для Cart остается таким же.
  Cart operator -(Cart other) {
    Cart newCart = Cart();
    newCart._products.addAll(_products);
    for (MapEntry<Product, int> entry in other._products.entries) {
      if (newCart._products.containsKey(entry.key)) {
        if (newCart._products[entry.key]! > entry.value) {
          // Если в первой корзине товара больше, чем во второй
          // Вычисляем разницу и сохраняем в итоговую корзину
          newCart._products[entry.key] =
              newCart._products[entry.key]! - entry.value;
        } else {
          // Если в первой корзине товара меньше или столько же, сколько во второй
          // Удаляем товар из итоговой корзины
          newCart._products.remove(entry.key);
        }
      }
    }
    return newCart;
  }

  @override
  String toString() {
    return _products.entries
        .map((entry) =>
            "Название: ${entry.key.name} кол-во ${entry.value}шт. Цена ${entry.key.price * entry.value} \n")
        .join();
  }
}

void main() {
  Product apple = Product('Яблоки', 100);
  Product bread = Product('Хлеб', 50);
  Product banan = Product('Банан', 150);

  Cart cart1 = Cart();
  cart1.addProduct(apple, 3);
  cart1.addProduct(bread, 2);

  Cart cart2 = Cart();
  cart2.addProduct(apple, 2);
  cart2.addProduct(bread, 2);
  cart2.addProduct(banan, 4);

  // Cart cart3 = cart1 + cart2;
  // print(cart3);

  Cart cart4 = cart2 - cart1;
  print(cart4);
}
