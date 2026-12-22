# PDV M.E Mobile

Ponto de venda da **c.rsoftware** para celular e tablet Android.

## O que é

- Venda, estoque, caixa, financeiro e cadastros no aparelho.
- Os dados da loja ficam salvos **no próprio aparelho**, com backup JSON
  exportável e importável (Sistema → Backup).
- Funções avançadas (crediário, relatórios completos, etiquetas,
  consignação, comissões/colaboradores, backup automático e multiusuário)
  fazem parte do plano pago, liberado pela licença.
- Prime: R$ 10,00 por 30 dias no Pix (Asaas), direto na tela Licença
  do aplicativo. A licença fica neste aparelho (sem conta); renovando
  antes de vencer, os 30 dias somam na validade atual.

## Estrutura

- `app/src/main/assets/index.html` — interface e regras do PDV.
- `app/src/main/java/br/com/crsoftware/pdvme/MainActivity.java` —
  aplicativo Android (WebView) com salvar em Downloads, importar backup
  e copiar texto.
- Pacote: `br.com.crsoftware.pdvme` · versão 1.5 (código 6) ·
  Android 7.0 ou mais novo.

## Atualização e plano

Quando sair uma versão nova, o aviso aparece dentro do aplicativo
(tela Licença → Atualização do aplicativo) e na lojinha. Baixe e
instale **por cima** da versão instalada: os dados e o plano Prime
continuam. **Não desinstale** o aplicativo: desinstalar apaga os
dados e o plano deste aparelho.

## Download

O APK instalável fica na área de **Releases** deste repositório e na
loja de aplicativos da c.rsoftware.

## Segurança

Nenhuma chave de assinatura, senha ou dado de cliente faz parte deste
repositório.
