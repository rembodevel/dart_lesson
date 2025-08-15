//todo. Домашнее задание по теме Exceptions.
// Создайте небольшую модель банкомата и банковского счёта, который проверяет, можно ли снять деньги:

// 1) Создайте собственный класс исключения ATMOperationException, который будет принимать сообщение об ошибке.
// Создайте класс BankAccount с полем balance — текущий баланс счёта.

// 2) Реализуйте метод withdrawMoney() внутри BankAccount, который:
// - Принимает сумму amount.
// - Если amount = 0, выбрасывает ATMOperationException с сообщением 'Сумма снятия должна быть больше нуля'.
// - Если amount > balance, выбрасывает ATMOperationException с сообщением 'Недостаточно средств на счёте'.
// Иначе уменьшает баланс на amount и печатает сообщение 'Операция успешна: снято $amount рублей'.

// 3) Добавьте функцию-обёртку safeWithdrawMoney(BankAccount account, double amount), которая:
// Вызывает account.withdrawMoney(amount) внутри try-catch.
// В catch логирует ошибку и использует rethrow, чтобы передать её дальше.

// 4) В main:
// Создайте объект BankAccount с любым начальным балансом.
// Вызовите safeWithdrawMoney.
// Поймайте выброшенное исключение.
// Выведите содержимое объекта на экран.

void main() {
  BankAccount bankAccount = BankAccount(0);
  try {
    safeWithdrawMoney(bankAccount, 0);
  } catch (e) {
    print('Ошибка поймана: $e');
  }
}

safeWithdrawMoney(BankAccount account, int amount) {
  try {
    account.withdrawMoney(amount);
  } catch (e) {
    print('Ошибка поймана внутри withdrawMoney $e');
    rethrow; // Проброс исключения дальше по стеку вызова
  }
}

class BankAccount {
  double balance;
  BankAccount(this.balance);

  void withdrawMoney(int amount) {
    if (amount == 0) {
      throw ATMOperationException('Сумма снятия должна быть больше нуля');
    }
    if (amount > balance) {
      throw ATMOperationException('Недостаточно средств на счёте');
    } else if (amount < balance) {
      balance -= amount;
      print('Операция успешна: снято $amount рублей');
    }
  }
}

class ATMOperationException implements Exception {
  String message;
  ATMOperationException(this.message);

  // Переопределение метода toString для красивого вывода
  @override
  String toString() => 'ATMOperationException: $message';
}
