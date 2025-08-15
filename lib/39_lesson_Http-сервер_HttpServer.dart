//! Урок 39:
//!        по Dart - Работа с протоколом http
//!        по Flutter - нечего

//? Определение:
// Http-сервер HttpServer - это сервер, который обрабатывает HTTP-запросы и отправляет HTTP-ответы.
// Он может быть использован для создания веб-приложений, API и других сетевых приложений.
// Http-серверы могут работать на различных протоколах, таких как HTTP/1.1, HTTP/2 и т.д.
// Они могут быть использованы для обработки запросов от клиентов, таких как браузеры, мобильные приложения и другие серверы.
// Http-серверы могут быть настроены для работы с различными типами данных, такими как HTML, JSON, XML и т.д.
// Они могут быть использованы для обработки запросов на чтение и запись данных, а также для выполнения различных операций,
// таких как аутентификация, авторизация и т.д.
// Http-серверы могут быть использованы для создания RESTful API, которые позволяют клиентам взаимодействовать с
// сервером через HTTP-запросы.

import 'dart:io';

// Стандартный HTTP-порт — 80, но он требует прав администратора.
// 8080 — свободный, не требует root-доступа, и почти всегда открыт.
// 443 — защищенный, используется для HTTPS.
// 3000, 5000, 8000 — часто используются для разработки и тестирования приложений.
// 8080 — это порт, который часто используется для разработки и тестирования веб-приложений.
// Он не требует прав администратора и обычно открыт в брандмауэрах.
void main() async {
  final server = await HttpServer.bind(
    //HttpServer.bind(...) — запускает сервер на IP и порту.
    InternetAddress
        .loopbackIPv4, // InternetAddress.loopbackIPv4 — это IP-адрес, который указывает на локальный компьютер.
    8080,
  ); // 8080 — это порт, на котором будет работать сервер.
  print('Сервер запущен на http://${server.address.host}:${server.port}'); // выводим адрес и порт сервера
 
  await for (HttpRequest request in server) { //await for (HttpRequest request in server) — слушает входящие запросы (поток).
    request.response // request.response — это объект, который представляет ответ сервера на запрос клиента.
      ..statusCode = HttpStatus.ok // ..statusCode = HttpStatus.ok — устанавливает код состояния ответа (200 OK).
      ..headers.contentType = ContentType.text // устанавливает тип содержимого ответа (text/plain). 
      // ContentType.text — это тип содержимого, который указывает, что ответ содержит текст.
      ..write('Привет! Это Dart-сервер :)')  // request.response.write(...) — записывает ответ клиенту.
      ..close(); //завершает ответ (обязательно!).
  }
  // curl http://localhost:8080 - прописать в терминале 
  // http://localhost:8080 либо открыть в браузере
}

// REST API
// @POST('/oauth/token')
// Future<TokenResponse> refreshToken({
//   @Field('grant_type') String grantType = 'refresh_token', 
//   @Field('refresh_token') required String token, 
// });

// @GET('/krs-api/v2/ticket/current')
// Future<TicketResponse> getTicket({
//   @Query('tripId') required int tripId,
//   @Query('qrCodeString') String? qrCode,
//   @Query('nfcCardGuid') String? nfcCard,
//   @Query('passengerLogin') String? passengerLogin,
// });