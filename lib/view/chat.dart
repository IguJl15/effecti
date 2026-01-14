import 'package:effecti/data/edital.dart';
import 'package:effecti/models/message.dart';
import 'package:effecti/utils/context.dart';
import 'package:effecti/view/components/chat_message.dart';
import 'package:flutter/material.dart';

class Chat extends StatefulWidget {
  final List<Message> messages;

  const Chat({super.key, this.messages = const []});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late List<Message> _messages;

  @override
  void initState() {
    super.initState();
    _messages = List.from(widget.messages);
    // Se não houver mensagens, adiciona mensagem inicial
    if (_messages.isEmpty) {
      _messages = [
        Message(
          id: '1',
          content:
              'Olá, Igor. Eu sou o assistente virtual da empresa Effecti. Como posso ajudar você hoje?',
          type: MessageType.aiAssistant,
          timestamp: DateTime.now(),
        ),
      ];
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = context.colorScheme;
    final textTheme = theme.textTheme;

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
                    edital.split('\n')[0],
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
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return ChatMessage(message: _messages[index]);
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
                      onPressed: () {
                        final text = _textController.text.trim();
                        if (text.isNotEmpty) {
                          // TODO: Implementar envio da mensagem
                          _textController.clear();
                        }
                      },
                      child: Text(
                        'Perguntar',
                        style: textTheme.bodyMedium?.copyWith(
                          fontFamily: 'monospace',
                          color: colorScheme.onSurface,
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
  }
}
