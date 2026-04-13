import 'dart:io';
import 'dart:math';

void main() {
  print('=== BEM-VINDO AO MASTERMIND (JOGO DE SENHA) ===');
  print('Tente adivinhar a senha de 4 dígitos (entre 1 e 6).');
  print('Você tem 10 tentativas. Boa sorte!\n');

  // 1. Geração da Senha
  final random = Random();
  final List<int> senhaSecreta = List.generate(4, (_) => random.nextInt(6) + 1);

  int tentativasRestantes = 10;
  bool venceu = false;

  while (tentativasRestantes > 0 && !venceu) {
    print('Tentativas restantes: $tentativasRestantes');
    stdout.write('Digite seu palpite (4 números de 1 a 6, ex: 1234): ');
    String? entrada = stdin.readLineSync();

    // 5. Validação
    List<int>? palpite = validarEntrada(entrada);
    if (palpite == null) {
      print('❌ Entrada inválida! Digite exatamente 4 números entre 1 e 6.\n');
      continue;
    }

    // 3. Sistema de Feedback
    Map<String, int> feedback = calcularFeedback(senhaSecreta, palpite);
    int pinosPretos = feedback['pretos']!;
    int pinosBrancos = feedback['brancos']!;

    print('Feedback: $pinosPretos Pinos Pretos | $pinosBrancos Pinos Brancos\n');

    if (pinosPretos == 4) {
      venceu = true;
    } else {
      tentativasRestantes--;
    }
  }

  // 4. Condições de Parada
  if (venceu) {
    print('🎉 PARABÉNS! Você descobriu a senha: ${senhaSecreta.join()}');
  } else {
    print('💀 GAME OVER! Você esgotou as tentativas.');
    print('A senha era: ${senhaSecreta.join()}');
  }
}

// Função para validar a entrada do usuário
List<int>? validarEntrada(String? entrada) {
  if (entrada == null || entrada.length != 4) return null;
  
  List<int> numeros = [];
  for (var i = 0; i < entrada.length; i++) {
    int? n = int.tryParse(entrada[i]);
    if (n == null || n < 1 || n > 6) return null;
    numeros.add(n);
  }
  return numeros;
}

// Função para calcular Pinos Pretos e Brancos
Map<String, int> calcularFeedback(List<int> senha, List<int> palpite) {
  int pretos = 0;
  int brancos = 0;

  // Listas auxiliares para não contar o mesmo número duas vezes
  List<bool> senhaMarcada = [false, false, false, false];
  List<bool> palpiteMarcado = [false, false, false, false];

  // Primeira passada: Contar Pinos Pretos (Cor e posição corretas)
  for (int i = 0; i < 4; i++) {
    if (palpite[i] == senha[i]) {
      pretos++;
      senhaMarcada[i] = true;
      palpiteMarcado[i] = true;
    }
  }

  // Segunda passada: Contar Pinos Brancos (Cor correta, posição errada)
  for (int i = 0; i < 4; i++) {
    if (palpiteMarcado[i]) continue; // Pula se já foi contado como preto

    for (int j = 0; j < 4; j++) {
      if (!senhaMarcada[j] && palpite[i] == senha[j]) {
        brancos++;
        senhaMarcada[j] = true;
        break; // Sai do loop interno para não contar o mesmo pino do palpite de novo
      }
    }
  }

  return {'pretos': pretos, 'brancos': brancos};
}