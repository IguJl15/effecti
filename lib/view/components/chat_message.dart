import 'package:effecti/models/message.dart';
import 'package:effecti/utils/context.dart';
import 'package:flutter/material.dart';

class ChatMessage extends StatelessWidget {
  const ChatMessage({super.key, required this.message});
  final Message message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Align(
        alignment: _getAlignment(),
        child: Container(
          constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: _getBackgroundColor(context),
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: colorScheme.outline, width: 1.0),
          ),
          child: Text(
            message.content,
            style: textTheme.bodyMedium?.copyWith(
              fontFamily: 'monospace',
              color: colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }

  Alignment _getAlignment() {
    return switch (message.type) {
      MessageType.user => Alignment.centerRight,
      MessageType.aiAssistant => Alignment.centerLeft,
      MessageType.error => Alignment.centerLeft,
      MessageType.loading => Alignment.centerLeft,
    };
  }

  Color _getBackgroundColor(BuildContext context) {
    final colorScheme = context.colorScheme;
    return switch (message.type) {
      MessageType.user => colorScheme.surfaceVariant,
      MessageType.aiAssistant => colorScheme.secondaryContainer,
      MessageType.error => colorScheme.errorContainer,
      MessageType.loading => colorScheme.surfaceVariant,
    };
  }
}
