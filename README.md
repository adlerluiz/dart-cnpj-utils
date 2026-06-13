# cnpj_utils

Um validador e gerador de CNPJ simples, rápido e sem dependências. Possui suporte total ao **novo formato alfanumérico** de CNPJs implementado pela Receita Federal a partir de 2026.

## Instalação

Adicione `cnpj_utils` às dependências no seu `pubspec.yaml`:

```yaml
dependencies:
  cnpj_utils: ^1.0.0
```

E instale usando:

```bash
dart pub get
```

## Como usar

O pacote exporta as funções `validarCNPJ`, `gerarCNPJ`, `formatarCNPJ` e `limparCNPJ`.

### Validando CNPJ

A validação retorna `true` caso o CNPJ seja válido e `false` caso seja inválido, limpando automaticamente máscaras e caracteres especiais.

```dart
import 'package:cnpj_utils/cnpj_utils.dart';

void main() {
  // Validação de CNPJ Numérico (com ou sem máscara)
  print(validarCNPJ('12.345.678/0001-95')); // true
  print(validarCNPJ('12345678000195')); // true

  // Validação de CNPJ no novo formato Alfanumérico
  print(validarCNPJ('12ABC34501DE35')); // true
}
```

### Gerando CNPJ Alfanumérico

A função de geração cria um CNPJ aleatório válido, seguindo as novas regras de 2026.

```dart
import 'package:cnpj_utils/cnpj_utils.dart';

void main() {
  // Gera um CNPJ sem máscara (Ex: 3A4B5C6D7E8F95)
  print(gerarCNPJ()); 

  // Gera um CNPJ formatado com máscara (Ex: 3A.4B5.C6D/7E8F-95)
  print(gerarCNPJ(true));
}
```

### Formatando CNPJ

Se você já tiver um CNPJ limpo e quiser adicionar a máscara padrão.

```dart
import 'package:cnpj_utils/cnpj_utils.dart';

void main() {
  // Formata um CNPJ numérico
  print(formatarCNPJ('12345678000195')); // "12.345.678/0001-95"

  // Formata um CNPJ alfanumérico
  print(formatarCNPJ('12ABC34501DE35')); // "12.ABC.345/01DE-35"
}
```

### Limpando CNPJ

Remove pontos, barras, traços e qualquer outro caractere inválido, retornando apenas números e letras.

```dart
import 'package:cnpj_utils/cnpj_utils.dart';

void main() {
  print(limparCNPJ('12.345.678/0001-95')); // "12345678000195"
  print(limparCNPJ('12.ABC.345/01DE-35')); // "12ABC34501DE35"
}
```

## Licença
BSD 3-Clause
