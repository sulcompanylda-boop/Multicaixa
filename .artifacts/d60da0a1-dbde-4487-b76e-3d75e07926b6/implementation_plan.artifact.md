# Plano de Implementação - Correção do Metadado "Producer" no PDF

Este plano visa remover a concatenação automática do link do GitHub da biblioteca `dart_pdf` no campo "Producer" das propriedades do PDF, garantindo que o valor exibido seja exatamente `iText® 5.5.13.3 ©2000-2022 iText Group NV (AGPL-version)`.

## Problema
A biblioteca `pdf` usada no Flutter adiciona automaticamente `(https://github.com/DavBfr/dart_pdf)` ao final da string definida no campo `producer` durante a criação do objeto `PdfInfo`. Como este comportamento está codificado no construtor da biblioteca, precisamos de intervir no objeto após a sua instância, mas antes da serialização final.

## Mudanças Propostas

### Comprovativo Service

#### [MODIFY] [comprovativo_service.dart](file:///C:/Users/Rafael/multicaixa/lib/comprovativo_service.dart)

Alterar o método `_criarDocumentoComMetadados` para:
1. Criar o documento normalmente com os metadados.
2. Localizar o objeto `PdfInfo` dentro da lista de objetos do `PdfDocument`.
3. Sobrescrever manualmente a entrada `/Producer` no dicionário de parâmetros do objeto com o valor exato desejado, utilizando `PdfString.fromString`.

```dart
// Exemplo da lógica a ser aplicada:
for (final obj in doc.document.objects) {
  if (obj is PdfInfo) {
    obj.params['/Producer'] = PdfString.fromString('iText® 5.5.13.3 ©2000-2022 iText Group NV (AGPL-version)');
  }
}
```

## Plano de Verificação

### Verificação Manual
1. Gerar um novo comprovativo no aplicativo.
2. Abrir o ficheiro PDF gerado num leitor de PDF (Adobe Acrobat, Chrome, ou visualizador do sistema).
3. Verificar as **Propriedades do Documento** (Ctrl+D ou Cmd+I).
4. Validar se o campo **Produtor (Producer)** contém apenas o texto solicitado, sem o link do GitHub.
