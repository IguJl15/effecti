import 'package:effecti/data/chat_cubit.dart';
import 'package:effecti/utils/context.dart';
import 'package:effecti/view/components/chat_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = context.colorScheme;
    final textTheme = theme.textTheme;

    return BlocListener<ChatCubit, ChatState>(
      listener: (context, state) {
        // Scroll automático quando novas mensagens são adicionadas
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToBottom();
        });
      },
      child: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          return Scaffold(
            body: Column(
              children: [
                // Header customizado com bordas arredondadas na parte inferior
                Container(
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(16.0),
                      bottomRight: Radius.circular(16.0),
                    ),
                    border: Border(
                      bottom: BorderSide(color: colorScheme.outline, width: 1.0),
                      left: BorderSide(color: colorScheme.outline, width: 1.0),
                      right: BorderSide(color: colorScheme.outline, width: 1.0),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                  child: SafeArea(
                    bottom: false,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          state.edital.split('\n')[0],
                          style: textTheme.titleMedium?.copyWith(
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // TODO: Implementar visualização do edital
                          },
                          child: Text(
                            'Ver documento',
                            style: textTheme.bodyMedium?.copyWith(
                              fontFamily: 'monospace',
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Área de mensagens
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    itemCount: state.messages.length,
                    itemBuilder: (context, index) {
                      return ChatMessage(message: state.messages[index]);
                    },
                  ),
                ),
                // Área de input
                Container(
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: colorScheme.outline, width: 1.0)),
                  ),
                  padding: const EdgeInsets.all(16.0),
                  child: SafeArea(
                    top: false,
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: colorScheme.surfaceVariant,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(color: colorScheme.outline, width: 1.0),
                            ),
                            child: TextField(
                              controller: _textController,
                              enabled: !state.isLoading,
                              style: textTheme.bodyMedium?.copyWith(
                                fontFamily: 'monospace',
                                color: colorScheme.onSurface,
                              ),
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                  vertical: 12.0,
                                ),
                                border: InputBorder.none,
                                hintText: 'Digite sua pergunta...',
                                hintStyle: textTheme.bodyMedium?.copyWith(
                                  fontFamily: 'monospace',
                                  color: colorScheme.onSurface.withOpacity(0.6),
                                ),
                              ),
                              onSubmitted: state.isLoading
                                  ? null
                                  : (text) {
                                      _handleSubmit(context, text);
                                    },
                            ),
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        Container(
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceVariant,
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(color: colorScheme.outline, width: 1.0),
                          ),
                          child: TextButton(
                            onPressed: state.isLoading
                                ? null
                                : () {
                                    _handleSubmit(context, _textController.text);
                                  },
                            child: Text(
                              'Perguntar',
                              style: textTheme.bodyMedium?.copyWith(
                                fontFamily: 'monospace',
                                color: state.isLoading
                                    ? colorScheme.onSurface.withOpacity(0.38)
                                    : colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _handleSubmit(BuildContext context, String text) {
    final trimmedText = text.trim();
    if (trimmedText.isNotEmpty) {
      context.read<ChatCubit>().askQuestion(trimmedText);
      _textController.clear();
    }
  }
}
