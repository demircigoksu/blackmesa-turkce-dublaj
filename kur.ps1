# Black Mesa Turkce Dublaj kurucu (v1.0.0)
# Kullanim: KUR.bat (oyun klasorunu kendisi bulur) ya da: powershell -File kur.ps1 [-Oyun "D:\...\Black Mesa"] [-Kaldir]
# Dublaj, oyunun kendi eklenti klasorune (bms\custom\turkce_dublaj) kurulur. Oyunun hicbir dosyasi degistirilmez.
param([string]$Oyun = "", [switch]$Kaldir)
$ErrorActionPreference = "Stop"
$Burasi = Split-Path -Parent $MyInvocation.MyCommand.Path

function Oyun-Bul {
    $adaylar = @()
    foreach ($k in "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam", "HKCU:\Software\Valve\Steam") {
        try { $p = (Get-ItemProperty $k -ErrorAction Stop); if ($p.InstallPath) { $adaylar += $p.InstallPath }; if ($p.SteamPath) { $adaylar += $p.SteamPath } } catch {}
    }
    $kutuphaneler = @()
    foreach ($s in $adaylar | Select-Object -Unique) {
        $kutuphaneler += $s
        $vdf = Join-Path $s "steamapps\libraryfolders.vdf"
        if (Test-Path $vdf) { Select-String $vdf -Pattern '"path"\s+"([^"]+)"' -AllMatches | ForEach-Object { $_.Matches } | ForEach-Object { $kutuphaneler += ($_.Groups[1].Value -replace '\\\\', '\') } }
    }
    foreach ($l in $kutuphaneler | Select-Object -Unique) {
        $g = Join-Path $l "steamapps\common\Black Mesa"
        if (Test-Path (Join-Path $g "bms\gameinfo.txt")) { return $g }
    }
    return ""
}

if (-not $Oyun) { $Oyun = Oyun-Bul }
if (-not $Oyun -or -not (Test-Path (Join-Path $Oyun "bms\gameinfo.txt"))) {
    Write-Host "Black Mesa klasoru bulunamadi." -ForegroundColor Red
    Write-Host "Klasoru elle vermek icin:"
    Write-Host '  KUR.bat "D:\SteamLibrary\steamapps\common\Black Mesa"'
    exit 1
}
$Hedef = Join-Path $Oyun "bms\custom\turkce_dublaj"

if ($Kaldir) {
    if (-not (Test-Path $Hedef)) { Write-Host "Kurulu Turkce dublaj bulunamadi."; exit 0 }
    Remove-Item $Hedef -Recurse -Force
    Write-Host "Turkce dublaj kaldirildi. Oyun orijinal sesleriyle acilir." -ForegroundColor Green
    exit 0
}

$Kaynak = Join-Path $Burasi "turkce_dublaj"
if (-not (Test-Path (Join-Path $Kaynak "sound"))) { Write-Host "turkce_dublaj klasoru bulunamadi. Arsivi tam actiginizdan emin olun." -ForegroundColor Red; exit 1 }
Write-Host "Oyun: $Oyun"
if (Test-Path $Hedef) { Write-Host "Onceki surum bulundu, once o kaldiriliyor..." -ForegroundColor Yellow; Remove-Item $Hedef -Recurse -Force }
New-Item -ItemType Directory $Hedef -Force | Out-Null
$i = 0
foreach ($f in Get-ChildItem $Kaynak -Recurse -File) {
    $h = Join-Path $Hedef $f.FullName.Substring($Kaynak.Length + 1)
    New-Item -ItemType Directory (Split-Path $h) -Force | Out-Null
    Copy-Item $f.FullName $h -Force; $i++
    if ($i % 500 -eq 0) { Write-Host "  $i dosya" }
}
Write-Host "$i Turkce ses kuruldu: bms\custom\turkce_dublaj" -ForegroundColor Green
Write-Host "Oyunun kendi dosyalarina dokunulmadi. Kaldirmak icin KALDIR.bat"
