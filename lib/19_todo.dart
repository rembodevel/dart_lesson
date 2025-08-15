// TODO
// 1) исправить ошибку в примере с late String data;
// 2) Уметь объяснить для чего использовать late;
// 3) В чем отличие late от late final?
// 4) Какие проблемы могут возникать при использовании late;
// 5) Назвать два практических примера когда нужно использовать late. Например, мой пример: можно использовать late для
//    загрузки изображений по сети. Придумайте два собственных примера - устно.

class Technic {
  late final String name;
  late String color;
  late int _id;

  get getColor => color;

  set setColor(color) => this.color = color;

  get id => _id;

  set id(value) => _id = value;

  void technic() {
    print(name);
    print(color);
    print(_id);
  }
}

void main() {
  Technic car = Technic();
  car.name = 'Lada Vesta';
  car._id = 4;
  car.color = 'Red';
  car.technic();

  Technic phone = Technic();
  phone.name = 'Samsung';
  phone._id = 24;
  phone.color = 'While';
  phone.color = 'Black';
  phone.technic();
}
