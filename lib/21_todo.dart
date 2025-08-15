// TODO
// Изучить самостоятельно тему: Константы и константные конструкторы классов
// Написать константный клас Label - заголовок, который содержит в себе одно поле типа String - поле title.

// Создать два экземпляра этого константного класса

// И проверить с помощью метода identical(instance1,instance2) -убедиться,что это один и тотже объект в памяти программы

class Label {
  final String title;
  const Label(this.title);
}

void main() {
  const label1 = Label('title');
  const label2 = Label('title2');
  print(identical(label1,
      label2)); // identical - идентичная функция относятся ли две объектные ссылки к одному
  // и тому же объекту
}
