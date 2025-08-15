import 'dart:convert';

class UserOrders {
  final User user;
  final List<Order> orders;

  UserOrders({required this.user, required this.orders});

  factory UserOrders.fromJson(Map<String, dynamic> json) {
    return UserOrders(
      user: User.fromJson(json['user']),
      orders: (json['orders'] as List)
          .map((e) => Order.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'user': user.toJson(),
        'orders': orders.map((e) => e.toJson()).toList(),
      };
}

class User {
  final int id;
  final String name;

  User({required this.id, required this.name});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

class Order {
  final int id;
  final int total;

  Order({required this.id, required this.total});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'total': total,
      };
}


void main() {
  final jsonString = '''
  {
    "user": {"id": 1, "name": "Alice"},
    "orders": [
      {"id": 101, "total": 1550},
      {"id": 102, "total": 100}
    ]
  }
  ''';

  final jsonMap = jsonDecode(jsonString);

  final userOrders = UserOrders.fromJson(jsonMap);

  print('Имя пользователя: ${userOrders.user.name}');
  print('Сумма первого заказа: ${userOrders.orders[0].total}');

  final encodedString = jsonEncode(userOrders.toJson());
  print('Обратно в JSON строку:\n$encodedString');
}

