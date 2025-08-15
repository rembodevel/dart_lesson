import 'dart:io';

// http://localhost:8080
void main() async {
  final server = await HttpServer.bind(
    //HttpServer.bind(...) — запускает сервер на IP и порту.
    InternetAddress
        .loopbackIPv4, // InternetAddress.loopbackIPv4 — это IP-адрес, который указывает на локальный компьютер.
    8080,
  ); // TODO: допишите реализацию
  print('Сервер запущен на http://${server.address.host}:${server.port}');

  await for (HttpRequest request in server) {
    final method = request.method;
    final path = request.uri.path; // получаем путь из URL

    if (method != 'GET') {
      //TODO: Верните response в виде текста: 'Метод $method не поддерживается. Используйте только GET.'
      request.response
        ..write('Метод $method не поддерживается. Используйте только GET.')
        ..close();
    }

    switch (path) {
      case '/hello': // http://localhost:8080/hello
        request.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType = ContentType.text
          ..write('Добро пожаловать в API!')
          ..close();
        break;

      case '/getUserInfo': // http://localhost:8080/getUserInfo
        // TODO: допишите реализацию, определите statusCode и contentType.
        // Этот путь должен вернуть response в виде JSON:
        // '{"id": 1, "name": "Иван Иванов", "email": "ivan@example.com"}'
        request.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType = ContentType.json
          ..write(
              '{"id": 1, "name": "Иван Иванов", "email": "ivan@example.com"}')
          ..close();
        break;

      case '/userProfileHtml': // http://localhost:8080/userProfileHtml
        // TODO: допишите реализацию, определите statusCode и contentType.
        // Этот путь должен вернуть response в виде JSON:
        // '''
        //     <html>
        //       <head><title>Профиль пользователя</title></head>
        //       <body>
        //         <h1>Иван Иванов</h1>
        //         <p>Email: ivan@example.com</p>
        //       </body>
        //     </html>
        //   '''
        request.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType = ContentType.html
          ..write(
              '''<html> <head><title>Профиль пользователя</title></head><body><h1>Иван Иванов</h1><p>Email: ivan@example.com</p></body></html>''')
          ..close();
        break;

      default:
        // TODO: допишите реализацию дефолтного ответа (ответа по умолчанию), определите statusCode и contentType.
        // Ответ должен быть в виде строки 'Ошибка 404: путь $path не найден.'
        // http://localhost:8080
        request.response
          ..statusCode = HttpStatus.notFound
          ..headers.contentType = ContentType.text
          ..write('Ошибка 404: путь ${request.uri.path} не найден.');
        await request.response.close();
    }
  }
}
