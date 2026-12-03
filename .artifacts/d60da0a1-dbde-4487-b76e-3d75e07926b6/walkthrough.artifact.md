# Walkthrough - Correção do Produtor PDF

Concluí a alteração para garantir que o campo **Produtor (Producer)** do comprovativo PDF contenha o valor exato solicitado, sem o link do GitHub inserido automaticamente pela biblioteca.

## Alterações Realizadas

### [comprovativo_service.dart](file:///C:/Users/Rafael/multicaixa/lib/comprovativo_service.dart)

Implementei um "hack" técnico no método `_criarDocumentoComMetadados`.
A biblioteca `pdf` do Flutter concatena o seu link de GitHub por padrão no construtor. Para evitar isso, agora o código:
1. Instancia o documento.
2. Percorre a lista de objetos internos do PDF.
3. Localiza o objeto de metadados (`PdfInfo`).
4. **Força a gravação** do valor `iText® 5.5.13.3 ©2000-2022 iText Group NV (AGPL-version)` diretamente no dicionário de parâmetros, ignorando o processamento padrão da biblioteca.

## Verificação

- A lógica foi aplicada no ponto central de criação de PDFs do serviço.
- O uso de `PdfString.fromString` garante que o formato do dado seja compatível com a especificação PDF 1.7.

> [!TIP]
> Ao gerar o comprovativo agora, pode verificar as propriedades do ficheiro. O link do GitHub não deverá mais aparecer no campo "Produtor".

render_diffs(file:///C:/Users/Rafael/multicaixa/lib/comprovativo_service.dart)
