// TODO
// Напишите класс Order с полями int ID, String item и OrderStatus status. OrderStatus - это enum, который должен
// иметь значения: created, processing, shipping, delivered, canceled. Создайте несколько заказов с различными статусами,
// поместите их в Map<int, Order> orders, где int - уникальный идентификатор заказа.
// Напишите функцию void checkOrder(int id), которая будет принимать в качестве параметра ID заказа, находить его в
// orders и выводить на экран описание товара и его статус.

class Order {
  int id;
  String item;
  OrderStatus status;
  Order(this.id, this.item, this.status);
}

enum OrderStatus {
  created('создан'), // создан
  processing('в обработке'), // в обработке
  shipping('доставляется'), // доставляется
  delivered('доставлен'), // доставлен
  canceled('отменен'); // отменен

  final String name;
  const OrderStatus(this.name);
}

Map<int, Order> orders = {
  1: Order(1, 'Карандаши', OrderStatus.created),
  2: Order(2, 'Бумага A4', OrderStatus.processing),
  3: Order(3, 'Тетради', OrderStatus.shipping),
  4: Order(4, 'Книги', OrderStatus.delivered),
  5: Order(5, 'Ручки', OrderStatus.canceled),
};

void checkOrder(int id) {
  if (orders.containsKey(id)) {
    Order order = orders[id]!;
    print(
        'Заказ: №${order.id}, товар: ${order.item}, статус: ${order.status.name}');
    // .name возвращает строковое имя статуса
    // .value так же есть свое поле у enum
  } else {
    print('Заказ не найден');
  }
}

void main() {
  checkOrder(1);
  checkOrder(2);
  checkOrder(3);
  checkOrder(4);
  checkOrder(5);
  checkOrder(6);
}
