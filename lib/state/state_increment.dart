abstract class State_increment {
  final int number;
  State_increment(this.number);
}


class State_increment_initial extends State_increment {
  State_increment_initial() : super(0);
}

class State_increment_update extends State_increment {
  State_increment_update(int number) : super(number);
}