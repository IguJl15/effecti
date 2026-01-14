import 'package:effecti/data/edital.dart';
import 'package:effecti/models/message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatState {
  final String edital;

  late final List<Message> _messages;
  final bool isLoading;

  ChatState({required this.edital, required List<Message> messages, required this.isLoading})
    : _messages = messages;

  get messages => [
    ..._messages,
    if (isLoading)
      Message(
        id: 'loading',
        content: "Carregando...",
        type: MessageType.loading,
        timestamp: DateTime.now(),
      ),
  ];

  ChatState copyWith({List<Message>? messages, bool? isLoading}) {
    return ChatState(
      edital: this.edital,
      messages: messages ?? this._messages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class ChatCubit extends Cubit<ChatState> {
  ChatCubit()
    : super(
        ChatState(
          edital: edital,
          isLoading: false,
          messages: [
            // Mensagem inicial
            Message(
              id: '1',
              content:
                  'Olá, Igor. Eu sou o assistente virtual da empresa Effecti. Como posso ajudar você hoje?',
              type: MessageType.aiAssistant,
              timestamp: DateTime.now(),
            ),
          ],
        ),
      );

  void askQuestion(String question) async {
    emit(
      state.copyWith(
        isLoading: true,
        messages: state._messages.followedBy([
          Message(id: 'user', content: question, type: MessageType.user, timestamp: DateTime.now()),
        ]).toList(),
      ),
    );

    try {
      // Simulação de resposta da IA
      await Future.delayed(const Duration(seconds: 2));

      emit(
        state.copyWith(
          isLoading: false,
          messages: state._messages.followedBy([
            Message(
              id: 'ai',
              content: "A resposta da IA é aqui",
              type: MessageType.aiAssistant,
              timestamp: DateTime.now(),
            ),
          ]).toList(),
        ),
      );
    } catch (e, st) {
      final now = DateTime.now();
      emit(
        state.copyWith(
          isLoading: false,
          messages: state._messages.followedBy([
            Message(
              id: 'error-${now.toIso8601String()}',
              content: "Erro ao responder a pergunta",
              type: MessageType.error,
              timestamp: now,
            ),
          ]).toList(),
        ),
      );
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }
}
