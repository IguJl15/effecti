import 'package:effecti/data/chat_cubit.dart';
import 'package:effecti/env.dart';
import 'package:effecti/view/chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

void main() {
  // Inicializa o Gemini com a chave da API
  Gemini.init(apiKey: Env.geminiApiKey);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Color(0xffaaebf2))),
      home: BlocProvider(create: (context) => ChatCubit(), child: const Chat()),
    );
  }
}
