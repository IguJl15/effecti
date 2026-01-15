import 'package:effecti/env.dart';
import 'package:effecti/models/message.dart';
import 'package:effecti/utils/context.dart';
import 'package:flutter/material.dart';

class ChatMessage extends StatelessWidget {
  const ChatMessage({super.key, required this.message});
  final Message message;

  static const double avatarRadius = 16;
  static const double avatarSize = 18;

  static const Radius messageBoxBorderRadius = Radius.circular(16);
  static const Radius messageBoxSharpCornerRadius = Radius.circular(0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isUser = message.type == MessageType.user;

    final (backgroundColor, textColor) = _getMessageColors(context);

    final alignment = isUser ? MainAxisAlignment.end : MainAxisAlignment.start;
    final icon = isUser
        ? CircleAvatar(
            radius: avatarRadius,
            backgroundColor: colorScheme.primary,
            child: Icon(Icons.person, size: avatarSize, color: colorScheme.onPrimary),
          )
        : CircleAvatar(
            radius: avatarRadius,
            backgroundColor: colorScheme.primaryContainer,
            child: Icon(
              Icons.smart_toy_outlined,
              size: avatarSize,
              color: colorScheme.onPrimaryContainer,
            ),
          );

    final messageBox = Flexible(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        child: Card(
          elevation: 0,
          color: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: messageBoxBorderRadius,
              bottomRight: messageBoxBorderRadius,
              topLeft: isUser ? messageBoxBorderRadius : messageBoxSharpCornerRadius,
              topRight: isUser ? messageBoxSharpCornerRadius : messageBoxBorderRadius,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: _buildContent(context, textTheme, textColor),
          ),
        ),
      ),
    );

    final children = [
      if (Env.showChatAvatars) ...[icon, const SizedBox(width: 8)],
      messageBox,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: alignment,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: isUser ? children.reversed.toList() : children,
      ),
    );
  }

  Widget _buildContent(BuildContext context, TextTheme textTheme, Color textColor) {
    return RichText(
      text: TextSpan(
        children: [
          if (message.type == MessageType.loading) ...[
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Container(
                width: 22,
                height: 22,
                padding: const EdgeInsets.all(2),
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              ),
            ),
            const WidgetSpan(alignment: PlaceholderAlignment.middle, child: SizedBox(width: 8)),
          ],
          TextSpan(
            text: message.content,
            style: textTheme.bodyLarge?.copyWith(color: textColor, height: 1.4),
          ),
        ],
      ),
    );
  }

  /// Retorna as cores do fundo e do texto da mensagem
  /// (backgroundColor, textColor)
  (Color, Color) _getMessageColors(BuildContext context) {
    final colorScheme = context.colorScheme;
    return switch (message.type) {
      MessageType.user => (colorScheme.primaryContainer, colorScheme.onSurface),
      MessageType.aiAssistant => (colorScheme.surfaceContainerHigh, colorScheme.onSurface),
      MessageType.error => (colorScheme.errorContainer, colorScheme.onErrorContainer),
      MessageType.loading => (colorScheme.surfaceContainerHigh, colorScheme.onSurfaceVariant),
    };
  }
}
