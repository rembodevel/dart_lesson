//! Урок 20:
//!        по Dart - ООП. null и классы. Null-safety (nullable)
//!        по Flutter - нечего
//? NPE - Null pointer exception
// null
// Object
// List<District> - объект
// District - объект
// List.empty(growable:true) - создает объект, который является списком List и может быть расширен, т.к. growable = true.
// List<List<District>>

void main() {
  City city = City('Madrid');
  List<District> rayoni = List.empty(growable: true);
  District district1 = District('R1', 200);
  rayoni.add(district1);
  rayoni.add(District('R2', 500));
  rayoni.add(District('R3', 700));
  city.districtList = List.empty(growable: true);
  city.districtList!.addAll(rayoni);
  print(city.name);
  for (District rayon in city.districtList!) {
    print("${rayon.name}, ${rayon.population}");
  }
}

class City {
  String name;
  int? park;
  List<District>? districtList;
  City(this.name);
}

class District {
  String name;
  int population;
  District(this.name, this.population);
}
