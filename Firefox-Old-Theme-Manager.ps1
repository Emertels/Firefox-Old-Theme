#Requires -Version 5.1
<#
.SYNOPSIS
    Instala, atualiza ou remove o tema firefox-proton-anti-nova-theme (JibsouX) no Firefox (Windows).
    Installs, updates, or removes the firefox-proton-anti-nova-theme (JibsouX) theme on Firefox (Windows).

.DESCRIPTION
    - Detecta automaticamente o idioma do Windows: Portugues (pt*) ou Ingles (demais idiomas).
    - Automatically detects Windows UI language: Portuguese (pt*) or English (all other languages).
    - Detecta perfis do Firefox tradicional e da Microsoft Store (MSIX).
    - Exibe o status atual (Instalado / Padrao) de cada perfil no menu.
    - Encerra o Firefox com seguranca, aguarda liberacao dos arquivos e oferece reabrir ao final.
    - Organiza backups em '_proton_theme_backups' e inclui opcao para limpa-los.
    - Limpa o 'startupCache' do Firefox para aplicar ou reverter o visual imediatamente.

.PARAMETER Lang
    Opcional: 'auto' (padrao), 'pt' ou 'en'.
    Optional: 'auto' (default), 'pt', or 'en'.
#>

param(
    [ValidateSet("auto", "pt", "en")]
    [string]$Lang = "auto"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Garante TLS 1.2 sem desativar TLS 1.3 em sistemas mais novos
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

function Resolve-ScriptLanguage {
    param([string]$RequestedLang)

    if ($RequestedLang -in @("pt", "en")) {
        return $RequestedLang
    }

    $EnvLang = $env:FIREFOX_OLD_THEME_LANG
    if (-not [string]::IsNullOrWhiteSpace($EnvLang)) {
        $Normalized = $EnvLang.Trim().ToLowerInvariant()
        if ($Normalized -like "pt*") { return "pt" }
        return "en"
    }

    $UiCulture = [System.Globalization.CultureInfo]::CurrentUICulture.Name
    if ($UiCulture -like "pt*") {
        return "pt"
    }

    return "en"
}

$CurrentLang = Resolve-ScriptLanguage -RequestedLang $Lang

$Strings = @{
    pt = @{
        PressAnyKey         = "Pressione qualquer tecla para fechar esta janela..."
        PressEnter          = "Pressione Enter para fechar"
        SourceStandard      = "Padrao"
        SourceStore         = "Microsoft Store"
        ClosingFirefox      = "Fechando o Firefox com seguranca..."
        FirefoxClosed       = "Firefox encerrado."
        ForceClosing        = "Encerrando processos restantes em segundo plano..."
        ForceCloseError     = "Nao foi possivel encerrar o Firefox completamente. Feche-o manualmente e tente novamente."
        CacheCleared        = "Cache de inicializacao (startupCache) limpo."
        ReopenPrompt        = "Deseja reabrir o Firefox agora? (S/n)"
        CheckingGitHub      = "Consultando a versao mais recente no GitHub..."
        UsingDefaultBranch  = "Aviso: Usando branch padrao '{0}'."
        DownloadingPackage  = "Baixando pacote ({0})..."
        ExtractingTheme     = "Extraindo arquivos do tema..."
        ChromeNotFound      = "A pasta 'chrome' (ou 'userChrome.css') nao foi encontrada no pacote baixado."
        ApplyingTheme       = "Aplicando tema no perfil: {0} ({1})"
        BackupChromeSaved   = "Backup da pasta 'chrome' anterior salvo em '{0}'."
        ChromeApplied       = "Pasta 'chrome' aplicada com sucesso."
        PrefsEnabled        = "Preferencias CSS e SVG ativadas no 'user.js'."
        InstallDone         = "  Tema Proton instalado/atualizado com sucesso!"
        RestoringProfile    = "Restaurando padrao original no perfil: {0} ({1})"
        ChromeRemoved       = "Pasta 'chrome' removida (backup salvo em '{0}')."
        NoChromeFound       = "Nenhuma pasta 'chrome' ativa encontrada."
        UserJsCleaned       = "Chaves do tema removidas do 'user.js' (outras configs mantidas)."
        UserJsRemoved       = "Arquivo 'user.js' removido completamente."
        PrefsReset          = "Chaves redefinidas para o padrao no 'prefs.js'."
        RestoreDone         = "  Restauracao concluida! O Firefox voltara ao visual padrao."
        BackupDirRemoved    = "Removido '{0}' de {1}."
        LegacyBackupRemoved = "Removido backup antigo '{0}' de {1}."
        NoOldBackups        = "Nenhum backup antigo encontrado para remover."
        BackupsCleaned      = "Limpeza de backups concluida."
        BannerTitle         = "  Gerenciador de Tema do Firefox v{0} ({1}/{2})"
        NoProfileFound      = "Nenhum perfil do Firefox foi encontrado. Abra o Firefox ao menos uma vez antes de rodar este script."
        DetectedProfiles    = "Perfis detectados:"
        StatusInstalled     = "[Tema Instalado]"
        StatusDefault       = "[Padrao]"
        MenuInstall         = "  [1] Instalar ou atualizar o tema classico (Proton Anti-Nova)"
        MenuRestore         = "  [2] Restaurar totalmente o visual padrao original do Firefox"
        MenuCleanBackups    = "  [3] Limpar backups antigos criados pelo script"
        MenuExit            = "  [0] Sair"
        ChooseOption        = "Escolha uma opcao (1, 2, 3 ou 0)"
        OperationCancelled  = "Operacao cancelada."
        InvalidOption       = "Opcao invalida. Execute novamente e digite 1, 2, 3 ou 0."
        ErrorPrefix         = "[ERRO]"
    }
    en = @{
        PressAnyKey         = "Press any key to close this window..."
        PressEnter          = "Press Enter to close"
        SourceStandard      = "Standard"
        SourceStore         = "Microsoft Store"
        ClosingFirefox      = "Safely closing Firefox..."
        FirefoxClosed       = "Firefox closed."
        ForceClosing        = "Terminating remaining background processes..."
        ForceCloseError     = "Could not close Firefox completely. Please close it manually and try again."
        CacheCleared        = "Startup cache (startupCache) cleared."
        ReopenPrompt        = "Do you want to reopen Firefox now? (Y/n)"
        CheckingGitHub      = "Checking latest version on GitHub..."
        UsingDefaultBranch  = "Warning: Using default branch '{0}'."
        DownloadingPackage  = "Downloading package ({0})..."
        ExtractingTheme     = "Extracting theme files..."
        ChromeNotFound      = "The 'chrome' folder (or 'userChrome.css') was not found in the downloaded package."
        ApplyingTheme       = "Applying theme to profile: {0} ({1})"
        BackupChromeSaved   = "Backup of previous 'chrome' folder saved in '{0}'."
        ChromeApplied       = "'chrome' folder applied successfully."
        PrefsEnabled        = "CSS and SVG preferences enabled in 'user.js'."
        InstallDone         = "  Proton theme installed/updated successfully!"
        RestoringProfile    = "Restoring original default on profile: {0} ({1})"
        ChromeRemoved       = "'chrome' folder removed (backup saved in '{0}')."
        NoChromeFound       = "No active 'chrome' folder found."
        UserJsCleaned       = "Theme keys removed from 'user.js' (other settings kept)."
        UserJsRemoved       = "'user.js' file completely removed."
        PrefsReset          = "Keys reset to default in 'prefs.js'."
        RestoreDone         = "  Restore complete! Firefox will return to its default look."
        BackupDirRemoved    = "Removed '{0}' from {1}."
        LegacyBackupRemoved = "Removed legacy backup '{0}' from {1}."
        NoOldBackups        = "No old backups found to remove."
        BackupsCleaned      = "Backup cleanup complete."
        BannerTitle         = "  Firefox Theme Manager v{0} ({1}/{2})"
        NoProfileFound      = "No Firefox profile was found. Open Firefox at least once before running this script."
        DetectedProfiles    = "Detected profiles:"
        StatusInstalled     = "[Theme Installed]"
        StatusDefault       = "[Default]"
        MenuInstall         = "  [1] Install or update the classic theme (Proton Anti-Nova)"
        MenuRestore         = "  [2] Fully restore Firefox's original default look"
        MenuCleanBackups    = "  [3] Clean up old backups created by this script"
        MenuExit            = "  [0] Exit"
        ChooseOption        = "Choose an option (1, 2, 3, or 0)"
        OperationCancelled  = "Operation cancelled."
        InvalidOption       = "Invalid option. Run again and enter 1, 2, 3, or 0."
        ErrorPrefix         = "[ERROR]"
    }
}

function Get-Text {
    param(
        [string]$Key,
        [object[]]$ArgsList = @()
    )

    $Template = $Strings[$CurrentLang][$Key]
    if ($ArgsList.Count -gt 0) {
        return ($Template -f $ArgsList)
    }
    return $Template
}

$AppVersion    = "1.0.0"
$RepoOwner     = "JibsouX"
$RepoName      = "firefox-proton-anti-nova-theme"
$ApiUrl        = "https://api.github.com/repos/$RepoOwner/$RepoName"
$Timestamp     = Get-Date -Format "yyyyMMdd_HHmmss"
$TempRoot      = Join-Path $env:TEMP "FirefoxProtonAntiNova_$Timestamp"
$ZipPath       = Join-Path $TempRoot "theme.zip"
$ExtractDir    = Join-Path $TempRoot "extracted"
$BackupDirName = "_proton_theme_backups"
$Utf8NoBom     = New-Object System.Text.UTF8Encoding($false)

$ManagedPrefs = @(
    'toolkit.legacyUserProfileCustomizations.stylesheets',
    'svg.context-properties.content.enabled'
)

function Write-Step {
    param([string]$Message, [ConsoleColor]$Color = [ConsoleColor]::Cyan)
    Write-Host "`n[*] $Message" -ForegroundColor $Color
}

function Write-Detail {
    param([string]$Message, [ConsoleColor]$Color = [ConsoleColor]::Gray)
    Write-Host "    $Message" -ForegroundColor $Color
}

function Wait-ForExitKey {
    Write-Host ""
    try {
        if ($Host.Name -eq "ConsoleHost") {
            Write-Host (Get-Text "PressAnyKey") -ForegroundColor DarkGray
            $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
            return
        }
    }
    catch {
        # Fallback para terminais sem RawUI (ex: ISE / VS Code)
    }
    $null = Read-Host (Get-Text "PressEnter")
}

function Get-FirefoxBaseLocations {
    $Locations = [System.Collections.Generic.List[PSCustomObject]]::new()

    # 1. Instalacao padrao (EXE / MSI)
    $StdRoaming = Join-Path $env:APPDATA "Mozilla\Firefox"
    $StdLocal   = Join-Path $env:LOCALAPPDATA "Mozilla\Firefox"
    if (Test-Path -LiteralPath $StdRoaming) {
        $Locations.Add([PSCustomObject]@{
            Source      = (Get-Text "SourceStandard")
            RoamingBase = $StdRoaming
            LocalBase   = $StdLocal
        })
    }

    # 2. Instalacao Microsoft Store (MSIX)
    $PackagesRoot = Join-Path $env:LOCALAPPDATA "Packages"
    if (Test-Path -LiteralPath $PackagesRoot) {
        $StorePkgs = @(Get-ChildItem -LiteralPath $PackagesRoot -Directory -Filter "Mozilla.Firefox*" -ErrorAction SilentlyContinue)
        foreach ($Pkg in $StorePkgs) {
            $StoreRoaming = Join-Path $Pkg.FullName "LocalCache\Roaming\Mozilla\Firefox"
            $StoreLocal   = Join-Path $Pkg.FullName "LocalCache\Local\Mozilla\Firefox"
            if (Test-Path -LiteralPath $StoreRoaming) {
                $Locations.Add([PSCustomObject]@{
                    Source      = (Get-Text "SourceStore")
                    RoamingBase = $StoreRoaming
                    LocalBase   = $StoreLocal
                })
            }
        }
    }

    return @($Locations)
}

function Get-FirefoxProfiles {
    $BaseLocations = @(Get-FirefoxBaseLocations)
    $SeenPaths = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    $AllProfiles = [System.Collections.Generic.List[PSCustomObject]]::new()

    foreach ($Loc in $BaseLocations) {
        $CandidateDirs = [System.Collections.Generic.List[string]]::new()

        # Leitura via profiles.ini (suporta perfis em caminhos customizados)
        $ProfilesIni = Join-Path $Loc.RoamingBase "profiles.ini"
        if (Test-Path -LiteralPath $ProfilesIni) {
            $Lines = Get-Content -LiteralPath $ProfilesIni -Encoding UTF8
            $IsRelative = $true
            $CurrentPath = $null

            foreach ($Line in $Lines) {
                $Trimmed = $Line.Trim()
                if ($Trimmed -match '^\[Profile\d+\]') {
                    if ($CurrentPath) {
                        $Resolved = if ($IsRelative) { Join-Path $Loc.RoamingBase ($CurrentPath -replace '/', '\') } else { $CurrentPath }
                        if (Test-Path -LiteralPath $Resolved) { $CandidateDirs.Add((Resolve-Path -LiteralPath $Resolved).Path) }
                    }
                    $IsRelative = $true
                    $CurrentPath = $null
                }
                elseif ($Trimmed -match '^IsRelative=(.+)$') {
                    $IsRelative = ($Matches[1].Trim() -eq "1")
                }
                elseif ($Trimmed -match '^Path=(.+)$') {
                    $CurrentPath = $Matches[1].Trim()
                }
            }

            if ($CurrentPath) {
                $Resolved = if ($IsRelative) { Join-Path $Loc.RoamingBase ($CurrentPath -replace '/', '\') } else { $CurrentPath }
                if (Test-Path -LiteralPath $Resolved) { $CandidateDirs.Add((Resolve-Path -LiteralPath $Resolved).Path) }
            }
        }

        # Varredura complementar na pasta Profiles
        $DefaultProfilesDir = Join-Path $Loc.RoamingBase "Profiles"
        if (Test-Path -LiteralPath $DefaultProfilesDir) {
            foreach ($Dir in @(Get-ChildItem -LiteralPath $DefaultProfilesDir -Directory -ErrorAction SilentlyContinue)) {
                $CandidateDirs.Add($Dir.FullName)
            }
        }

        foreach ($DirPath in $CandidateDirs) {
            if ($SeenPaths.Add($DirPath)) {
                $LeafName = Split-Path -Path $DirPath -Leaf
                $LocalProfilePath = Join-Path $Loc.LocalBase "Profiles\$LeafName"
                $HasPrefs = Test-Path -LiteralPath (Join-Path $DirPath "prefs.js")
                $HasTheme = Test-Path -LiteralPath (Join-Path $DirPath "chrome\userChrome.css")

                $AllProfiles.Add([PSCustomObject]@{
                    Name        = $LeafName
                    Source      = $Loc.Source
                    RoamingPath = $DirPath
                    LocalPath   = $LocalProfilePath
                    HasPrefs    = $HasPrefs
                    HasTheme    = $HasTheme
                })
            }
        }
    }

    # Prioriza perfis que realmente foram usados pelo Firefox (possuem prefs.js)
    $ActiveProfiles = @($AllProfiles | Where-Object { $_.HasPrefs })
    if ($ActiveProfiles.Count -gt 0) {
        return $ActiveProfiles
    }

    return @($AllProfiles)
}

function Stop-FirefoxSafely {
    $FirefoxProcs = @(Get-Process -Name "firefox" -ErrorAction SilentlyContinue)
    $State = [PSCustomObject]@{
        WasRunning = ($FirefoxProcs.Count -gt 0)
        ExePath    = $null
    }

    if (-not $State.WasRunning) {
        return $State
    }

    foreach ($Proc in $FirefoxProcs) {
        try {
            if ($Proc.Path) {
                $State.ExePath = $Proc.Path
                break
            }
        }
        catch {
            # Ignora caso nao consiga ler o caminho do processo
        }
    }

    Write-Step (Get-Text "ClosingFirefox") ([ConsoleColor]::Yellow)
    foreach ($Proc in $FirefoxProcs) {
        try {
            if ($Proc.MainWindowHandle -ne [IntPtr]::Zero) {
                [void]$Proc.CloseMainWindow()
            }
        }
        catch {}
    }

    # Aguarda encerramento limpo por ate 5 segundos
    $Deadline = (Get-Date).AddSeconds(5)
    while ((Get-Date) -lt $Deadline) {
        if (@(Get-Process -Name "firefox" -ErrorAction SilentlyContinue).Count -eq 0) {
            Write-Detail (Get-Text "FirefoxClosed") ([ConsoleColor]::Green)
            return $State
        }
        Start-Sleep -Milliseconds 300
    }

    # Se ainda houver processos em segundo plano, forca o encerramento e aguarda liberar arquivos
    $Remaining = @(Get-Process -Name "firefox" -ErrorAction SilentlyContinue)
    if ($Remaining.Count -gt 0) {
        Write-Detail (Get-Text "ForceClosing") ([ConsoleColor]::DarkYellow)
        $Remaining | Stop-Process -Force -ErrorAction SilentlyContinue

        $ForceDeadline = (Get-Date).AddSeconds(5)
        while ((Get-Date) -lt $ForceDeadline) {
            if (@(Get-Process -Name "firefox" -ErrorAction SilentlyContinue).Count -eq 0) {
                break
            }
            Start-Sleep -Milliseconds 300
        }
    }

    if (@(Get-Process -Name "firefox" -ErrorAction SilentlyContinue).Count -gt 0) {
        throw (Get-Text "ForceCloseError")
    }

    Write-Detail (Get-Text "FirefoxClosed") ([ConsoleColor]::Green)
    return $State
}

function Clear-StartupCache {
    param([PSCustomObject]$Profile)

    if (-not [string]::IsNullOrWhiteSpace($Profile.LocalPath)) {
        $CachePath = Join-Path $Profile.LocalPath "startupCache"
        if (Test-Path -LiteralPath $CachePath) {
            Remove-Item -LiteralPath $CachePath -Recurse -Force -ErrorAction SilentlyContinue
            Write-Detail (Get-Text "CacheCleared") ([ConsoleColor]::DarkGray)
        }
    }
}

function Remove-ManagedPrefLines {
    param([string[]]$Lines)

    $Result = [System.Collections.Generic.List[string]]::new()
    foreach ($Line in $Lines) {
        $IsManaged = $false
        foreach ($PrefName in $ManagedPrefs) {
            $Escaped = [regex]::Escape($PrefName)
            if ($Line -match "^\s*user_pref\(\s*`"$Escaped`"") {
                $IsManaged = $true
                break
            }
        }
        if (-not $IsManaged) {
            $Result.Add($Line)
        }
    }
    return $Result
}

function New-ProfileBackupFolder {
    param([string]$ProfilePath, [string]$Tag)

    $Folder = Join-Path $ProfilePath "$BackupDirName\${Timestamp}_$Tag"
    New-Item -ItemType Directory -Path $Folder -Force | Out-Null
    return $Folder
}

function Start-FirefoxIfRequested {
    param([PSCustomObject]$FirefoxState)

    if (-not $FirefoxState.WasRunning) {
        return
    }

    Write-Host ""
    $Reopen = Read-Host (Get-Text "ReopenPrompt")
    if ([string]::IsNullOrWhiteSpace($Reopen) -or $Reopen.Trim().ToLowerInvariant() -in @("s", "sim", "y", "yes")) {
        if ($FirefoxState.ExePath -and (Test-Path -LiteralPath $FirefoxState.ExePath)) {
            Start-Process -FilePath $FirefoxState.ExePath
        }
        else {
            Start-Process -FilePath "firefox.exe" -ErrorAction SilentlyContinue
        }
    }
}

function Install-ProtonTheme {
    param([PSCustomObject[]]$Profiles)

    $FirefoxState = Stop-FirefoxSafely

    Write-Step (Get-Text "CheckingGitHub")
    $DefaultBranch = "main"
    try {
        $RepoInfo = Invoke-RestMethod -Uri $ApiUrl -Headers @{ "User-Agent" = "PowerShell-Firefox-Theme-Installer" } -TimeoutSec 15
        if ($RepoInfo -and $RepoInfo.default_branch) {
            $DefaultBranch = $RepoInfo.default_branch
        }
    }
    catch {
        Write-Detail (Get-Text "UsingDefaultBranch" @($DefaultBranch)) ([ConsoleColor]::DarkYellow)
    }

    $ZipUrl = "https://github.com/$RepoOwner/$RepoName/archive/refs/heads/$DefaultBranch.zip"
    New-Item -ItemType Directory -Path $TempRoot -Force | Out-Null
    New-Item -ItemType Directory -Path $ExtractDir -Force | Out-Null

    Write-Detail (Get-Text "DownloadingPackage" @($DefaultBranch))
    $OldProgress = $ProgressPreference
    try {
        $ProgressPreference = "SilentlyContinue"
        Invoke-WebRequest -Uri $ZipUrl -OutFile $ZipPath -UseBasicParsing -TimeoutSec 60
    }
    finally {
        $ProgressPreference = $OldProgress
    }

    Write-Step (Get-Text "ExtractingTheme")
    Expand-Archive -LiteralPath $ZipPath -DestinationPath $ExtractDir -Force

    $ChromeSource = Get-ChildItem -LiteralPath $ExtractDir -Directory -Filter "chrome" -Recurse | Select-Object -First 1
    if (-not $ChromeSource) {
        $CssFallback = Get-ChildItem -LiteralPath $ExtractDir -File -Filter "userChrome.css" -Recurse | Select-Object -First 1
        if ($CssFallback) {
            $ChromeSource = $CssFallback.Directory
        }
        else {
            throw (Get-Text "ChromeNotFound")
        }
    }

    $RequiredPrefLines = @(
        'user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);',
        'user_pref("svg.context-properties.content.enabled", true);'
    )

    foreach ($Profile in $Profiles) {
        Write-Step (Get-Text "ApplyingTheme" @($Profile.Name, $Profile.Source)) ([ConsoleColor]::Green)

        $TargetChrome = Join-Path $Profile.RoamingPath "chrome"
        $UserJsPath   = Join-Path $Profile.RoamingPath "user.js"
        $BackupFolder = $null

        if (Test-Path -LiteralPath $TargetChrome) {
            $BackupFolder = New-ProfileBackupFolder -ProfilePath $Profile.RoamingPath -Tag "install"
            Move-Item -LiteralPath $TargetChrome -Destination (Join-Path $BackupFolder "chrome")
            Write-Detail (Get-Text "BackupChromeSaved" @($BackupDirName)) ([ConsoleColor]::DarkGray)
        }

        Copy-Item -LiteralPath $ChromeSource.FullName -Destination $TargetChrome -Recurse -Force
        Write-Detail (Get-Text "ChromeApplied") ([ConsoleColor]::Green)

        $FilteredLines = [System.Collections.Generic.List[string]]::new()
        if (Test-Path -LiteralPath $UserJsPath) {
            if (-not $BackupFolder) {
                $BackupFolder = New-ProfileBackupFolder -ProfilePath $Profile.RoamingPath -Tag "install"
            }
            Copy-Item -LiteralPath $UserJsPath -Destination (Join-Path $BackupFolder "user.js") -Force

            $ExistingLines = [System.IO.File]::ReadAllLines($UserJsPath, $Utf8NoBom)
            $FilteredLines = Remove-ManagedPrefLines -Lines $ExistingLines
        }

        foreach ($PrefLine in $RequiredPrefLines) {
            $FilteredLines.Add($PrefLine)
        }

        [System.IO.File]::WriteAllLines($UserJsPath, $FilteredLines, $Utf8NoBom)
        Write-Detail (Get-Text "PrefsEnabled") ([ConsoleColor]::Green)

        Clear-StartupCache -Profile $Profile
    }

    Write-Host "`n============================================================" -ForegroundColor DarkGreen
    Write-Host (Get-Text "InstallDone") -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor DarkGreen

    Start-FirefoxIfRequested -FirefoxState $FirefoxState
}

function Restore-OriginalFirefox {
    param([PSCustomObject[]]$Profiles)

    $FirefoxState = Stop-FirefoxSafely

    foreach ($Profile in $Profiles) {
        Write-Step (Get-Text "RestoringProfile" @($Profile.Name, $Profile.Source)) ([ConsoleColor]::Yellow)

        $BackupFolder = $null
        $TargetChrome = Join-Path $Profile.RoamingPath "chrome"
        $UserJsPath   = Join-Path $Profile.RoamingPath "user.js"
        $PrefsJsPath  = Join-Path $Profile.RoamingPath "prefs.js"

        # 1. Remove a pasta 'chrome' (salvando backup organizado)
        if (Test-Path -LiteralPath $TargetChrome) {
            $BackupFolder = New-ProfileBackupFolder -ProfilePath $Profile.RoamingPath -Tag "restore"
            Move-Item -LiteralPath $TargetChrome -Destination (Join-Path $BackupFolder "chrome")
            Write-Detail (Get-Text "ChromeRemoved" @($BackupDirName)) ([ConsoleColor]::Green)
        }
        else {
            Write-Detail (Get-Text "NoChromeFound") ([ConsoleColor]::DarkGray)
        }

        # 2. Limpa o user.js (e apaga o arquivo se nao sobrar nenhuma configuracao)
        if (Test-Path -LiteralPath $UserJsPath) {
            if (-not $BackupFolder) {
                $BackupFolder = New-ProfileBackupFolder -ProfilePath $Profile.RoamingPath -Tag "restore"
            }
            Copy-Item -LiteralPath $UserJsPath -Destination (Join-Path $BackupFolder "user.js") -Force

            $ExistingLines  = [System.IO.File]::ReadAllLines($UserJsPath, $Utf8NoBom)
            $RemainingLines = Remove-ManagedPrefLines -Lines $ExistingLines
            $NonEmptyLines  = @($RemainingLines | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })

            if ($NonEmptyLines.Count -gt 0) {
                [System.IO.File]::WriteAllLines($UserJsPath, $RemainingLines, $Utf8NoBom)
                Write-Detail (Get-Text "UserJsCleaned") ([ConsoleColor]::Green)
            }
            else {
                Remove-Item -LiteralPath $UserJsPath -Force
                Write-Detail (Get-Text "UserJsRemoved") ([ConsoleColor]::Green)
            }
        }

        # 3. Redefine as chaves em cache no prefs.js para o padrao de fabrica
        if (Test-Path -LiteralPath $PrefsJsPath) {
            if (-not $BackupFolder) {
                $BackupFolder = New-ProfileBackupFolder -ProfilePath $Profile.RoamingPath -Tag "restore"
            }
            Copy-Item -LiteralPath $PrefsJsPath -Destination (Join-Path $BackupFolder "prefs.js") -Force

            $PrefsLines   = [System.IO.File]::ReadAllLines($PrefsJsPath, $Utf8NoBom)
            $CleanedPrefs = Remove-ManagedPrefLines -Lines $PrefsLines

            [System.IO.File]::WriteAllLines($PrefsJsPath, $CleanedPrefs, $Utf8NoBom)
            Write-Detail (Get-Text "PrefsReset") ([ConsoleColor]::Green)
        }

        Clear-StartupCache -Profile $Profile
    }

    Write-Host "`n============================================================" -ForegroundColor DarkGreen
    Write-Host (Get-Text "RestoreDone") -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor DarkGreen

    Start-FirefoxIfRequested -FirefoxState $FirefoxState
}

function Clear-OldBackups {
    param([PSCustomObject[]]$Profiles)

    $RemovedAny = $false
    foreach ($Profile in $Profiles) {
        # Remove pasta organizada nova e backups soltos da versao anterior do script
        $OrganizedBackup = Join-Path $Profile.RoamingPath $BackupDirName
        if (Test-Path -LiteralPath $OrganizedBackup) {
            Remove-Item -LiteralPath $OrganizedBackup -Recurse -Force
            Write-Detail (Get-Text "BackupDirRemoved" @($BackupDirName, $Profile.Name)) ([ConsoleColor]::Green)
            $RemovedAny = $true
        }

        $LegacyItems = @(Get-ChildItem -LiteralPath $Profile.RoamingPath -ErrorAction SilentlyContinue | Where-Object {
            $_.Name -match '^(chrome_backup_|chrome_removido_|user\.js\.backup_|user\.js\.removido_|prefs\.js\.backup_)'
        })

        foreach ($Item in $LegacyItems) {
            Remove-Item -LiteralPath $Item.FullName -Recurse -Force
            Write-Detail (Get-Text "LegacyBackupRemoved" @($Item.Name, $Profile.Name)) ([ConsoleColor]::Green)
            $RemovedAny = $true
        }
    }

    if (-not $RemovedAny) {
        Write-Step (Get-Text "NoOldBackups") ([ConsoleColor]::DarkGray)
    }
    else {
        Write-Step (Get-Text "BackupsCleaned") ([ConsoleColor]::Green)
    }
}

try {
    Clear-Host
    Write-Host "============================================================" -ForegroundColor DarkCyan
    Write-Host (Get-Text "BannerTitle" @($AppVersion, $RepoOwner, $RepoName)) -ForegroundColor Cyan
    Write-Host "============================================================" -ForegroundColor DarkCyan

    $Profiles = @(Get-FirefoxProfiles)
    if ($Profiles.Count -eq 0) {
        throw (Get-Text "NoProfileFound")
    }

    Write-Host "`n$(Get-Text 'DetectedProfiles')" -ForegroundColor Cyan
    foreach ($P in $Profiles) {
        $StatusLabel = if ($P.HasTheme) { Get-Text "StatusInstalled" } else { Get-Text "StatusDefault" }
        $StatusColor = if ($P.HasTheme) { [ConsoleColor]::Green } else { [ConsoleColor]::DarkGray }
        Write-Host "  - $($P.Name) ($($P.Source)) " -NoNewline
        Write-Host $StatusLabel -ForegroundColor $StatusColor
    }

    Write-Host ""
    Write-Host (Get-Text "MenuInstall") -ForegroundColor White
    Write-Host (Get-Text "MenuRestore") -ForegroundColor Yellow
    Write-Host (Get-Text "MenuCleanBackups") -ForegroundColor DarkCyan
    Write-Host (Get-Text "MenuExit") -ForegroundColor DarkGray
    Write-Host ""

    $Choice = Read-Host (Get-Text "ChooseOption")

    switch ($Choice.Trim()) {
        "1" { Install-ProtonTheme -Profiles $Profiles }
        "2" { Restore-OriginalFirefox -Profiles $Profiles }
        "3" { Clear-OldBackups -Profiles $Profiles }
        "0" { Write-Host "`n$(Get-Text 'OperationCancelled')" -ForegroundColor DarkGray }
        ""  { Write-Host "`n$(Get-Text 'OperationCancelled')" -ForegroundColor DarkGray }
        default { Write-Host "`n$(Get-Text 'InvalidOption')" -ForegroundColor Red }
    }
}
catch {
    Write-Host "`n$(Get-Text 'ErrorPrefix') $($_.Exception.Message)" -ForegroundColor Red
}
finally {
    if (Test-Path -LiteralPath $TempRoot) {
        Remove-Item -LiteralPath $TempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
    Wait-ForExitKey
}
