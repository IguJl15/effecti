import 'package:effecti/data/ai_service.dart';
import 'package:effecti/data/edital.dart';
import 'package:effecti/models/message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class ChatState {
  final String edital;
  final List<Message> _messages;
  final bool isLoading;

  ChatState({required this.edital, required List<Message> messages, required this.isLoading})
    : _messages = List.from(messages);

  /// Retorna todas as mensagens, incluindo a mensagem de loading se estiver carregando
  List<Message> get messages => [
    ..._messages,
    if (isLoading)
      Message(
        id: 'loading',
        content: "Analisando...",
        type: MessageType.loading,
        timestamp: DateTime.now(),
      ),
  ];

  /// Retorna apenas as mensagens sem a mensagem de loading
  List<Message> get messagesList => _messages;

  ChatState copyWith({List<Message>? messages, bool? isLoading}) {
    return ChatState(
      edital: this.edital,
      messages: messages ?? _messages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class ChatCubit extends Cubit<ChatState> {
  late final AIService _aiService;

  ChatCubit()
    : super(
        ChatState(
          edital: edital,
          isLoading: false,
          messages: [
            Message(
              id: '1',
              content:
                  'Olá, Igor. Eu sou o assistente virtual da empresa Effecti. Como posso ajudar você hoje?',
              type: MessageType.aiAssistant,
              timestamp: DateTime.now(),
            ),
          ],
        ),
      ) {
    // Inicializa o serviço de IA com a instância do Gemini
    _aiService = AIService(Gemini.instance);
  }

  /// Processa uma pergunta do usuário sobre o edital.
  ///
  /// Adiciona a pergunta do usuário à lista de mensagens, exibe um estado
  /// de carregamento, consulta a IA e adiciona a resposta ou mensagem de erro.
  void askQuestion(String question) async {
    // Adiciona a pergunta do usuário à lista de mensagens
    final userMessage = Message(
      id: 'user-${DateTime.now().millisecondsSinceEpoch}',
      content: question,
      type: MessageType.user,
      timestamp: DateTime.now(),
    );

    emit(state.copyWith(isLoading: true, messages: [...state.messagesList, userMessage]));

    try {
      // Consulta a IA com a pergunta e o texto do edital
      final answer = await _aiService.askQuestion(question, state.edital);

      // Adiciona a resposta da IA à lista de mensagens
      final aiMessage = Message(
        id: 'ai-${DateTime.now().millisecondsSinceEpoch}',
        content: answer,
        type: MessageType.aiAssistant,
        timestamp: DateTime.now(),
      );

      emit(
        state.copyWith(isLoading: false, messages: [...state.messagesList, userMessage, aiMessage]),
      );
    } catch (e) {
      // Em caso de erro, adiciona mensagem de erro
      final errorMessage = Message(
        id: 'error-${DateTime.now().millisecondsSinceEpoch}',
        content: 'Não foi possível conectar à internet. Verifique sua conexão.',
        type: MessageType.error,
        timestamp: DateTime.now(),
      );

      emit(
        state.copyWith(
          isLoading: false,
          messages: [...state.messagesList, userMessage, errorMessage],
        ),
      );
    }
  }
}
