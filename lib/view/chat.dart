import 'package:effecti/data/chat_cubit.dart';
import 'package:effecti/view/components/chat_message.dart';
import 'package:effecti/view/components/input_area.dart';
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
    return BlocListener<ChatCubit, ChatState>(
      listener: (context, state) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToBottom();
        });
      },
      child: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                state.edital.split('\n')[0],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                TextButton.icon(
                  onPressed: () {
                    // TODO: Implementar visualização do edital
                  },
                  icon: const Icon(Icons.description_outlined),
                  label: const Text('Ver documento'),
                ),
              ],
            ),
            body: Column(
              children: [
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
                InputArea(
                  textController: _textController,
                  isLoading: state.isLoading,
                  onSubmitted: (text) {
                    _handleSubmit(text);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _handleSubmit(String text) {
    final trimmedText = text.trim();
    if (trimmedText.isNotEmpty) {
      context.read<ChatCubit>().askQuestion(trimmedText);
      _textController.clear();
    }
  }
}
