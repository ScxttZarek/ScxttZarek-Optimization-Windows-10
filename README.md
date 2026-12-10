<div align="center">

<img src="https://img.shields.io/badge/ScxttZarek%20Tools%20%C2%B7%20Windows-F97316?style=for-the-badge" alt="ScxttZarek Tools · Windows">

# ScxttZarek Optimization | Windows 10

**Otimização e manutenção do Windows 10 em PowerShell.**

![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Version](https://img.shields.io/badge/version-2.0.0-blue.svg)

[Portfólio de ScxttZarek](https://github.com/ScxttZarek) · [Código-fonte](https://github.com/ScxttZarek/ScxttZarek-Optimization-Windows-10)

</div>

---

> [!WARNING]
> O suporte padrão do Windows 10 terminou em **14 de outubro de 2025**. Este script não substitui atualizações de segurança do sistema operacional.

## 🚀 Como usar

### 1. Baixe o arquivo principal

👉 **[ScxttZarek-Optimization-Windows-10.ps1](ScxttZarek-Optimization-Windows-10.ps1)**

No GitHub, abra o arquivo e use **Download raw file**.

### 2. Abra o PowerShell como Administrador

Pesquise por **PowerShell** ou **Terminal**, clique com o botão direito e escolha **Executar como administrador**.

### 3. Execute o arquivo

Entre na pasta onde ele foi baixado e rode:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\ScxttZarek-Optimization-Windows-10.ps1"
```

A ferramenta abre a própria interface, verifica o Windows 10 e pede autorização antes de cada etapa. Pressionar Enter, N ou digitar uma resposta diferente de S/SIM **não autoriza** a ação.

## 🔧 O que ele faz

- limpa arquivos temporários;
- executa manutenção e reparo com DISM;
- executa SFC e CHKDSK;
- otimiza HDD/SSD usando o método apropriado do Windows;
- limpa o cache DNS;
- verifica a memória virtual;
- verifica/ativa o Game Mode;
- oferece modo visual mais leve;
- permite desativar Game DVR;
- permite escolher o plano de energia;
- pode atualizar aplicativos pelo Winget;
- cria log da execução na Área de Trabalho.

## 🧹 Aplicativos opcionais — versão 2.0

### Como funciona

1. O programa exibe a conta Windows utilizada na sessão.
2. Detecta apenas os candidatos instalados e removíveis da conta atual, a partir de uma lista fechada de identificadores.
3. Apresenta a lista completa de candidatos, a ação proposta e o impacto de cada um.
4. Pede autorização individual para cada item (S/SIM = autorizar; Enter/N = preservar).
5. Exibe uma segunda lista contendo **somente os itens autorizados**. Exige uma confirmação final antes de executar.
6. Verifica o resultado de cada ação e mostra um resumo final.

> [!IMPORTANT]
> A desinstalação é opcional, pode apagar dados locais e nem sempre é reversível. Exporte seus dados antes de autorizar. A remoção não garante redução de RAM: aplicativos fechados podem ocupar apenas espaço em disco. Não são removidos pacotes protegidos, frameworks, pacotes de recursos ou componentes integrados à pesquisa do Windows. A edição independente da Cortana é incluída; a versão integrada antiga é preservada.
>
> O escopo é a conta que executa o PowerShell. Não há desinstalação para todos os usuários, remoção de provisionamento ou remoção indiscriminada de pacotes.

### Catálogo de desinstalação (37 candidatos)

| Aplicativo | Identificador exato | Impacto a avaliar antes de autorizar |
| --- | --- | --- |
| Cortana (app independente) | `Microsoft.549981C3F5F10` | Assistente descontinuada; nao remove a Pesquisa do Windows. |
| Paint 3D | `Microsoft.MSPaint` | Perde o editor 3D; pode nao ser reinstalavel. Nao remove o Paint classico. |
| Visualizador 3D | `Microsoft.Microsoft3DViewer` | Perde a visualizacao 3D; pode nao ser reinstalavel. |
| Print 3D | `Microsoft.Print3D` | Perde a impressao 3D por este aplicativo. |
| Solitaire Collection | `Microsoft.MicrosoftSolitaireCollection` | Perde o jogo e eventuais dados locais. |
| Microsoft Noticias | `Microsoft.BingNews` | Perde o aplicativo de noticias. |
| Microsoft Clima | `Microsoft.BingWeather` | Perde o aplicativo de previsao do tempo. |
| Microsoft Financas | `Microsoft.BingFinance` | Perde o aplicativo de financas. |
| Microsoft Esportes | `Microsoft.BingSports` | Perde o aplicativo de esportes. |
| Microsoft Viagens | `Microsoft.BingTravel` | Perde o aplicativo de viagens. |
| Microsoft Receitas | `Microsoft.BingFoodAndDrink` | Perde o aplicativo de receitas. |
| Saude e Fitness | `Microsoft.BingHealthAndFitness` | Perde este aplicativo e dados locais. |
| Mapas | `Microsoft.WindowsMaps` | Perde o aplicativo e mapas offline; nao altera a pilha de rede. |
| Hub de Comentarios | `Microsoft.WindowsFeedbackHub` | Perde o aplicativo de envio de feedback. |
| Dicas / Introducao | `Microsoft.Getstarted` | Perde as dicas e introducao ao Windows. |
| Obter Ajuda | `Microsoft.GetHelp` | Atalhos de ajuda podem deixar de abrir o aplicativo. |
| Skype | `Microsoft.SkypeApp` | Perde o aplicativo de chamadas; confirme se nao usa. |
| Microsoft Whiteboard | `Microsoft.Whiteboard` | Perde o aplicativo de quadro branco. |
| Microsoft To Do | `Microsoft.Todos` | Perde o aplicativo de tarefas; confira a sincronizacao. |
| Microsoft Copilot (app) | `Microsoft.Copilot` | Perde o aplicativo; nao remove Edge nem WebView2. |
| Hub Microsoft 365 / Office | `Microsoft.MicrosoftOfficeHub` | Perde o hub, nao os programas Office tradicionais. |
| Portal de Realidade Misturada | `Microsoft.MixedReality.Portal` | Perde a interface de realidade misturada; nao remova se usa VR. |
| Groove Musica / Media Player | `Microsoft.ZuneMusic` | Perde o player de musica; tenha outro player. |
| Filmes e TV | `Microsoft.ZuneVideo` | Perde o player de videos; tenha outro player. |
| Vincular ao Celular | `Microsoft.YourPhone` | Perde a integracao com o smartphone. |
| Email e Calendario antigos | `microsoft.windowscommunicationsapps` | Pode perder emails/eventos locais; exporte antes. |
| Microsoft Pessoas | `Microsoft.People` | Pode perder contatos locais; exporte antes. |
| Novo Outlook | `Microsoft.OutlookForWindows` | Perde acesso ao app e pode perder dados locais nao sincronizados. |
| Microsoft Teams | `MSTeams` | Perde o aplicativo de reunioes e mensagens. |
| Microsoft Teams (variante) | `MicrosoftTeams` | Perde o aplicativo de reunioes e mensagens. |
| Fotos | `Microsoft.Windows.Photos` | Perde o visualizador de imagens; tenha alternativa. |
| Camera | `Microsoft.WindowsCamera` | Perde o app de camera; nao remove drivers. |
| Gravador de Voz | `Microsoft.WindowsSoundRecorder` | Perde o gravador; salve gravacoes primeiro. |
| Alarmes e Relogio | `Microsoft.WindowsAlarms` | Perde alarmes e temporizadores. |
| OneNote | `Microsoft.Office.OneNote` | Perde o app; sincronize ou exporte anotacoes primeiro. |
| Xbox Console Companion | `Microsoft.XboxApp` | Perde recursos do app Xbox antigo. Preserve se usa Xbox. |
| Xbox / Game Pass | `Microsoft.GamingApp` | Pode perder acesso ao Game Pass e recursos do Xbox; preserve se joga. |

A lista em execução depende dos pacotes instalados, da edição e da build do Windows 10; candidatos ausentes ou protegidos são ignorados.

### O que pode ser desativado sem desinstalar

| Recurso | Ação | Impacto |
| --- | --- | --- |
| OneDrive | Desativar entrada conhecida da inicialização | Sincronização pode não iniciar até abrir o OneDrive |
| Teams | Desativar entrada conhecida da inicialização | Pode não receber mensagens até iniciar |
| Microsoft Edge | Desativar entrada de inicialização conhecida | Primeira abertura pode demorar mais; entrada pode ser recriada |
| Xbox Game DVR | Desativar captura/gravação | Capturas integradas do Windows deixam de funcionar |

Entradas de inicialização são verificadas novamente antes de serem alteradas, e seus valores originais são salvos em JSON em `%LOCALAPPDATA%\ScxttZarek\Optimization\StartupBackups`. Para reverter, prefira reativar a inicialização nas configurações do próprio aplicativo ou do Windows. O backup contém o nome, tipo e valor original da entrada para restauração manual.

Notícias e interesses, permissões de aplicativos em segundo plano e início rápido/modo de segundo plano do Edge são orientações **manuais**; o programa não impõe políticas globais do Windows nem afirma ter desativado estas funções automaticamente.

### Segurança das etapas existentes

- Cada etapa de manutenção também exige confirmação, inclusive ponto de restauração, DISM, SFC, CHKDSK, limpeza, ajustes de memória virtual, energia, Game Mode e reinício.
- O log é opcional. As atualizações via Winget são revisadas por ID e autorizadas uma a uma; não há aceite automático de contratos ou atualização em massa.
- Limpeza de Disco abre a interface nativa para o usuário selecionar as categorias. A limpeza de temporários ignora pastas redirecionadas, links e arquivos em uso.
- Não há execução fora do Windows 10 cliente. Nenhuma ação de aplicativo é executada só por ter permissão de administrador.

## 🛡️ O que ele NÃO faz

O script não desativa Defender, Windows Update, SysMain, Windows Search ou o arquivo de paginação. Também não aplica tweaks de HPET/BCD, não apaga Prefetch indiscriminadamente e não usa `DISM /ResetBase`.

## 📁 Arquivos principais

```text
README.md
LICENSE
ScxttZarek-Optimization-Windows-10.ps1
```

O workflow em `.github/workflows/` faz apenas verificações de sintaxe e regras de segurança, sem executar as ações do otimizador.

## 📄 Licença

MIT License — Copyright © 2026 ScxttZarek.

Leia o script antes de executar alterações administrativas em uma máquina importante.

---

<div align="center">Projeto de <a href="https://github.com/ScxttZarek">ScxttZarek</a></div>
