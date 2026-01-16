import 'package:flutter/material.dart';

class InputArea extends StatelessWidget {
  const InputArea({
    super.key,
    required this.textController,
    required this.isLoading,
    required this.onSubmitted,
  });

  final TextEditingController textController;
  final bool isLoading;
  final Function(String) onSubmitted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        left: 16.0,
        right: 16.0,
        top: 8.0,
        bottom: MediaQuery.of(context).viewInsets.bottom + 8.0,
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: textController,
                minLines: 1,
                maxLines: 10,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'Digite sua pergunta...',
                  hintMaxLines: 1,
                  filled: true,
                  fillColor: colorScheme.surfaceContainerHighest,
                  visualDensity: VisualDensity.standard,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: isLoading
                    ? null
                    : (text) {
                        onSubmitted(text);
                      },
              ),
            ),
            const SizedBox(width: 8.0),
            FilledButton(
              onPressed: isLoading
                  ? null
                  : () {
                      onSubmitted(textController.text);
                    },
              style: FilledButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                minimumSize: Size(0, 48),
              ),
              child: Row(
                children: [
                  AnimatedAskText(textController: textController),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(vertical: 5),
                    child: Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation(colorScheme.outline),
      ),
    );
  }
}

class AnimatedAskText extends StatelessWidget {
  const AnimatedAskText({super.key, required this.textController});

  final TextEditingController textController;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(),
      child: ValueListenableBuilder(
        valueListenable: textController,
        builder: (context, value, child) {
          final hasText = textController.text.isNotEmpty;
          return AnimatedSwitcher(
            duration: Durations.short3,
            reverseDuration: Durations.short3,
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (Widget child, Animation<double> animation) {
              return SizeTransition(
                sizeFactor: animation,
                axis: Axis.horizontal,
                axisAlignment: -1.0,
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            // Swapping widgets based on state
            child: hasText
                ? const SizedBox.shrink(key: ValueKey('empty'))
                : const Row(
                    key: ValueKey('text'),
                    children: [
                      Text("Perguntar", style: TextStyle(height: 2)),
                      SizedBox(width: 8),
                    ],
                  ),
          );
        },
      ),
    );
  }
}
