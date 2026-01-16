import 'package:device_preview/device_preview.dart';
import 'package:effecti/data/chat_cubit.dart';
import 'package:effecti/env.dart';
import 'package:effecti/view/chat.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

void main() {
  // Inicializa o Gemini com a chave da API
  Gemini.init(apiKey: Env.geminiApiKey);

  runApp(DevicePreview(enabled: !kReleaseMode, builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Effecti',
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xffaaebf2),
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xffaaebf2),
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      home: BlocProvider(create: (context) => ChatCubit(), child: const Chat()),
    );
  }
}
