# ForPM

O ForPM transforma seus documentos `.docx` e apresentações `.pptx` em **modelos reutilizáveis** e
gera os arquivos preenchidos, um a um ou em lote a partir de uma planilha. Tudo roda **no seu
computador**: nenhum documento é enviado para a internet, o app funciona sem conexão e a CAMPANARI
não recebe nenhum dado seu. O ForPM é **gratuito**.

_English summary below._

## Baixar

Na página da **[versão mais recente](https://github.com/ronaldcampanari/forpm/releases/latest)**,
em **Assets**:

| Sistema                                          | Arquivo                        |
| ------------------------------------------------ | ------------------------------ |
| Windows 10 ou 11 (64 bits)                       | `ForPM_<versão>_x64-setup.exe` |
| macOS 12 ou mais recente (Apple Silicon e Intel) | `ForPM_<versão>_universal.dmg` |

Na mesma página estão o `LEIA-ME.txt` (instruções completas), os Termos de Uso e a Política de
Privacidade e o `SHA256SUMS.txt`.

## Instalar

Os instaladores ainda **não têm assinatura digital**, então o sistema avisa na primeira abertura.
O aviso não significa que o arquivo tenha problema; para ter certeza de que é o original, confira
o SHA-256 (abaixo).

- **Windows:** abra o `.exe`. Se aparecer "O Windows protegeu o computador", clique em **Mais
  informações › Executar assim mesmo**. O ForPM é instalado só para o seu usuário, sem senha de
  administrador.
- **macOS:** abra o `.dmg` e arraste o **ForPM** para **Aplicativos**. Na primeira abertura, o
  macOS bloqueia: clique em **OK**, abra **Ajustes do Sistema › Privacidade e Segurança** e clique
  em **Abrir Mesmo Assim**.

Casos especiais (Controle inteligente de aplicativos do Windows 11, "app danificado" no macOS)
estão no `LEIA-ME.txt`.

## Conferir o SHA-256

Calcule o código do arquivo baixado e compare com a linha dele no `SHA256SUMS.txt`; precisam ser
idênticos.

```powershell
Get-FileHash .\ForPM_<versão>_x64-setup.exe -Algorithm SHA256
```

```bash
shasum -a 256 ForPM_<versão>_universal.dmg
```

## Atualizar

O ForPM não procura versão nova sozinho. Baixe a versão mais recente aqui e instale por cima da
antiga: seus modelos e preferências continuam lá.

## Seus dados

Os modelos ficam só no seu computador. Faça backup em **Configurações › Backup › Exportar** e
guarde o `.zip` num lugar seguro.

## Contato

Problemas e sugestões: **forpm@campanari.app**. Em **Configurações › Ajuda › Relatar problema ou
enviar sugestão**, o ForPM monta um relatório (sem os seus documentos) para você copiar no e-mail.

## Licença

Uso gratuito, nos termos dos **Termos de Uso** que acompanham cada versão. Você pode repassar os
instaladores originais, sem modificação e sem cobrança. O código-fonte não é distribuído aqui.

---

## English

ForPM turns your `.docx` documents and `.pptx` presentations into reusable templates and generates
the filled-in files. Everything runs **on your computer**: no document is uploaded, it works
offline and it is **free**.

Download the `.exe` (Windows) or `.dmg` (macOS) from the
**[latest release](https://github.com/ronaldcampanari/forpm/releases/latest)**. The installers are
not code-signed yet: on Windows choose **More info › Run anyway**; on macOS go to **System
Settings › Privacy & Security › Open Anyway**. Verify the download against `SHA256SUMS.txt`. Full
instructions are in `README.txt`, on the same page. Contact: **forpm@campanari.app**.
