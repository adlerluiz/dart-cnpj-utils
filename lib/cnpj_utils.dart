import 'dart:math';

/// Validador de CNPJ (Suporta o modelo numérico atual e o alfanumérico de 2026)
/// [cnpj] O CNPJ a ser validado (com ou sem máscara)
/// Retorna true se o CNPJ for válido
bool validarCNPJ(String? cnpj) {
  if (cnpj == null || cnpj.isEmpty) return false;

  final limpador = limparCNPJ(cnpj);

  // O CNPJ precisa ter exatamente 14 caracteres
  if (limpador.length != 14) return false;

  // Verifica se os dois últimos caracteres (Dígitos Verificadores) são estritamente numéricos
  if (!RegExp(r'^\d{2}$').hasMatch(limpador.substring(12))) return false;

  // Converte os 14 caracteres para os valores decimais correspondentes (ASCII - 48)
  final valores = <int>[];
  for (var i = 0; i < 14; i++) {
    final codigoAscii = limpador.codeUnitAt(i);
    final valorDecimal = codigoAscii - 48;

    // Validação preventiva dos caracteres aceitáveis (0-9 e A-Z)
    if (valorDecimal < 0 || (valorDecimal > 9 && (codigoAscii < 65 || codigoAscii > 90))) {
      return false;
    }

    valores.add(valorDecimal);
  }

  // Validação do Primeiro Dígito Verificador (DV1)
  final pesosDV1 = [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
  var soma1 = 0;
  for (var i = 0; i < 12; i++) {
    soma1 += valores[i] * pesosDV1[i];
  }
  final resto1 = soma1 % 11;
  final dv1Esperado = resto1 < 2 ? 0 : 11 - resto1;

  if (valores[12] != dv1Esperado) return false;

  // Validação do Segundo Dígito Verificador (DV2)
  final pesosDV2 = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
  var soma2 = 0;
  for (var i = 0; i < 13; i++) {
    soma2 += valores[i] * pesosDV2[i];
  }
  final resto2 = soma2 % 11;
  final dv2Esperado = resto2 < 2 ? 0 : 11 - resto2;

  if (valores[13] != dv2Esperado) return false;

  return true;
}

/// Gerador de CNPJ Alfanumérico (Padrão Receita Federal 2026)
/// Se [formatar] for true, retorna com a máscara (XX.XXX.XXX/XXXX-XX)
/// Retorna CNPJ válido gerado
String gerarCNPJ([bool formatar = false]) {
  // Caracteres permitidos pela Receita Federal (0-9 e A-Z, removendo I, O, Q e F)
  const caracteresPermitidos = "0123456789ABCDEGHJKLMNPRSTUVWXYZ";
  final random = Random();

  var cnpjSemDV = "";
  final valoresDecimais = <int>[];

  // 1. Gera os 12 primeiros caracteres alfanuméricos aleatórios
  for (var i = 0; i < 12; i++) {
    final indiceAleatorio = random.nextInt(caracteresPermitidos.length);
    final caractere = caracteresPermitidos[indiceAleatorio];

    cnpjSemDV += caractere;

    // Converte o caractere para o valor decimal correspondente (ASCII - 48)
    final valorDecimal = caractere.codeUnitAt(0) - 48;
    valoresDecimais.add(valorDecimal);
  }

  // 2. Cálculo do Primeiro Dígito Verificador (DV1)
  final pesosDV1 = [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
  var soma1 = 0;
  for (var i = 0; i < 12; i++) {
    soma1 += valoresDecimais[i] * pesosDV1[i];
  }
  final resto1 = soma1 % 11;
  final dv1 = resto1 < 2 ? 0 : 11 - resto1;

  // Adiciona o DV1 aos arrays para o próximo cálculo
  cnpjSemDV += dv1.toString();
  valoresDecimais.add(dv1);

  // 3. Cálculo do Segundo Dígito Verificador (DV2)
  final pesosDV2 = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
  var soma2 = 0;
  for (var i = 0; i < 13; i++) {
    soma2 += valoresDecimais[i] * pesosDV2[i];
  }
  final resto2 = soma2 % 11;
  final dv2 = resto2 < 2 ? 0 : 11 - resto2;

  // Concatena o último dígito
  final cnpjCompleto = cnpjSemDV + dv2.toString();

  // 4. Formatação opcional com a máscara padrão
  if (formatar) {
    return formatarCNPJ(cnpjCompleto);
  }

  return cnpjCompleto;
}

/// Formata um CNPJ (Numérico ou Alfanumérico) aplicando a máscara padrão
/// [cnpj] O CNPJ sem formatação (ou já formatado)
/// Retorna CNPJ formatado (XX.XXX.XXX/XXXX-XX), ou o original se não tiver 14 caracteres
String formatarCNPJ(String? cnpj) {
  if (cnpj == null || cnpj.isEmpty) return "";

  // Remove qualquer caractere que não seja número ou letra (A-Z)
  final limpo = cnpj.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), "");

  // Se não tiver 14 caracteres, retorna a string original por segurança
  if (limpo.length != 14) return cnpj.toString();

  final regex = RegExp(r'^([A-Z0-9]{2})([A-Z0-9]{3})([A-Z0-9]{3})([A-Z0-9]{4})([0-9]{2})$');
  return limpo.replaceAllMapped(regex, (match) {
    return '${match[1]}.${match[2]}.${match[3]}/${match[4]}-${match[5]}';
  });
}

/// Limpa a formatação de um CNPJ, retornando apenas números e letras maiúsculas.
/// [cnpj] O CNPJ a ser limpo
/// Retorna CNPJ sem máscara
String limparCNPJ(String? cnpj) {
  if (cnpj == null || cnpj.isEmpty) return "";
  return cnpj.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), "");
}
