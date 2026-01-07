import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/bangun_datar_bloc.dart';
import 'pages/persegi_panjang_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BangunDatarBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Bangun Datar',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const PersegiPanjangPage(),
      ),
    );
  }
}