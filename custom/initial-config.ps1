# =========================================================
# FIRST BOOT
# Arquivo..........: initial-config.ps1
# Versão...........: 1.0.0
# Data.............: 05-06-2026
# Atualização......: 11-06-2026
# Autor............: Glauber GF (mcnd2)
#
# Descrição........:
#   - Script para ser executado na primeira inicialização 
#     da máquina.
# =========================================================

$LogFile = "C:\Windows\Temp\initial-config.log"

Start-Transcript -Path $LogFile -Append -Force

Write-Host "--------------------------------------"
Write-Host "Configuração da Primeira Inicialização"
Write-Host "--------------------------------------"
Write-Host ""
Write-Host "Renomeando computador..."
Rename-Computer -NewName "TF-PM-WINSRV" -Force

Write-Host ""
Write-Host "Configurando timezone..."
Set-TimeZone -Id "E. South America Standard Time"

Write-Host ""
Write-Host "Senha Administrator nunca expira..."
Set-LocalUser -Name "Administrator" -PasswordNeverExpires $true

Write-Host ""
Write-Host "Senha Operador nunca expira..."
Set-LocalUser -Name "Operador" -PasswordNeverExpires $true

Write-Host ""
Write-Host "Desabilitando hibernação..."
powercfg -h off

Write-Host ""
Write-Host "Habilitando RDP..."
Set-ItemProperty `
  -Path "HKLM:\System\CurrentControlSet\Control\Terminal Server" `
  -Name "fDenyTSConnections" `
  -Value 0

Write-Host ""
Write-Host "Habilitando firewall para RDP..."
Enable-NetFirewallRule -DisplayGroup "Remote Desktop"

Write-Host ""
Write-Host "Sincronizando horário..."
w32tm /resync

Write-Host ""
Write-Host "Horário atual:"
Get-Date

Write-Host ""
Write-Host "Primeira configuração concluída."

Stop-Transcript
