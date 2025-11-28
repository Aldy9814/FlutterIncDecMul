abstract class Event_increment {}


class Event_increment_tambah extends Event_increment {
  final int inputAngka;
  Event_increment_tambah(this.inputAngka);
}


class Event_increment_kurang extends Event_increment {
  final int inputAngka;
  Event_increment_kurang(this.inputAngka);
}


class Event_increment_kali extends Event_increment {
  final int inputAngka;
  Event_increment_kali(this.inputAngka);
}