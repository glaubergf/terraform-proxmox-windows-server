# =========================================================
# LANGUAGE PACK
# Arquivo..........: language-pack.ps1
# Versão...........: 1.0.0
# Data.............: 05-06-2026
# Atualização......: 08-06-2026
# Autor............: Glauber GF (mcnd2)
#
# Descrição........:
#   - Instala o Language Pack PT-BR
#   - Configura idioma do sistema
#   - Configura teclado ABNT2
#   - Reinicia o servidor ao final
# =========================================================

$LogFile = "C:\Windows\Temp\language-pack.log"
$DoneFile = "C:\Setup\langpack.done"

Start-Transcript -Path $LogFile -Append -Force

Write-Host "-----------------------------"
Write-Host "Iniciando Language Pack PT-BR"
Write-Host "-----------------------------"
Write-Host ""

# Verifica se já foi executado
if (Test-Path $DoneFile) {
Write-Host "Language Pack já instalado."
Write-Host "Encerrando execução."
Stop-Transcript
exit 0
}

# Localiza os pacotes
$LP = Get-ChildItem "C:\Setup\LanguagePack\*Server-Language-Pack*.cab" |
Select-Object -First 1

$Basic = Get-ChildItem "C:\Setup\LanguagePack\*LanguageFeatures-Basic*.cab" |
Select-Object -First 1

if (-not $LP) {
Write-Host "ERRO: Language Pack não encontrado."
Stop-Transcript
exit 1
}

if (-not $Basic) {
Write-Host "ERRO: Language Features Basic não encontrado."
Stop-Transcript
exit 1
}

Write-Host "Language Pack encontrado:"
Write-Host $LP.FullName

Write-Host ""
Write-Host "Language Features Basic encontrado:"
Write-Host $Basic.FullName

# Instala Language Pack
Write-Host ""
Write-Host "Instalando Language Pack..."

dism /online /add-package /packagepath:$($LP.FullName)

if ($LASTEXITCODE -ne 0) {
Write-Host ""
Write-Host "ERRO: Falha ao instalar Language Pack."
Stop-Transcript
exit 1
}

# Instala Language Features Basic
Write-Host ""
Write-Host "Instalando Language Features Basic..."

dism /online /add-package /packagepath:$($Basic.FullName)

if ($LASTEXITCODE -ne 0) {
Write-Host ""
Write-Host "ERRO: Falha ao instalar Language Features Basic."
Stop-Transcript
exit 1
}

# Configuração regional
Write-Host ""
Write-Host "Configurando idioma pt-BR..."

Set-WinUILanguageOverride -Language pt-BR

$LangList = New-WinUserLanguageList pt-BR
Set-WinUserLanguageList $LangList -Force

Set-Culture pt-BR
Set-WinSystemLocale pt-BR

Write-Host ""
Write-Host "Configurando idioma de exibição pt-BR..." -ForegroundColor Cyan

try {
    New-ItemProperty `
      -Path "HKCU:\Control Panel\Desktop" `
      -Name "PreferredUILanguages" `
      -PropertyType MultiString `
      -Value "pt-BR" `
      -Force | Out-Null
}
catch {}

Remove-ItemProperty `
  -Path "HKCU:\Control Panel\International\User Profile" `
  -Name "WindowsOverride" `
  -ErrorAction SilentlyContinue

Set-WinHomeLocation -GeoId 32

# Teclado ABNT2
Set-WinDefaultInputMethodOverride `
-InputTip "0416:00000416"

Write-Host ""
Write-Host "Idioma configurado com sucesso."

# Marca execução concluída
New-Item $DoneFile -ItemType File -Force | Out-Null

Write-Host ""
Write-Host "Instalação Language Pack PT-BR concluída."

Stop-Transcript
