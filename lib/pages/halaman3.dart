import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_app/bloc/Bloc_increment.dart';
import 'package:flutter_app/event/Event_increment.dart';
import 'package:flutter_app/state/state_increment.dart';

class Halaman3 extends StatefulWidget {
  const Halaman3({super.key});

  @override
  State<Halaman3> createState() => _Halaman3State();
}

class _Halaman3State extends State<Halaman3> {
  final TextEditingController angkaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman 3 (Perkalian)"),
        backgroundColor: Colors.green,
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
                    style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.green),
                  );
                },
              ),
              
              const SizedBox(height: 20),
              
              // INPUT FIELD
              TextField(
                controller: angkaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Masukkan angka pengali",
                  border: OutlineInputBorder(),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // BUTTON KALI
              ElevatedButton.icon(
                onPressed: () {
                  if (angkaController.text.isNotEmpty) {
                    int input = int.parse(angkaController.text);
                    context.read<Bloc_increment>().add(Event_increment_kali(input));
                    angkaController.clear();
                  }
                },
                icon: const Icon(Icons.close), // Icon X untuk kali
                label: const Text("Kalikan"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}