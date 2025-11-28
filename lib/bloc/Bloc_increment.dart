import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_app/event/Event_increment.dart';
import 'package:flutter_app/state/state_increment.dart';

class Bloc_increment extends Bloc<Event_increment, State_increment> {
  Bloc_increment() : super(State_increment_initial()) {
    

    on<Event_increment_tambah>((event, emit) {
      int hasil = state.number + event.inputAngka;
      emit(State_increment_update(hasil));
    });

 
    on<Event_increment_kurang>((event, emit) {
      int hasil = state.number - event.inputAngka;
      emit(State_increment_update(hasil));
    });


    on<Event_increment_kali>((event, emit) {
      int hasil = state.number * event.inputAngka;
      emit(State_increment_update(hasil));
    });
  }
}