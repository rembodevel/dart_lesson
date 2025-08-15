// Тема: Паттерн - Singleton
class NetworkConnection {
  // Класс реализующий подключение к сети
  static final NetworkConnection? _instance = null;
  static NetworkConnection? _internal() {
    if (_instance != null) {
      return _instance;
    } else {
      return NetworkConnection();
    }
  } // приватный конструктор
}

void main() {
  NetworkConnection? networkConnection = NetworkConnection._internal();
  print(networkConnection);
}
