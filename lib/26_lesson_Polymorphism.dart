//! Урок 26:
//!        по Dart - Миксины и Самостоятельно изучить Полиморфизм 
//!        по Flutter - нечего

class Person {
  String name;
  Person(this.name);
}

mixin Actor {
  playRole(String name) {
    print('Актер $name играет роль');
  }
}
mixin Singer {
  singSong(String name) {
    print('Певец $name поет');
  }
}

class Artist extends Person with Actor, Singer {
  Artist(super.name);
}

void main() {
  Artist artist = Artist('John');
  artist.name = 'Alice';
  artist.playRole(artist.name);
  artist.singSong(artist.name);
  print('');
  
  MusicArtist musicArtist = MusicArtist();
  musicArtist.adjuststhetool('Alice');
  musicArtist.playConcert('Alice');
}

class Musician {
  playMusic(String name) {
    print('Музыкант $name играет музыку');
  }
}

mixin Performer on Musician {
  adjuststhetool(String name) {
    print('Настраивает инструмент $name');
  }

  playConcert(String name) {
    playMusic(name);
    print('Исполнитель дает концерт');
  }
}

class MusicArtist extends Musician with Performer {}
