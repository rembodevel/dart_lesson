// TODO
// 2) Практическое задание:
// Создайте класс MobileDevice, содержащий поля:
// model — модель устройства (тип String);
// platform — операционная система (тип String);
// year — год выпуска (тип int).

// Создайте интерфейс MobilePhone (с помощью abstract interface class), который описывает поведение мобильного телефона
// и содержит методы:
// turnOn() — включить устройство;
// turnOff() — выключить устройство;
// makeCall(String contact) — позвонить контакту.

// Создайте абстрактный интерфейс Camera с методом:
// makePhoto() — сделать фотографию.

// Создайте миксин Bluetooth, содержащий методы:
// connectBluetooth() — подключиться по Bluetooth;
// disconnectBluetooth() — отключиться от Bluetooth.

// Создайте миксин FaceId с методом:
// unlockWithFaceId() — разблокировать устройство с помощью Face ID.

// Далее:
// Создайте два класса-наследника от MobileDevice:

// BudgetPhone
// Реализует интерфейс MobilePhone: в классе необходимо переопределить и реализовать все методы интерфейса.
// Использует миксин Bluetooth.

// PremiumPhone
// Реализует интерфейс MobilePhone и Camera: необходимо переопределить и реализовать все методы обоих интерфейсов.
// Использует миксины Bluetooth и FaceId.
// В методе makeCall сделайте реализацию, отличающуюся от реализации в BudgetPhone (например, добавьте сообщение о
// «высоком качестве связи»).

class MobileDevice {
  String model;
  String platform;
  int year;
  MobileDevice(this.model, this.platform, this.year);
}

abstract interface class MobilePhone {
  turnOn();
  turnOff();
  makeCall(String contact); // позвонить контакту.
}

abstract interface class Camera {
  makePhoto(); // сделать фотографию
}

mixin Bluetooth {
  connectBluetooth() {
    print('подключиться по Bluetooth');
  }

  disconnectBluetooth() {
    print('отключиться от Bluetooth');
  }
}

mixin FaceId {
  unlockWithFaceId() {
    print('разблокировать устройство с помощью Face ID');
  } // разблокировать устройство с помощью Face ID
}

class BudgetPhone extends MobileDevice with Bluetooth implements MobilePhone {
  BudgetPhone(super.model, super.platform, super.year);

  @override
  makeCall(String contact) {
    print('Звонок $contact');
  }

  @override
  turnOff() {
    print('Выключить телефон');
  }

  @override
  turnOn() {
    print('Включить телефон');
  }
}

class PremiumPhone extends MobileDevice
    with FaceId, Bluetooth
    implements MobilePhone, Camera {
  PremiumPhone(super.model, super.platform, super.year);

  @override
  makeCall(String contact) {
    print(
        'Звонок $contact и звонок оказался с высоким качеством сигнала сотовой связи');
  }

  @override
  makePhoto() {
    print('Сделать фотографию');
  }

  @override
  turnOff() {
    print('OFF iphone');
  }

  @override
  turnOn() {
    print('ON iphone');
  }
}

void main() {
  BudgetPhone budgetPhone = BudgetPhone('Xiaomi 14 not pro+', 'Android', 2024);
  budgetPhone.connectBluetooth();
  budgetPhone.disconnectBluetooth();
  budgetPhone.makeCall('Алине');
  budgetPhone.turnOff();
  budgetPhone.turnOn();

  print('');

  PremiumPhone premiumPhone =
      PremiumPhone('iPhone 16 pro max ', 'Apple iOS', 2025);
  premiumPhone.connectBluetooth();
  premiumPhone.disconnectBluetooth();
  premiumPhone.makeCall('Рамазану');
  premiumPhone.makePhoto();
  premiumPhone.turnOff();
  premiumPhone.turnOn();
  premiumPhone.unlockWithFaceId();
}
