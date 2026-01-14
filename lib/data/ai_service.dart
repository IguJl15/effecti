import 'package:flutter_gemini/flutter_gemini.dart';

/// Serviço de IA que utiliza o Google Gemini para responder perguntas
/// sobre editais, garantindo que as respostas sejam baseadas exclusivamente
/// no conteúdo do edital fornecido.
class AIService {
  final Gemini _gemini;

  AIService(this._gemini);

  /// Envia uma pergunta sobre o edital para a IA e retorna a resposta.
  ///
  /// A IA é instruída a responder apenas com base no conteúdo do edital,
  /// evitando respostas fora de contexto.
  ///
  /// [question] - A pergunta do usuário
  /// [edital] - O texto completo do edital
  ///
  /// Retorna a resposta da IA ou lança uma exceção em caso de erro.
  Future<String> askQuestion(String question, String edital) async {
    // Monta o prompt instruindo a IA a responder apenas com base no edital
    final prompt =
        '''
Você é um assistente virtual especializado em responder perguntas sobre editais de licitação.

TEXTO DO EDITAL:
$edital

INSTRUÇÕES:
- Responda APENAS com base no conteúdo do edital fornecido acima
- Se a informação não estiver no edital, informe que não foi possível encontrar a resposta no documento
- Seja claro e objetivo
- Cite as seções ou itens do edital quando relevante

PERGUNTA DO USUÁRIO:
$question

RESPOSTA:
''';

    try {
      final response = await _gemini.prompt(parts: [Part.text(prompt)]);

      final answer = response?.output;
      if (answer == null || answer.isEmpty) {
        throw Exception('Resposta vazia da IA');
      }

      return answer;
    } catch (e) {
      throw Exception('Erro ao processar pergunta: ${e.toString()}');
    }
  }
}
