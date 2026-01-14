# Teste técnico - Assistente de IA para editais

## Ambiente de desenvolvimento

### Preparando o projeto

1. **Clone o repositório**
2. **Navegue para o diretório do repositório**

    ```shell
    git clone https://github.com/IguJl15/effecti.git
    cd effecti
    ```

3. Instale as dependências do projeto

    ```shell
    flutter pub install
    ```

4. Configure a chave de API do Gemini
    - Crie e copie a sua chave em 
    - Insira a chave copiada como valor de `geminiApiKey` em [lib/env.dart](lib/env.dart)

### Rodando o projeto

```shell
flutter run
```

---

### Contexto da aplicação

Você estará desenvolvendo uma funcionalidade de assistente inteligente para editais.

O usuário recebe um edital de licitação e pode tirar dúvidas sobre esse conteúdo utilizando IA. A
IA deve responder exclusivamente com base no texto do edital, evitando respostas fora de
contexto.

Exemplo de edital para teste

```
EDITAL DE LICITAÇÃO Nº 001/2024
OBJETO:
Contratação de empresa especializada para prestação de serviços de desenvolvimento de software.
1. DO PRAZO DE ENTREGA
1.1. O prazo de entrega estabelecido é de 30 (trinta) dias corridos, contados a partir da data de assinatura do contrato.
1.2. O prazo poderá ser prorrogado mediante solicitação fundamentada e aceita pela contratante.
2. DO VALOR
2.1. O valor máximo aceitável para esta licitação é de R\$ 50.000,00 (cinquenta mil reais).
2.2. O pagamento será realizado em até 15 (quinze) dias úteis após a entrega e aprovação dos serviços.
3. DA DOCUMENTAÇÃO
3.1. As empresas interessadas deverão apresentar:
    a) Certidão de regularidade fiscal;
    b) Comprovação de capacidade técnica;
    c) Declaração de cumprimento dos requisitos de habilitação.
4. DO PRAZO DE VIGÊNCIA
4.1. O contrato terá vigência de 12 (doze) meses, podendo ser prorrogado por igual período.
5. DA ABERTURA
5.1. A sessão de abertura ocorrerá no dia 30/12/2024 às 14h00.
```

### Escopo da aplicação

A aplicação deve conter **apenas uma tela** , com os seguintes elementos:

#### Componentes obrigatórios

- Área exibindo o Resumo do Edital (texto fornecido durante o teste)
- Campo de texto para o usuário digitar perguntas
- Botão “Perguntar”
- Área para exibir a resposta da IA
- Estados visuais de:
    - Carregamento (loading)
    - Erro

### Tecnologias esperadas


- Flutter
- Dart
- Consumo de API REST
- Integração com OpenAI ou Gemini
- JSON
- Organização básica de código

## Fluxo esperado

1. O usuário visualiza o resumo do edital
2. Digita uma dúvida relacionada ao texto
3. Ao clicar em **Perguntar** , a aplicação:
    - Envia o texto do edital + pergunta para a API de IA
    - Exibe um loading enquanto aguarda resposta
4. A resposta da IA é exibida na tela

# Exemplo de payload (referência)

## Requisição

```
{
  "question": "Qual o prazo de entrega?",
  "edital": "Texto completo do edital..."
}
```
## Resposta

```
{
  "answer": "O prazo de entrega estabelecido no edital é de 30 dias."
}
```

# Discussão técnica (parte do teste)


Durante o live coding, você poderá ser questionado sobre:
- Como evitar que a IA responda fora do conteúdo do edital
- Como evoluir a solução usando **RAG, embeddings ou busca semântica**
- Onde um **banco vetorial** poderia ser utilizado
- Que métricas poderiam ser acompanhadas (ex: Grafana)
- Como identificar perguntas sem resposta no edital

Não é necessário implementar essas evoluções, apenas explicar.

# Refinamento rápido

Ao final, poderá ser solicitado que você implemente **uma pequena melhoria** , como:

- Validação de campo vazio
- Desabilitar botão enquanto carrega
- Limite de caracteres
- Melhor feedback ao usuário
- Organização ou extração de código.

Boa Sorte 🍀
