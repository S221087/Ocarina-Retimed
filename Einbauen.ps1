<#
Ocarina Retimed by S221087 fuer Longshot 4: der Einbau in einem Durchgang.

  powershell -NoProfile -ExecutionPolicy Bypass -File Einbauen.ps1 [-Nup <Datei.nup>] [-Longshot <Longshot.exe>]
                                                                   [-Ziel <Ordner>] [-Sprache <de|en-US|fr|...>] [-Shader] [-OhneFragen]

Was es tut (alles steht auch in "Einbau lesen.md", zum Nachmachen von Hand):
  1. prueft das Paket (jede Datei gegen Paket-SHA256.txt), die NUP und das Longshot-Programm (Version 4.1 oder neuer,
     mit dem Befehl from-source)
  2. erzeugt die Dateien der Mod aus der NUP (Mod\Mod.bbm enthaelt nur die Aenderungen der Mod, keine Spieldateien;
     Mod\ModBauen.cs traegt sie in die Dateien des Spiels ein und prueft jede gegen ihre Pruefsumme)
  3. laesst dieses Longshot aus Quelltext\quelle.tar.gz ein eigenes Longshot bauen (mit den Aenderungen der Mod)
     nach <Ziel>\Longshot.exe
  4. legt <Ziel>\profile an: profile.json und mods\OcarinaRetimed
  5. laesst das neue Longshot das Spiel aus der NUP bauen (<Ziel>\builds\default)
  6. schreibt <Ziel>\Zelda starten.cmd

Die NUP wird nur gelesen. Spielstaende (<Ziel>\profile\saves) und Einstellungen werden nie angefasst.
Ohne -Nup: die einzige *.nup neben oder ueber diesem Ordner, sonst fragt ein Auswahlfenster. Ohne -Longshot: die
neueste installierte Version des Longshot-Launchers, sonst fragt ein Auswahlfenster. Ohne -Ziel: der Ordner "Spiel"
neben dieser Datei; ein Fenster zeigt vor dem Start, was geschieht, und laesst einen anderen Ordner waehlen.
-OhneFragen: kein Fenster (fuer Aufrufe aus einem Skript oder durch eine KI); was fehlt, ist dann ein Fehler.
Der erste Durchgang braucht Internet (Longshot laedt seine Bauwerkzeuge) und je nach PC eine Viertelstunde bis ueber
eine Stunde; ein spaeterer wenige Minuten.
#>
param(
    [string]$Nup,
    [string]$Longshot,
    [string]$Ziel,
    [string]$Sprache = '',
    [switch]$Shader,
    [switch]$OhneFragen
)
$ErrorActionPreference = 'Stop'
$hier = Split-Path -Parent $MyInvocation.MyCommand.Path
$commit = '73526462ec8e38f7a9a5abdb7300331e9cf8d5dc'   # Longshot 4.1.0: der Stand, auf dem der Quelltext der Mod steht
$marke = '[0400486024DEC000][v131072]'                # Spielversion 2.0.0 im Namen der NUP
$name = '4.1.0-bb'
$mindest = [version]'4.1'                             # aelteres Bauprogramm: mit diesem Quelltext nicht erprobt

$titel = 'Ocarina Retimed by S221087'
$fragen = -not $OhneFragen
if ($fragen) {
    try { Add-Type -AssemblyName System.Windows.Forms } catch { $fragen = $false }
}

