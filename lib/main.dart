import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_app/bloc/Bloc_increment.dart'; 
import 'package:flutter_app/pages/halaman1.dart'; 
import 'package:flutter_app/pages/halaman2.dart'; 
import 'package:flutter_app/pages/halaman3.dart';

void main() {
  runApp(const MyAPP());
}

class MyAPP extends StatelessWidget {
  const MyAPP({super.key});


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers:[
      BlocProvider<Bloc_increment>(create: (context) => Bloc_increment()),
    ],
    child: MaterialApp(

      title: 'Latihan Flutter',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyanAccent)),
      initialRoute: '/',
      routes: {
        '/':(context) => Halaman1(),
        '/halaman2':(context) => Halaman2(),
        '/halaman3':(context) => Halaman3(),
      },
    )
    );
  }
}

