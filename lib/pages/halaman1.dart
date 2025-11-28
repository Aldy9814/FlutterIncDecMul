import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_app/bloc/Bloc_increment.dart';
import 'package:flutter_app/event/Event_increment.dart';
import 'package:flutter_app/state/state_increment.dart';

class Halaman1 extends StatefulWidget {
  const Halaman1({super.key});

  @override
  State<Halaman1> createState() => _Halaman1State();
}

class _Halaman1State extends State<Halaman1> {
  final TextEditingController angkaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman 1 (Penambahan)"),
        backgroundColor: Colors.blueAccent,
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
                    style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  );
                },
              ),
              
              const SizedBox(height: 20),
              
              // INPUT FIELD
              TextField(
                controller: angkaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Masukkan angka untuk ditambah",
                  border: OutlineInputBorder(),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // BUTTON TAMBAH
              ElevatedButton.icon(
                onPressed: () {
                  if (angkaController.text.isNotEmpty) {
                    int input = int.parse(angkaController.text);
                    // Kirim Event Tambah dengan inputan user
                    context.read<Bloc_increment>().add(Event_increment_tambah(input));
                    angkaController.clear(); // Bersihkan input setelah tekan
                  }
                },
                icon: const Icon(Icons.add),
                label: const Text("Tambah"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, foregroundColor: Colors.white),
              ),

              const SizedBox(height: 40),
              // Navigasi ke Halaman Lain
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/halaman2'), child: Text("Ke Kurang")),
                  ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/halaman3'), child: Text("Ke Kali")),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}