function Sag([string]$t) { Write-Host $t }
function Halt([string]$t) {
    Write-Host ('FEHLER: ' + $t) -ForegroundColor Red
    if ($fragen) { [void][Windows.Forms.MessageBox]::Show($t, $titel + ': Einbau abgebrochen', 'OK', 'Error') }
    exit 1
}
# Ein Auswahlfenster fuer eine Datei; leer, wenn abgebrochen wurde.
function Waehle-Datei([string]$ueberschrift, [string]$filter) {
    $d = New-Object Windows.Forms.OpenFileDialog
    $d.Title = $ueberschrift; $d.Filter = $filter; $d.CheckFileExists = $true
    if ($d.ShowDialog() -eq 'OK') { return $d.FileName }
    return ''
}
function Lang([string]$p) { if ($p -match '^[A-Za-z]:\\') { return '\\?\' + $p }; return $p }
function Frei-GB([string]$pfad) {
    try { return [math]::Floor((New-Object IO.DriveInfo ([IO.Path]::GetPathRoot($pfad))).AvailableFreeSpace / 1GB) } catch { return -1 }
}

# Startet ein Longshot-Programm, schreibt seine Ausgabe in ein Protokoll und wartet; gibt den Endwert zurueck.
function Longshot-Lauf([string]$exe, [string]$argumente, [string]$protokoll, [string]$was) {
    Sag ('  ' + $was + ' ... (Protokoll: ' + $protokoll + ')')
    $p = Start-Process -FilePath $exe -ArgumentList $argumente -NoNewWindow -PassThru `
        -RedirectStandardOutput $protokoll -RedirectStandardError ($protokoll + '.fehler')
    $griff = $p.Handle   # (sonst kennt PowerShell den Endwert spaeter nicht)
    $start = Get-Date
    $zuletzt = ''
    while (-not $p.HasExited) {
        Start-Sleep -Seconds 20
        $zeile = Get-Content -LiteralPath $protokoll -Tail 1 -ErrorAction SilentlyContinue
        if ($zeile -and $zeile -ne $zuletzt) {
            $zuletzt = $zeile
            $kurz = $zeile.Trim(); if ($kurz.Length -gt 100) { $kurz = $kurz.Substring(0, 100) }
            Sag ('    {0,3} min: {1}' -f [int]((Get-Date) - $start).TotalMinutes, $kurz)
        }
    }
    $p.WaitForExit()
    return $p.ExitCode
}

function Longshot-Version([string]$exe) {
    $aus = Join-Path $env:TEMP ('bb-version-' + $PID + '.txt')
    try {
        $p = Start-Process -FilePath $exe -ArgumentList '--version' -NoNewWindow -Wait -PassThru -RedirectStandardOutput $aus
        return (Get-Content -LiteralPath $aus -TotalCount 1)
    } catch { return '' } finally { Remove-Item -LiteralPath $aus -ErrorAction SilentlyContinue }
}

Sag ($titel + ' fuer Longshot 4: Einbau')
if ([IntPtr]::Size -ne 8) { Halt 'Der Einbau braucht ein 64-Bit-Windows und die 64-Bit-PowerShell.' }

# --- die Sprache des Spiels: -Sprache, sonst die von Windows (die 16 des Spiels; spaeter in Longshots Menue aenderbar)
$sprachen = 'en-US','en-GB','fr','fr-CA','de','it','es','es-419','pt-BR','nl','pl','ru','ja','ko','zh-Hans','zh-Hant'
if (-not $Sprache) {
    $w = (Get-UICulture).Name
    $Sprache = switch -Regex ($w) {
        '^de'                    { 'de'; break }
        '^en-GB'                 { 'en-GB'; break }
        '^fr-CA'                 { 'fr-CA'; break }
        '^fr'                    { 'fr'; break }
        '^it'                    { 'it'; break }
        '^es-ES'                 { 'es'; break }
        '^es'                    { 'es-419'; break }
        '^pt'                    { 'pt-BR'; break }
        '^nl'                    { 'nl'; break }
        '^pl'                    { 'pl'; break }
        '^ru'                    { 'ru'; break }
        '^ja'                    { 'ja'; break }
        '^ko'                    { 'ko'; break }
        '^zh-(TW|HK|MO|Hant)'    { 'zh-Hant'; break }
        '^zh'                    { 'zh-Hans'; break }
        default                  { 'en-US' }
    }
}
$treffer = $sprachen | Where-Object { $_ -ieq $Sprache }
if (-not $treffer) { Halt ('Die Sprache "' + $Sprache + '" hat das Spiel nicht. Moeglich: ' + ($sprachen -join ', ') + '.') }
$Sprache = @($treffer)[0]

# --- 1. das Paket
$archiv = Join-Path $hier 'Quelltext\quelle.tar.gz'
$bbm = Join-Path $hier 'Mod\Mod.bbm'
$modbau = Join-Path $hier 'Mod\ModBauen.cs'
$zstd = Join-Path $hier 'Mod\libzstd.dll'
foreach ($teil in @($archiv, $bbm, $modbau, $zstd)) {
    if (-not (Test-Path -LiteralPath $teil)) { Halt ('Im Paket fehlt: ' + $teil + ' (ganz entpackt? In einen kurzen Pfad entpacken.)') }
}
# Jede Datei der Liste Paket-SHA256.txt muss da sein und stimmen (Windows laesst beim Entpacken Dateien weg, deren
# ganzer Pfad ueber 260 Zeichen kommt).
$liste = Join-Path $hier 'Paket-SHA256.txt'
if (-not (Test-Path -LiteralPath $liste)) { Halt ('Im Paket fehlt: ' + $liste) }
$rechner = [Security.Cryptography.SHA256]::Create()
$fehlt = @(); $falsch = @(); $zahl = 0
foreach ($zeile in [IO.File]::ReadAllLines($liste, [Text.Encoding]::UTF8)) {
    if ($zeile.Length -lt 67) { continue }
    $soll = $zeile.Substring(0, 64)
    $rel = $zeile.Substring(66)
    $pfad = Join-Path $hier $rel.Replace('/', '\')
    if ($pfad.Length -ge 248 -and $pfad -match '^[A-Za-z]:\\') { $pfad = '\\?\' + $pfad }
    if (-not [IO.File]::Exists($pfad)) { $fehlt += $rel; continue }
    $zahl++
    if (-not ($rel.StartsWith('Mod/') -or $rel.StartsWith('Quelltext/'))) { continue }
    $strom = [IO.File]::OpenRead($pfad)
    try { $ist = [BitConverter]::ToString($rechner.ComputeHash($strom)).Replace('-', '').ToLower() } finally { $strom.Dispose() }
    if ($ist -ne $soll) { $falsch += $rel }
}
if ($fehlt.Count -gt 0) {
    Halt ('Im Paket fehlen ' + $fehlt.Count + ' Dateien, die erste: ' + $fehlt[0] + '. Nicht ganz entpackt (Pfad zu lang?): das Paket in einen kurzen Ordner entpacken, zum Beispiel C:\Retimed.')
}
if ($falsch.Count -gt 0) {
    Halt ('Im Paket sind ' + $falsch.Count + ' Dateien beschaedigt, die erste: ' + $falsch[0] + '. Das Paket neu entpacken oder neu holen.')
}
Sag ('  Paket vollstaendig: ' + $zahl + ' Dateien.')

# --- die NUP
if (-not $Nup) {
    $gefunden = @()
    foreach ($ordner in @($hier, (Split-Path -Parent $hier))) {
        if ($ordner) { $gefunden += @(Get-ChildItem -LiteralPath $ordner -Filter '*.nup' -File -ErrorAction SilentlyContinue) }
    }
    if ($gefunden.Count -eq 1) { $Nup = $gefunden[0].FullName }
    elseif ($fragen) {
        $Nup = Waehle-Datei 'Bitte die eigene NUP von Zelda: Ocarina of Time waehlen (Spielversion 2.0.0)' 'NUP des Spiels (*.nup)|*.nup'
        if (-not $Nup) { Sag 'Abgebrochen: keine NUP gewaehlt.'; exit 1 }
    }
    else { Halt ('Bitte die NUP angeben: -Nup <Datei.nup> (gefunden neben dem Paket: ' + $gefunden.Count + ')') }
}
if (-not (Test-Path -LiteralPath $Nup -PathType Leaf)) { Halt ('Die NUP gibt es nicht: ' + $Nup) }
$Nup = (Get-Item -LiteralPath $Nup).FullName
if (-not (Split-Path -Leaf $Nup).Contains($marke)) {
    Sag ('  Achtung: im Namen der NUP steht nicht ' + $marke + '. Die Mod ist fuer Spielversion 2.0.0 gemacht;')
    Sag  '  mit einer anderen Spielversion passen ihre Dateien nicht. Es geht trotzdem weiter.'
}

# --- das Longshot-Programm, das baut
if (-not $Longshot) {
    $kandidaten = @()
    $versionen = Join-Path $env:LOCALAPPDATA 'Longshot\data\versions'
    if (Test-Path -LiteralPath $versionen) {
        foreach ($v in Get-ChildItem -LiteralPath $versionen -Directory) {
            $exe = Join-Path $v.FullName 'Longshot.exe'
            if (Test-Path -LiteralPath $exe) { $kandidaten += Get-Item -LiteralPath $exe }
        }
    }
    $kandidaten = @($kandidaten | Sort-Object LastWriteTime -Descending)
    if ($kandidaten.Count -gt 0) { $Longshot = $kandidaten[0].FullName }
    elseif ($fragen) {
        [void][Windows.Forms.MessageBox]::Show("Auf diesem PC wurde kein installiertes Longshot gefunden.`n`nDie Mod braucht Longshot 4.1 oder neuer (https://git.magicbean.dev/MagicBeanDev/Longshot/releases). Ist es schon da, im naechsten Fenster seine Longshot.exe waehlen.", $titel, 'OK', 'Information')
        $Longshot = Waehle-Datei 'Bitte die Longshot.exe von Longshot 4.1 oder neuer waehlen' 'Longshot.exe|Longshot.exe'
        if (-not $Longshot) { Sag 'Abgebrochen: kein Longshot gewaehlt.'; exit 1 }
    }
    else { Halt 'Kein installiertes Longshot gefunden. Bitte angeben: -Longshot <Pfad zur Longshot.exe einer Version 4>' }
}
if (-not (Test-Path -LiteralPath $Longshot -PathType Leaf)) { Halt ('Das Longshot-Programm gibt es nicht: ' + $Longshot) }
$Longshot = (Get-Item -LiteralPath $Longshot).FullName
$version = Longshot-Version $Longshot
if ($version -notmatch 'longshot-builder\s+v?(\d+)\.(\d+)') { Halt ('Das ist kein Longshot-Bauprogramm (Antwort auf --version: "' + $version + '"): ' + $Longshot) }
if ([version]($Matches[1] + '.' + $Matches[2]) -lt $mindest) {
    Halt ('Longshot ' + $mindest + ' oder neuer wird als Bauprogramm gebraucht, gefunden: ' + $version + '. Im Longshot-Launcher aktualisieren oder -Longshot <Longshot.exe einer neueren Version> angeben.')
}

# --- das Ziel
$zielGenannt = [bool]$Ziel
if (-not $Ziel) { $Ziel = Join-Path $hier 'Spiel' }
$Ziel = $Ziel.TrimEnd('\')
# Ohne -Ziel zeigt ein Fenster, was geschieht, und laesst einen anderen Ordner waehlen.
while ($fragen -and -not $zielGenannt) {
    $knapp = ''
    $frei = Frei-GB $Ziel
    if ($frei -ge 0 -and $frei -lt 5) { $knapp += "`n`nAchtung: auf dem Laufwerk des Zielordners sind nur $frei GB frei; gebraucht werden etwa 4 GB." }
    $frei = Frei-GB $env:LOCALAPPDATA
    if ($frei -ge 0 -and $frei -lt 22) { $knapp += "`n`nAchtung: auf dem Windows-Laufwerk sind nur $frei GB frei; Longshot braucht dort beim Bauen etwa 20 GB fuer seine Zwischendateien." }
    $text = "Das Spiel mit der Mod wird jetzt eingerichtet.`n`n" +
            "Deine NUP (wird nur gelesen, nie veraendert):`n   $Nup`n`n" +
            "Longshot, das baut (bleibt unveraendert):`n   $version`n`n" +
            "Zielordner:`n   $Ziel`n`n" +
            "Sprache des Spiels: $Sprache (wie Windows; spaeter in Longshots Menue aenderbar)`n`n" +
            "Beim ersten Mal dauert das je nach PC und Internet eine Viertelstunde bis ueber eine Stunde. Das Fenster mit dem Fortschritt einfach offen lassen." +
            $knapp + "`n`n" +
            "Ja = jetzt einbauen`nNein = anderen Zielordner waehlen`nAbbrechen = nichts tun`n`n" +
            "(English: Yes = install now, No = choose another folder, Cancel = do nothing. Game language: $Sprache.)"
    $antwort = [Windows.Forms.MessageBox]::Show($text, $titel + ': Einbau', 'YesNoCancel', 'Question')
    if ($antwort -eq 'Yes') { break }
    if ($antwort -ne 'No') { Sag 'Abgebrochen: nichts wurde veraendert.'; exit 1 }
    $d = New-Object Windows.Forms.FolderBrowserDialog
    $d.Description = 'Ordner fuer das Spiel mit der Mod (ein kurzer Pfad ist am besten, zum Beispiel C:\Retimed)'
    $d.ShowNewFolderButton = $true
    if ($d.ShowDialog() -eq 'OK') {
        $wahl = $d.SelectedPath.TrimEnd('\')
        # ein leerer Ordner oder ein frueherer Einbau wird selbst das Ziel, sonst ein Unterordner darin
        $leer = -not (Get-ChildItem -LiteralPath $wahl -Force -ErrorAction SilentlyContinue | Select-Object -First 1)
        if ($leer -or (Test-Path -LiteralPath (Join-Path $wahl 'profile'))) { $Ziel = $wahl } else { $Ziel = Join-Path $wahl 'OcarinaRetimed' }
    }
}
if (-not (Test-Path -LiteralPath $Ziel)) { New-Item -ItemType Directory -Path $Ziel | Out-Null }
$Ziel = (Get-Item -LiteralPath $Ziel).FullName.TrimEnd('\')
$protokolle = Join-Path $Ziel 'Einbau-Protokolle'
if (-not (Test-Path -LiteralPath $protokolle)) { New-Item -ItemType Directory -Path $protokolle | Out-Null }

if (Get-Process -Name 'longshot-game' -ErrorAction SilentlyContinue) { Halt 'Das Spiel laeuft gerade. Erst schliessen, dann einbauen.' }

Sag ('  NUP:      ' + $Nup)
Sag ('  Longshot: ' + $Longshot + '  (' + $version + ')')
Sag ('  Ziel:     ' + $Ziel)
Sag ('  Sprache:  ' + $Sprache)

# --- 2. die Dateien der Mod aus der NUP (zuerst: eine NUP, die nicht passt, zeigt sich so nach einer Minute und
#        nicht erst nach dem langen Bau). Sie entstehen in einem Zwischenordner und kommen erst in Schritt 4 ins Profil.
Sag '  Schritt 1 von 3: die Dateien der Mod aus der NUP erzeugen (etwa eine Minute) ...'
$mod = Join-Path $Ziel 'Einbau-Zwischen\Mod'
if ([IO.Directory]::Exists((Lang (Split-Path -Parent $mod)))) { [IO.Directory]::Delete((Lang (Split-Path -Parent $mod)), $true) }
try {
    Add-Type -Path $modbau
    $zahl = [BBMod]::Bauen($Nup, $bbm, $zstd, $mod)
} catch {
    $grund = $_.Exception.Message
    if ($_.Exception.InnerException) { $grund = $_.Exception.InnerException.Message }
    Halt ('Die Dateien der Mod liessen sich aus dieser NUP nicht erzeugen: ' + $grund)
}
Sag ('    ' + $zahl + ' Dateien erzeugt und geprueft.')

# --- 3. unser Longshot aus dem Quelltext
$merk = Join-Path $Ziel 'source.json'   # (sonst haelt from-source denselben Stand fuer schon gebaut)
if (Test-Path -LiteralPath $merk) { Remove-Item -LiteralPath $merk }
$ende = Longshot-Lauf $Longshot ('from-source --archive "{0}" --commit {1} --out "{2}" --name {3} --output text' -f $archiv, $commit, $Ziel, $name) `
    (Join-Path $protokolle 'longshot.log') 'Schritt 2 von 3: Longshot mit den Aenderungen der Mod bauen'
$eigenes = Join-Path $Ziel 'Longshot.exe'
if ($ende -ne 0 -or -not (Test-Path -LiteralPath $eigenes)) { Halt ('Der Bau von Longshot ist fehlgeschlagen (Ende ' + $ende + '). Siehe ' + (Join-Path $protokolle 'longshot.log')) }

# --- 4. das Profil mit dem Mod-Ordner
$profil = Join-Path $Ziel 'profile'
$modZiel = Join-Path $profil 'mods\OcarinaRetimed'
if (-not (Test-Path -LiteralPath (Join-Path $profil 'mods'))) { New-Item -ItemType Directory -Path (Join-Path $profil 'mods') | Out-Null }
& robocopy.exe $mod $modZiel /MIR /R:2 /W:2 /NFL /NDL /NJH /NP | Out-File -FilePath (Join-Path $protokolle 'mod-kopie.log') -Encoding utf8
if ($LASTEXITCODE -ge 8) { Halt ('Der Mod-Ordner wurde nicht ganz kopiert. Siehe ' + (Join-Path $protokolle 'mod-kopie.log')) }
[IO.Directory]::Delete((Lang (Split-Path -Parent $mod)), $true)
foreach ($teil in @('romfs', 'Held\romfs', 'Legende\romfs', 'Auswahl\romfs', 'Start\romfs')) {
    if (-not (Test-Path -LiteralPath (Join-Path $modZiel $teil))) { Halt ('Im kopierten Mod-Ordner fehlt: ' + $teil) }
}
$profilDatei = Join-Path $profil 'profile.json'
if (Test-Path -LiteralPath $profilDatei) {
    $text = [IO.File]::ReadAllText($profilDatei)
    if (-not $text.Contains('"local/OcarinaRetimed"')) {
        Halt ('In ' + $profilDatei + ' steht der Mod nicht. In die Liste "mods" gehoert: {"id": "local/OcarinaRetimed", "path": "mods/OcarinaRetimed", "on": true, "copied": true} und daneben "mods_recorded": 1 (siehe Einbau lesen.md).')
    }
    Sag '  Das Profil gibt es schon: Spielstaende und Einstellungen bleiben, der Mod-Ordner ist erneuert.'
} else {
    $spiel = $Nup.Replace('\', '\\').Replace('"', '\"')
    $zeilen = @(
        '{',
        '  "v": 1,',
        '  "name": "Default",',
        ('  "game": "' + $spiel + '",'),
        ('  "language": "' + $Sprache + '",'),
        '  "prepare_shaders": false,',
        '  "mods_recorded": 1,',
        '  "mods": [',
        '    {"id": "local/OcarinaRetimed", "path": "mods/OcarinaRetimed", "on": true, "copied": true}',
        '  ]',
        '}'
    )
    [IO.File]::WriteAllText($profilDatei, ($zeilen -join "`n") + "`n", (New-Object Text.UTF8Encoding $false))
}

# --- 5. das Spiel aus der NUP
$vorbereiten = 'off'; if ($Shader) { $vorbereiten = 'on' }   # (nicht $shader: PowerShell trennt Gross und Klein nicht)
$ende = Longshot-Lauf $eigenes ('build --profile "{0}" --game "{1}" --language {2} --upscaler none --prepare-shaders {3} --output text' -f $profil, $Nup, $Sprache, $vorbereiten) `
    (Join-Path $protokolle 'spiel.log') 'Schritt 3 von 3: das Spiel aus der NUP bauen'
if ($ende -ne 0 -or -not (Test-Path -LiteralPath (Join-Path $Ziel 'builds\default\longshot-game.exe'))) {
    Halt ('Der Bau des Spiels ist fehlgeschlagen (Ende ' + $ende + '). Siehe ' + (Join-Path $protokolle 'spiel.log'))
}

# --- 6. der Starter
$starter = Join-Path $Ziel 'Zelda starten.cmd'
$inhalt = @(
    '@echo off',
    'rem Startet Longshot 4 mit Ocarina Retimed. Spielstaende und Einstellungen liegen in profile\ neben dieser Datei.',
    'start "" /D "%~dp0" "%~dp0Longshot.exe"'
)
[IO.File]::WriteAllText($starter, ($inhalt -join "`r`n") + "`r`n", [Text.Encoding]::ASCII)

Sag ''
Sag 'Fertig.'
Sag ('  Starten:      ' + $starter)
Sag ('  Spielstaende: ' + (Join-Path $profil 'saves\Abenteuer'))
Sag  '  Beim ersten Start bereitet das Spiel seine Shader vor; das dauert einmal ein paar Minuten.'
Sag  '  Erwartet: "Start" im Titelbild oeffnet die Auswahl mit drei Dateien.'
if ($fragen -and -not $zielGenannt) {
    [void][Windows.Forms.MessageBox]::Show("Fertig.`n`nStarten mit:`n   $starter`n`nBeim ersten Start bereitet das Spiel seine Shader vor; das dauert einmal ein paar Minuten.", $titel + ': Einbau fertig', 'OK', 'Information')
}
exit 0
