# SPDX-License-Identifier: MIT
# Copyright (c) 2026 ScxttZarek
# ScxttZarek Optimization - Windows 10
# Version: 2.0.0

& {

# ============================================================
# ScxttZarek Optimization
# Windows 10 Universal Edition
# Notebooks & Desktops
# ============================================================

$ErrorActionPreference = "Continue"
$Host.UI.RawUI.WindowTitle = "ScxttZarek Optimization | Windows 10 Universal"

function Banner {
    Clear-Host
    Write-Host ""
    Write-Host " =====================================================================" -ForegroundColor DarkCyan
    Write-Host ""
    Write-Host "          S C X T T Z A R E K   O P T I M I Z A T I O N" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "                 WINDOWS 10 | UNIVERSAL EDITION" -ForegroundColor White
    Write-Host "                    NOTEBOOKS & DESKTOPS" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host " =====================================================================" -ForegroundColor DarkCyan
    Write-Host ""
}

function Info($Texto) {
    Write-Host " [INFO] " -ForegroundColor Cyan -NoNewline
    Write-Host $Texto -ForegroundColor White
}

function OK($Texto) {
    Write-Host " [ OK ] " -ForegroundColor Green -NoNewline
    Write-Host $Texto -ForegroundColor White
}

function Warn($Texto) {
    Write-Host " [ !! ] " -ForegroundColor Yellow -NoNewline
    Write-Host $Texto -ForegroundColor White
}

function Fail($Texto) {
    Write-Host " [ERRO] " -ForegroundColor Red -NoNewline
    Write-Host $Texto -ForegroundColor White
}

function Separator {
    Write-Host ""
    Write-Host " ---------------------------------------------------------------------" -ForegroundColor DarkGray
    Write-Host ""
}

function Confirmar {
    param([string]$Pergunta)
    return ((Read-Host "$Pergunta [s/N]") -match '^(s|sim)$')
}

function PodeRemoverApp {
    param($Pacote)
    return ($null -ne $Pacote -and
        $null -ne $Pacote.PSObject.Properties['NonRemovable'] -and
        $Pacote.NonRemovable -eq $false -and
        $Pacote.IsFramework -ne $true -and
        $Pacote.IsResourcePackage -ne $true -and
        -not [string]::IsNullOrWhiteSpace($Pacote.PackageFullName))
}

function CriarCatalogoApps {
    # Lista fechada de pacotes EXATOS. Nao use curingas, AllUsers, DISM ou
    # Remove-AppxProvisionedPackage. Pacotes ausentes/protegidos sao ignorados.
    @(
        @{ Id='Microsoft.549981C3F5F10'; Nome='Cortana (app independente)'; Impacto='Assistente descontinuada; nao remove a Pesquisa do Windows.' }
        @{ Id='Microsoft.MSPaint'; Nome='Paint 3D'; Impacto='Perde o editor 3D; pode nao ser reinstalavel. Nao remove o Paint classico.' }
        @{ Id='Microsoft.Microsoft3DViewer'; Nome='Visualizador 3D'; Impacto='Perde a visualizacao 3D; pode nao ser reinstalavel.' }
        @{ Id='Microsoft.Print3D'; Nome='Print 3D'; Impacto='Perde a impressao 3D por este aplicativo.' }
        @{ Id='Microsoft.MicrosoftSolitaireCollection'; Nome='Solitaire Collection'; Impacto='Perde o jogo e eventuais dados locais.' }
        @{ Id='Microsoft.BingNews'; Nome='Microsoft Noticias'; Impacto='Perde o aplicativo de noticias.' }
        @{ Id='Microsoft.BingWeather'; Nome='Microsoft Clima'; Impacto='Perde o aplicativo de previsao do tempo.' }
        @{ Id='Microsoft.BingFinance'; Nome='Microsoft Financas'; Impacto='Perde o aplicativo de financas.' }
        @{ Id='Microsoft.BingSports'; Nome='Microsoft Esportes'; Impacto='Perde o aplicativo de esportes.' }
        @{ Id='Microsoft.BingTravel'; Nome='Microsoft Viagens'; Impacto='Perde o aplicativo de viagens.' }
        @{ Id='Microsoft.BingFoodAndDrink'; Nome='Microsoft Receitas'; Impacto='Perde o aplicativo de receitas.' }
        @{ Id='Microsoft.BingHealthAndFitness'; Nome='Saude e Fitness'; Impacto='Perde este aplicativo e dados locais.' }
        @{ Id='Microsoft.WindowsMaps'; Nome='Mapas'; Impacto='Perde o aplicativo e mapas offline; nao altera a pilha de rede.' }
        @{ Id='Microsoft.WindowsFeedbackHub'; Nome='Hub de Comentarios'; Impacto='Perde o aplicativo de envio de feedback.' }
        @{ Id='Microsoft.Getstarted'; Nome='Dicas / Introducao'; Impacto='Perde as dicas e introducao ao Windows.' }
        @{ Id='Microsoft.GetHelp'; Nome='Obter Ajuda'; Impacto='Atalhos de ajuda podem deixar de abrir o aplicativo.' }
        @{ Id='Microsoft.SkypeApp'; Nome='Skype'; Impacto='Perde o aplicativo de chamadas; confirme se nao usa.' }
        @{ Id='Microsoft.Whiteboard'; Nome='Microsoft Whiteboard'; Impacto='Perde o aplicativo de quadro branco.' }
        @{ Id='Microsoft.Todos'; Nome='Microsoft To Do'; Impacto='Perde o aplicativo de tarefas; confira a sincronizacao.' }
        @{ Id='Microsoft.Copilot'; Nome='Microsoft Copilot (app)'; Impacto='Perde o aplicativo; nao remove Edge nem WebView2.' }
        @{ Id='Microsoft.MicrosoftOfficeHub'; Nome='Hub Microsoft 365 / Office'; Impacto='Perde o hub, nao os programas Office tradicionais.' }
        @{ Id='Microsoft.MixedReality.Portal'; Nome='Portal de Realidade Misturada'; Impacto='Perde a interface de realidade misturada; nao remova se usa VR.' }
        @{ Id='Microsoft.ZuneMusic'; Nome='Groove Musica / Media Player'; Impacto='Perde o player de musica; tenha outro player.' }
        @{ Id='Microsoft.ZuneVideo'; Nome='Filmes e TV'; Impacto='Perde o player de videos; tenha outro player.' }
        @{ Id='Microsoft.YourPhone'; Nome='Vincular ao Celular'; Impacto='Perde a integracao com o smartphone.' }
        @{ Id='microsoft.windowscommunicationsapps'; Nome='Email e Calendario antigos'; Impacto='Pode perder emails/eventos locais; exporte antes.' }
        @{ Id='Microsoft.People'; Nome='Microsoft Pessoas'; Impacto='Pode perder contatos locais; exporte antes.' }
        @{ Id='Microsoft.OutlookForWindows'; Nome='Novo Outlook'; Impacto='Perde acesso ao app e pode perder dados locais nao sincronizados.' }
        @{ Id='MSTeams'; Nome='Microsoft Teams'; Impacto='Perde o aplicativo de reunioes e mensagens.' }
        @{ Id='MicrosoftTeams'; Nome='Microsoft Teams (variante)'; Impacto='Perde o aplicativo de reunioes e mensagens.' }
        @{ Id='Microsoft.Windows.Photos'; Nome='Fotos'; Impacto='Perde o visualizador de imagens; tenha alternativa.' }
        @{ Id='Microsoft.WindowsCamera'; Nome='Camera'; Impacto='Perde o app de camera; nao remove drivers.' }
        @{ Id='Microsoft.WindowsSoundRecorder'; Nome='Gravador de Voz'; Impacto='Perde o gravador; salve gravacoes primeiro.' }
        @{ Id='Microsoft.WindowsAlarms'; Nome='Alarmes e Relogio'; Impacto='Perde alarmes e temporizadores.' }
        @{ Id='Microsoft.Office.OneNote'; Nome='OneNote'; Impacto='Perde o app; sincronize ou exporte anotacoes primeiro.' }
        @{ Id='Microsoft.XboxApp'; Nome='Xbox Console Companion'; Impacto='Perde recursos do app Xbox antigo. Preserve se usa Xbox.' }
        @{ Id='Microsoft.GamingApp'; Nome='Xbox / Game Pass'; Impacto='Pode perder acesso ao Game Pass e recursos do Xbox; preserve se joga.' }
    )
}

function Get-InventarioInicializacao {
    # Somente entradas conhecidas da conta atual, sem encerrar processos,
    # mexer em servicos, tarefas do sistema ou drivers.
    $Run = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
    if (-not (Test-Path -LiteralPath $Run)) { return }
    $Key = Get-Item -LiteralPath $Run -ErrorAction Stop
    foreach ($Name in $Key.GetValueNames()) {
        $Value = $Key.GetValue($Name, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
        if ($Value -isnot [string]) { continue }
        $Kind = $Key.GetValueKind($Name).ToString()
        if ($Kind -notin @('String','ExpandString')) { continue }
        $Label = $null
        $Impact = $null
        if ($Name -eq 'OneDrive' -and $Value -match '(?i)OneDrive\.exe\b') {
            $Label = 'OneDrive (inicializacao automatica)'
            $Impact = 'Arquivos nao sao apagados; a sincronizacao pode parar apos entrar no Windows ate abrir o OneDrive.'
        } elseif ($Name -in @('com.squirrel.Teams.Teams','Teams','MicrosoftTeams') -and $Value -match '(?i)(Teams\.exe|ms-teams\.exe|\\Teams\\Update\.exe)\b') {
            $Label = 'Teams (inicializacao automatica)'
            $Impact = 'O Teams fica instalado, mas pode nao iniciar nem notificar ate ser aberto.'
        } elseif ($Name -match '^MicrosoftEdgeAutoLaunch(?:_[0-9A-Fa-f]+)?$' -and $Value -match '(?i)msedge\.exe\b') {
            $Label = 'Microsoft Edge (entrada de inicializacao)'
            $Impact = 'Nao remove Edge/WebView2. Pode tornar a primeira abertura mais lenta; Edge pode recriar a entrada.'
        }
        if ($Label) {
            [pscustomobject]@{ Nome=$Label; Tipo='DESATIVAR INICIALIZACAO'; Impacto=$Impact; Chave=$Run; Entrada=$Name; Valor=$Value; TipoValor=$Kind }
        }
    }
}

function Desativar-EntradaInicializacao {
    param($Item)
    $Key = Get-Item -LiteralPath $Item.Chave -ErrorAction Stop
    $Current = $Key.GetValue($Item.Entrada, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
    if ($Current -cne $Item.Valor -or $Key.GetValueKind($Item.Entrada).ToString() -ne $Item.TipoValor) {
        throw "A entrada mudou desde a revisao; nenhuma alteracao aplicada."
    }
    $Pasta = Join-Path $env:LOCALAPPDATA 'ScxttZarek\Optimization\StartupBackups'
    New-Item -ItemType Directory -Path $Pasta -Force -ErrorAction Stop | Out-Null
    $Backup = Join-Path $Pasta ("startup-" + [guid]::NewGuid().ToString("N") + ".json")
    [pscustomobject]@{ Chave=$Item.Chave; Nome=$Item.Entrada; Valor=$Item.Valor; Tipo=$Item.TipoValor } |
        ConvertTo-Json -Depth 3 | Set-Content -LiteralPath $Backup -Encoding UTF8 -ErrorAction Stop
    Remove-ItemProperty -LiteralPath $Item.Chave -Name $Item.Entrada -ErrorAction Stop
    $Key = Get-Item -LiteralPath $Item.Chave -ErrorAction Stop
    if ($Key.GetValueNames() -contains $Item.Entrada) { throw 'Nao foi possivel confirmar a desativacao.' }
    OK "Inicializacao desativada. Backup local: $Backup"
}

function Limpar-Temporarios {
    param([string]$Path, [string]$Esperado)
    if ([string]::IsNullOrWhiteSpace($Path) -or [string]::IsNullOrWhiteSpace($Esperado)) {
        throw 'Caminho de temporarios vazio; limpeza ignorada.'
    }
    $Root = Get-Item -LiteralPath $Path -ErrorAction Stop
    $ExpectedFull = [IO.Path]::GetFullPath($Esperado).TrimEnd('\')
    if (-not $Root.PSIsContainer -or $Root.FullName.TrimEnd('\') -ine $ExpectedFull -or
        ($Root.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw 'Pasta temporaria personalizada ou redirecionada; limpeza ignorada por seguranca.'
    }
    $Pending = New-Object 'System.Collections.Generic.Stack[string]'
    $Pending.Push($Root.FullName)
    $Count = 0
    while ($Pending.Count -gt 0) {
        foreach ($Entry in @(Get-ChildItem -LiteralPath ($Pending.Pop()) -Force -ErrorAction SilentlyContinue)) {
            if ($Entry.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
            if ($Entry.PSIsContainer) { $Pending.Push($Entry.FullName) }
            else {
                try { Remove-Item -LiteralPath $Entry.FullName -Force -ErrorAction Stop; $Count++ }
                catch { } # Arquivos em uso ou protegidos permanecem.
            }
        }
    }
    Info "$Count arquivo(s) temporario(s) removido(s). Pastas e links preservados."
}

function Gerenciar-Apps {
    Separator
    Write-Host ' APLICATIVOS OPCIONAIS - REVISAO E PERMISSAO' -ForegroundColor Cyan
    Info "Conta atual: $([Security.Principal.WindowsIdentity]::GetCurrent().Name)"
    Warn 'Nenhum app sera desinstalado sem selecionar o item e confirmar a lista final.'
    Warn 'Desinstalar pode apagar dados locais e a reinstalacao nem sempre esta disponivel.'
    Info 'Apenas a conta atual; apps protegidos e dependencias ficam intactos.'
    if (-not (Confirmar 'Verificar aplicativos e entradas de inicializacao desta conta?')) { return }

    $Installed = @()
    try { $Installed = @(Get-AppxPackage -ErrorAction Stop) }
    catch { Warn 'Nao foi possivel listar apps da conta atual. Desinstalacoes ignoradas.' }
    $Candidatos = @()
    foreach ($Def in (CriarCatalogoApps)) {
        foreach ($Pacote in @($Installed | Where-Object { $_.Name -eq $Def.Id })) {
            if (-not (PodeRemoverApp $Pacote)) {
                Info "$($Def.Nome): pacote protegido ou nao removivel; preservado."
                continue
            }
            $Candidatos += [pscustomobject]@{
                Nome=$Def.Nome; Tipo='DESINSTALAR'; Impacto=$Def.Impacto;
                Id=$Def.Id; Pacote=$Pacote.PackageFullName
            }
        }
    }
    try { $Candidatos += @(Get-InventarioInicializacao) }
    catch { Warn 'Nao foi possivel verificar entradas de inicializacao; elas serao preservadas.' }
    # Configuracao atual, sem remover o Xbox, Game Bar ou dependencias.
    $Capture = (Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR' -Name AppCaptureEnabled -ErrorAction SilentlyContinue).AppCaptureEnabled
    $Dvr = (Get-ItemProperty 'HKCU:\System\GameConfigStore' -Name GameDVR_Enabled -ErrorAction SilentlyContinue).GameDVR_Enabled
    if ($Capture -ne 0 -or $Dvr -ne 0) {
        $Candidatos += [pscustomobject]@{ Nome='Xbox Game DVR / capturas do Windows'; Tipo='DESATIVAR CAPTURA'; Impacto='Desativa captura/gravacao de jogos do Windows. Nao desinstala Xbox, Game Bar ou Gaming Services. Pode reativar em Configuracoes > Jogos > Capturas.' }
    }

    if ($Candidatos.Count -eq 0) { Info 'Nenhum candidato elegivel encontrado.' }
    else {
        Write-Host ' LISTA COMPLETA DOS CANDIDATOS DETECTADOS' -ForegroundColor White
        for ($i=0; $i -lt $Candidatos.Count; $i++) {
            $Item = $Candidatos[$i]
            Write-Host (" [{0}] {1} - {2}" -f ($i+1), $Item.Tipo, $Item.Nome) -ForegroundColor Yellow
            Info "Impacto: $($Item.Impacto)"
        }
        $Selecionados = @()
        Separator
        Write-Host ' SELECAO INDIVIDUAL (Enter = preservar)' -ForegroundColor Cyan
        foreach ($Item in $Candidatos) {
            Info "$($Item.Tipo): $($Item.Nome)"
            Warn $Item.Impacto
            if (Confirmar 'Autoriza esta acao?') { $Selecionados += $Item }
        }
        Separator
        if ($Selecionados.Count -eq 0) { Info 'Nenhum aplicativo ou entrada sera alterado.' }
        else {
            Write-Host ' LISTA FINAL - ACOES AUTORIZADAS INDIVIDUALMENTE' -ForegroundColor Yellow
            foreach ($Item in $Selecionados) {
                Info "$($Item.Tipo): $($Item.Nome)"
                Warn $Item.Impacto
            }
            Warn 'Entradas de inicializacao terao backup local; dados dos apps nao terao backup automatico.'
            if (Confirmar 'CONFIRMA aplicar SOMENTE os itens da lista final?') {
                foreach ($Item in $Selecionados) {
                    try {
                        if ($Item.Tipo -eq 'DESINSTALAR') {
                            $Now = @(Get-AppxPackage -Name $Item.Id -ErrorAction Stop | Where-Object { $_.Name -eq $Item.Id -and $_.PackageFullName -eq $Item.Pacote })
                            if ($Now.Count -ne 1 -or -not (PodeRemoverApp $Now[0])) { throw 'Pacote mudou, esta ausente ou protegido; preservado.' }
                            Remove-AppxPackage -Package $Item.Pacote -ErrorAction Stop
                            if (@(Get-AppxPackage -Name $Item.Id -ErrorAction Stop | Where-Object { $_.Name -eq $Item.Id }).Count -gt 0) { throw 'Pacote ainda consta como instalado.' }
                            OK "DESINSTALADO: $($Item.Nome)"
                        } elseif ($Item.Tipo -eq 'DESATIVAR INICIALIZACAO') {
                            Desativar-EntradaInicializacao $Item
                            OK "DESATIVADO (inicializacao): $($Item.Nome)"
                        } elseif ($Item.Tipo -eq 'DESATIVAR CAPTURA') {
                            foreach ($Setting in @(
                                @{ Path='HKCU:\System\GameConfigStore'; Name='GameDVR_Enabled' },
                                @{ Path='HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR'; Name='AppCaptureEnabled' }
                            )) {
                                if (-not (Test-Path -LiteralPath $Setting.Path)) { New-Item -Path $Setting.Path -Force -ErrorAction Stop | Out-Null }
                                New-ItemProperty -Path $Setting.Path -Name $Setting.Name -PropertyType DWord -Value 0 -Force -ErrorAction Stop | Out-Null
                                if ((Get-ItemProperty -LiteralPath $Setting.Path -Name $Setting.Name -ErrorAction Stop).($Setting.Name) -ne 0) { throw 'Nao foi possivel confirmar a configuracao.' }
                            }
                            OK "DESATIVADO (captura): $($Item.Nome)"
                        } else { throw 'Tipo de acao nao permitido.' }
                        [void]$ResultadosApps.Add([pscustomobject]@{ Acao=$Item.Tipo; Aplicativo=$Item.Nome; Estado='CONFIRMADO' })
                    } catch {
                        Warn "NAO CONFIRMADO: $($Item.Nome) - $($_.Exception.Message)"
                        [void]$ResultadosApps.Add([pscustomobject]@{ Acao=$Item.Tipo; Aplicativo=$Item.Nome; Estado='AVISO/ERRO; confira manualmente' })
                    }
                }
            } else { Info 'Lista cancelada; nenhum candidato foi alterado.' }
        }
    }
    Separator
    Write-Host ' OPCOES MANUAIS E REVERSIVEIS (nenhuma mudanca automatica)' -ForegroundColor Cyan
    Info 'Noticias e interesses: botao direito na barra de tarefas > Noticias e interesses > Desativar.'
    Info 'Edge: edge://settings/system > desativar Inicio rapido e execucao em segundo plano, se desejar.'
    Info 'Apps em segundo plano: desative apenas os que nao precisam de notificacoes ou sincronizacao.'
    if (Confirmar 'Abrir configuracoes de aplicativos em segundo plano para revisar manualmente?') {
        try { Start-Process 'ms-settings:privacy-backgroundapps' -ErrorAction Stop }
        catch { Warn 'Nao foi possivel abrir as configuracoes.' }
    }
}

Banner

$Admin = (
    New-Object Security.Principal.WindowsPrincipal(
        [Security.Principal.WindowsIdentity]::GetCurrent()
    )
).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)

if (-not $Admin) {
    Fail "PowerShell nao esta sendo executado como Administrador."
    Write-Host ""
    Write-Host " Abra o menu Iniciar > Windows PowerShell > Executar como administrador." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Pressione ENTER para sair"
    return
}

OK "Permissao de Administrador confirmada."

try {
    $OS = Get-CimInstance Win32_OperatingSystem
    if ($OS.Caption -notlike "*Windows 10*" -or [int]$OS.BuildNumber -ge 22000 -or $OS.ProductType -ne 1) {
        Fail "Esta edicao funciona exclusivamente no Windows 10 cliente. Nenhuma alteracao aplicada."
        Read-Host "Pressione ENTER para sair"
        return
    }
    OK "Windows 10 detectado. Build $($OS.BuildNumber)."
    if ([int]$OS.BuildNumber -lt 19041) { Warn "Build anterior a 2004: a Cortana pode ser integrada ao sistema e sera preservada." }
}
catch {
    Fail "Nao consegui confirmar a versao do Windows. Nenhuma alteracao aplicada."
    return
}

$Desktop = [Environment]::GetFolderPath("Desktop")
$Log = Join-Path $Desktop ("ScxttZarek_Windows10_" + (Get-Date -Format "yyyy-MM-dd_HH-mm-ss") + ".log")

$LogAtivo = $false
Info "O log registra a execucao, incluindo hardware e resultados, na Area de Trabalho: $Log"
if (Confirmar 'Autoriza criar o arquivo de log local?') {
    try { Start-Transcript -Path $Log -ErrorAction Stop | Out-Null; $LogAtivo = $true; OK "Log iniciado." }
    catch { Warn "Nao foi possivel iniciar o log." }
}

Separator
Write-Host " INFORMACOES DO COMPUTADOR" -ForegroundColor Cyan
Write-Host ""

try {
    $PC  = Get-CimInstance Win32_ComputerSystem
    $CPU = Get-CimInstance Win32_Processor | Select-Object -First 1
    $GPU = Get-CimInstance Win32_VideoController
    $RAM = [math]::Round($PC.TotalPhysicalMemory / 1GB, 1)

    Info "Sistema : $($OS.Caption)"
    Info "Versao  : $($OS.Version)"
    Info "Build   : $($OS.BuildNumber)"
    Info "CPU     : $($CPU.Name)"
    Info "RAM     : $RAM GB"

    foreach ($G in $GPU) { Info "GPU     : $($G.Name)" }

    try {
        $PhysicalDisks = Get-PhysicalDisk -ErrorAction Stop
        foreach ($Disk in $PhysicalDisks) {
            $Size = [math]::Round($Disk.Size / 1GB)
            Info "Disco   : $($Disk.FriendlyName) | $($Disk.MediaType) | $Size GB"
        }
    }
    catch {
        $Disks = Get-CimInstance Win32_DiskDrive
        foreach ($Disk in $Disks) {
            $Size = [math]::Round($Disk.Size / 1GB)
            Info "Disco   : $($Disk.Model) | $Size GB"
        }
    }
}
catch {
    Warn "Algumas informacoes de hardware nao puderam ser obtidas."
}

try {
    $SystemDriveName = $env:SystemDrive.TrimEnd(":")
    $FreeBefore = (Get-PSDrive -Name $SystemDriveName).Free
} catch { $FreeBefore = 0 }

Separator
Write-Host " CONFIGURACAO DA OTIMIZACAO" -ForegroundColor Cyan
Write-Host ""
Info 'Todas as etapas pedem permissao. Enter ou N preservam a configuracao.'

Warn 'Lixeira: apagar arquivos e permanente; confira antes.'
$LimparLixeira = Confirmar 'Limpar a Lixeira?'
Warn 'Modo visual leve: desativa transparencia e reduz animacoes.'
$VisualLeve = Confirmar 'Aplicar modo visual leve?'

Write-Host ""
Write-Host " Perfil de energia:" -ForegroundColor White
Write-Host " [1] Manter atual"
Write-Host " [2] Balanceado"
Write-Host " [3] Alto desempenho (pode aumentar consumo, calor e ruido)"
$EnergyChoice = Read-Host " Escolha [1/2/3]"
if ($EnergyChoice -notmatch "^[123]$") { $EnergyChoice = "1" }

Warn 'Winget: pode baixar instaladores, alterar versoes e exigir termos ou reinicializacao.'
$AtualizarApps = Confirmar 'Revisar atualizacoes de programas via Winget?'

$ResultadosApps = New-Object System.Collections.ArrayList
$Resultados = New-Object System.Collections.ArrayList
$Impactos = @{
    'Criando ponto de restauracao' = 'Cria um ponto local de restauracao do sistema; nao e backup dos dados pessoais.'
    'Limpando temporarios do usuario' = 'Apaga arquivos temporarios da conta; salve trabalhos e feche apps antes.'
    'Limpando temporarios do Windows' = 'Apaga arquivos temporarios do sistema; arquivos em uso serao ignorados.'
    'Executando Limpeza de Disco' = 'Abre a ferramenta do Windows para voce revisar categorias e escolher o que apagar.'
    'Limpando cache do Delivery Optimization' = 'Remove cache de atualizacoes; arquivos podem precisar ser baixados novamente.'
    'Verificando estado da imagem do Windows' = 'DISM CheckHealth: verificacao rapida; pode ocupar recursos.'
    'Escaneando componentes do Windows' = 'DISM ScanHealth: verificacao que pode demorar.'
    'Reparando imagem do Windows' = 'DISM RestoreHealth: pode reparar componentes e baixar arquivos.'
    'Limpando componentes antigos do Windows' = 'DISM StartComponentCleanup: remove componentes obsoletos e pode limitar reversao de atualizacoes antigas.'
    'Verificando arquivos protegidos do Windows' = 'SFC pode substituir arquivos de sistema corrompidos.'
    'Verificando unidade do sistema' = 'CHKDSK /scan verifica a unidade e pode consumir disco.'
    'Otimizando unidades locais' = 'Defrag /O aplica a otimizacao recomendada para o tipo de disco; pode consumir disco por um tempo.'
    'Limpando cache DNS' = 'Descarta cache local de resolucao DNS; novas consultas serao feitas.'
    'Verificando memoria virtual' = 'Pode ativar o gerenciamento automatico do pagefile, alterando configuracao do sistema.'
    'Verificando Game Mode' = 'Pode ativar Game Mode na conta atual; altera configuracao de jogos.'
    'Configurando interface e recursos de jogos' = 'Aplica somente as opcoes visuais escolhidas antes; Game DVR e tratado na lista de apps.'
    'Configurando perfil de energia' = 'Pode mudar o plano conforme a selecao; alto desempenho aumenta consumo.'
}

$script:Total = 17
$script:Atual = 0

function Etapa {
    param([string]$Nome,[scriptblock]$Acao)

    $script:Atual++
    $Percent = [math]::Min(100, [math]::Round(($script:Atual / $script:Total) * 100))

    Write-Progress -Activity "ScxttZarek Optimization | Windows 10" `
        -Status "Etapa $script:Atual de $script:Total - $Nome" `
        -PercentComplete $Percent

    Separator
    Write-Host " [$script:Atual/$script:Total] $Nome" -ForegroundColor Cyan
    Write-Host ""

    Warn ($Impactos[$Nome])
    if (-not (Confirmar "Autoriza esta etapa?")) {
        Info "$Nome ignorado."
        [void]$Resultados.Add([pscustomobject]@{ Etapa=$Nome; Estado='IGNORADO' })
        return
    }
    try {
        $global:LASTEXITCODE = 0
        & $Acao
        if ($LASTEXITCODE -ne 0) { throw "Comando retornou codigo $LASTEXITCODE. Consulte a saida da etapa." }
        Write-Host ""
        Info "$Nome executado; veja a saida para detalhes."
        [void]$Resultados.Add([pscustomobject]@{ Etapa=$Nome; Estado='EXECUTADO (ver saida)' })
    }
    catch {
        Write-Host ""
        Warn "$Nome encontrou um problema."
        Warn $_.Exception.Message
        [void]$Resultados.Add([pscustomobject]@{ Etapa=$Nome; Estado='COM AVISO/ERRO' })
    }
}

Etapa "Criando ponto de restauracao" {
    try {
        Checkpoint-Computer -Description "ScxttZarek Optimization Windows 10" `
            -RestorePointType "MODIFY_SETTINGS" -ErrorAction Stop
        OK "Ponto de restauracao criado."
    } catch {
        Warn "Nao foi possivel criar o ponto de restauracao."
        Info "A Protecao do Sistema pode estar desativada ou ja existir um ponto recente."
    }
}

Gerenciar-Apps

Etapa "Limpando temporarios do usuario" {
    Limpar-Temporarios -Path $env:TEMP -Esperado (Join-Path $env:LOCALAPPDATA 'Temp')
}

Etapa "Limpando temporarios do Windows" {
    Limpar-Temporarios -Path (Join-Path $env:WINDIR 'Temp') -Esperado (Join-Path $env:SystemRoot 'Temp')
}

Etapa "Executando Limpeza de Disco" {
    $CleanMgr = "$env:SystemRoot\System32\cleanmgr.exe"
    if (Test-Path $CleanMgr) {
        Start-Process $CleanMgr -Wait -ErrorAction Stop
    } else {
        Warn "CleanMgr nao encontrado."
    }
}

Etapa "Limpando cache do Delivery Optimization" {
    try {
        Import-Module DeliveryOptimization -ErrorAction SilentlyContinue
        if (Get-Command Delete-DeliveryOptimizationCache -ErrorAction SilentlyContinue) {
            Delete-DeliveryOptimizationCache -Force -ErrorAction Stop
            OK "Cache do Delivery Optimization removido."
        } else {
            Info "Funcao nao disponivel nesta instalacao. Etapa ignorada."
        }
    } catch {
        Warn "Delivery Optimization nao pode ser limpo."
    }
}

Etapa "Verificando estado da imagem do Windows" { & DISM.exe /Online /Cleanup-Image /CheckHealth }
Etapa "Escaneando componentes do Windows" { & DISM.exe /Online /Cleanup-Image /ScanHealth }
Etapa "Reparando imagem do Windows" { & DISM.exe /Online /Cleanup-Image /RestoreHealth }
Etapa "Limpando componentes antigos do Windows" { & DISM.exe /Online /Cleanup-Image /StartComponentCleanup }
Etapa "Verificando arquivos protegidos do Windows" { & sfc.exe /scannow }
Etapa "Verificando unidade do sistema" { & chkdsk.exe $env:SystemDrive /scan }

Etapa "Otimizando unidades locais" {
    $LocalDisks = Get-CimInstance Win32_LogicalDisk | Where-Object { $_.DriveType -eq 3 -and $_.FileSystem }
    foreach ($Disk in $LocalDisks) {
        Write-Host ""
        Info "Otimizando $($Disk.DeviceID)"
        & defrag.exe $Disk.DeviceID /O /U /V
    }
}

Etapa "Limpando cache DNS" { & ipconfig.exe /flushdns }

Etapa "Verificando memoria virtual" {
    $System = Get-CimInstance Win32_ComputerSystem
    Info "AutomaticManagedPagefile = $($System.AutomaticManagedPagefile)"

    if ($System.AutomaticManagedPagefile -ne $true) {
        Warn "Gerenciamento automatico estava FALSE."
        Info "Alterando para TRUE..."
        Set-CimInstance -InputObject $System -Property @{ AutomaticManagedPagefile = $true } | Out-Null
        Start-Sleep -Seconds 1
        $System = Get-CimInstance Win32_ComputerSystem
    }

    if ($System.AutomaticManagedPagefile -eq $true) {
        OK "AutomaticManagedPagefile = TRUE"
    } else {
        Warn "Nao foi possivel ativar o gerenciamento automatico."
    }
}

Etapa "Verificando Game Mode" {
    $GameBar = "HKCU:\Software\Microsoft\GameBar"
    if (-not (Test-Path $GameBar)) { New-Item -Path $GameBar -Force | Out-Null }

    $Current = (Get-ItemProperty $GameBar -Name AutoGameModeEnabled -ErrorAction SilentlyContinue).AutoGameModeEnabled
    Info "AutoGameModeEnabled = $Current"

    if ($Current -ne 1) {
        Warn "Game Mode estava FALSE/desativado."
        Info "Alterando para TRUE..."
        New-ItemProperty -Path $GameBar -Name AutoGameModeEnabled -PropertyType DWord -Value 1 -Force | Out-Null
    }

    $Allow = (Get-ItemProperty $GameBar -Name AllowAutoGameMode -ErrorAction SilentlyContinue).AllowAutoGameMode
    if ($Allow -ne 1) {
        New-ItemProperty -Path $GameBar -Name AllowAutoGameMode -PropertyType DWord -Value 1 -Force | Out-Null
    }

    $Final = (Get-ItemProperty $GameBar -Name AutoGameModeEnabled -ErrorAction SilentlyContinue).AutoGameModeEnabled
    if ($Final -eq 1) { OK "Game Mode = TRUE" } else { Warn "Nao foi possivel confirmar o Game Mode." }
}

Etapa "Configurando interface e recursos de jogos" {
    if ($VisualLeve) {
        $Personalize = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
        if (-not (Test-Path $Personalize)) { New-Item $Personalize -Force | Out-Null }

        New-ItemProperty -Path $Personalize -Name EnableTransparency -PropertyType DWord -Value 0 -Force | Out-Null
        Set-ItemProperty -Path "HKCU:\Control Panel\Desktop\WindowMetrics" -Name MinAnimate -Value "0"
        Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name MenuShowDelay -Value "100"

        OK "Transparencia = OFF"
        OK "Animacoes de janela = REDUZIDAS"
        OK "MenuShowDelay = 100 ms"
    } else {
        Info "Configuracoes visuais preservadas."
    }


}

Etapa "Configurando perfil de energia" {
    Info "Plano atual:"
    powercfg.exe /getactivescheme

    switch ($EnergyChoice) {
        "1" { Info "Plano atual mantido." }
        "2" { powercfg.exe /setactive SCHEME_BALANCED }
        "3" {
            powercfg.exe /setactive SCHEME_MIN
            if ($LASTEXITCODE -ne 0) { Warn "Alto Desempenho nao esta disponivel neste computador." }
        }
    }

    Info "Plano final:"
    powercfg.exe /getactivescheme
}

Separator
Write-Host " EXTRA | LIXEIRA" -ForegroundColor Cyan
if ($LimparLixeira -and (Confirmar "Confirma apagar permanentemente os arquivos da Lixeira agora?")) {
    try { Clear-RecycleBin -Force -ErrorAction Stop; OK "Lixeira limpa." }
    catch { Warn "Lixeira vazia ou nao pode ser limpa." }
} else {
    Info "Lixeira preservada."
}

Separator
Write-Host " EXTRA | ATUALIZACAO DE APLICATIVOS" -ForegroundColor Cyan
if ($AtualizarApps) {
    if (Get-Command winget.exe -ErrorAction SilentlyContinue) {
        winget.exe upgrade
        Info 'Confira os programas, IDs e versoes acima. Cada atualizacao sera autorizada separadamente.'
        while ($true) {
            $AppId = (Read-Host 'Digite o ID exato de um programa listado (Enter para sair)').Trim()
            if (-not $AppId) { break }
            if ($AppId -notmatch '^[a-zA-Z0-9][a-zA-Z0-9._-]+$') { Warn 'ID invalido; nenhuma alteracao.'; continue }
            Info "Aplicativo selecionado: $AppId"
            Warn 'A atualizacao pode instalar uma nova versao e pode pedir aceite dos termos.'
            if (Confirmar "Autoriza atualizar SOMENTE $AppId?") {
                winget.exe upgrade --id $AppId --exact
                if ($LASTEXITCODE -ne 0) { Warn "Winget retornou $LASTEXITCODE; confira a saida." }
            } else { Info 'Atualizacao cancelada.' }
        }
    } else {
        Warn "Winget nao esta instalado neste computador."
    }
} else {
    Info "Atualizacao de aplicativos ignorada."
}

try {
    $FreeAfter = (Get-PSDrive -Name $SystemDriveName).Free
    $LiberadoGB = [math]::Round(($FreeAfter - $FreeBefore) / 1GB, 2)
} catch { $LiberadoGB = 0 }

Write-Progress -Activity "ScxttZarek Optimization | Windows 10" -Completed

Clear-Host
Banner
Write-Host "                         FINALIZADO" -ForegroundColor Green
Write-Host ""

Write-Host " RESUMO DAS ETAPAS DE MANUTENCAO" -ForegroundColor Cyan
$Resultados | Format-Table -AutoSize
Write-Host " RESUMO DE APLICATIVOS" -ForegroundColor Cyan
if ($ResultadosApps.Count -gt 0) { $ResultadosApps | Format-Table -AutoSize -Wrap }
else { Info 'Nenhuma alteracao de aplicativo confirmada/executada.' }

if ($LiberadoGB -gt 0) {
    Write-Host ""
    Write-Host " Espaco recuperado aproximadamente: " -NoNewline
    Write-Host "$LiberadoGB GB" -ForegroundColor Green
}

Write-Host ""
if ($LogAtivo) {
    Write-Host " Log completo:" -ForegroundColor Gray
    Write-Host " $Log" -ForegroundColor Cyan
    try { Stop-Transcript | Out-Null } catch {}
} else { Info "Log local nao autorizado ou indisponivel." }

Warn "Reiniciar encerra aplicativos abertos. Salve seu trabalho antes."
if (Confirmar "Reiniciar o computador agora?") {
    shutdown.exe /r /t 5
} else {
    OK "Finalizado. Reinicie manualmente quando puder."
}

Read-Host "Pressione ENTER para fechar"

}