import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_app/bloc/Bloc_increment.dart';
import 'package:flutter_app/event/Event_increment.dart';
import 'package:flutter_app/state/state_increment.dart';

class Halaman2 extends StatefulWidget {
  const Halaman2({super.key});

  @override
  State<Halaman2> createState() => _Halaman2State();
}

class _Halaman2State extends State<Halaman2> {
  final TextEditingController angkaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman 2 (Pengurangan)"),
        backgroundColor: Colors.redAccent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Nilai Saat Ini:", style: TextStyle(fontSize: 18)),
              
              // BLOC BUILDER
              BlocBuilder<Bloc_increment, State_increment>(
                builder: (context, state) {
                  return Text(
                    state.number.toString(),
                    style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.red),
                  );
                },
              ),
              
              const SizedBox(height: 20),
              
              // INPUT FIELD
              TextField(
                controller: angkaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Masukkan angka untuk dikurang",
                  border: OutlineInputBorder(),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // BUTTON KURANG
              ElevatedButton.icon(
                onPressed: () {
                  if (angkaController.text.isNotEmpty) {
                    int input = int.parse(angkaController.text);
                    context.read<Bloc_increment>().add(Event_increment_kurang(input));
                    angkaController.clear();
                  }
                },
                icon: const Icon(Icons.remove),
                label: const Text("Kurangi"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}