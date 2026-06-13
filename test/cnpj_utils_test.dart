import 'package:test/test.dart';
import 'package:cnpj_utils/cnpj_utils.dart';

void main() {
  group('CNPJ Utils Tests', () {
    test('Testando validarCNPJ', () {
      expect(validarCNPJ('12.345.678/0001-95'), isTrue, reason: 'CNPJ numérico formatado deveria ser válido');
      expect(validarCNPJ('12345678000195'), isTrue, reason: 'CNPJ numérico limpo deveria ser válido');
      expect(validarCNPJ('12.ABC.345/01DE-35'), isTrue, reason: 'CNPJ alfanumérico formatado deveria ser válido');
      expect(validarCNPJ('12ABC34501DE35'), isTrue, reason: 'CNPJ alfanumérico limpo deveria ser válido');
      expect(validarCNPJ('12.345.678/0001-90'), isFalse, reason: 'CNPJ com DV incorreto deveria ser inválido');
      expect(validarCNPJ('11111111111111'), isFalse, reason: 'CNPJ numérico inválido (111...) passou');
      expect(validarCNPJ(''), isFalse, reason: 'CNPJ vazio deveria ser inválido');
      expect(validarCNPJ(null), isFalse, reason: 'CNPJ null deveria ser inválido');
    });

    test('Testando gerarCNPJ', () {
      final cnpjGerado = gerarCNPJ();
      expect(cnpjGerado.length, 14, reason: 'O CNPJ gerado deve ter exatamente 14 caracteres');
      expect(validarCNPJ(cnpjGerado), isTrue, reason: 'O CNPJ gerado aleatoriamente deve ser válido matematicamente');

      final cnpjFormatadoGerado = gerarCNPJ(true);
      expect(cnpjFormatadoGerado.length, 18, reason: 'O CNPJ gerado com máscara deve ter 18 caracteres');
      expect(validarCNPJ(cnpjFormatadoGerado), isTrue, reason: 'O CNPJ formatado gerado deve ser válido');
    });

    test('Testando formatarCNPJ', () {
      expect(formatarCNPJ('12345678000195'), '12.345.678/0001-95', reason: 'Falha ao formatar CNPJ numérico');
      expect(formatarCNPJ('12ABC34501DE35'), '12.ABC.345/01DE-35', reason: 'Falha ao formatar CNPJ alfanumérico');
      expect(formatarCNPJ('123'), '123', reason: 'CNPJs com tamanho incorreto devem ser devolvidos intactos');
    });

    test('Testando limparCNPJ', () {
      expect(limparCNPJ('12.345.678/0001-95'), '12345678000195', reason: 'Falha ao limpar CNPJ numérico');
      expect(limparCNPJ('12.ABC.345/01DE-35'), '12ABC34501DE35', reason: 'Falha ao limpar CNPJ alfanumérico');
      expect(limparCNPJ('**12--..AB??//'), '12AB', reason: 'Falha ao remover caracteres bizarros');
    });
  });
}
