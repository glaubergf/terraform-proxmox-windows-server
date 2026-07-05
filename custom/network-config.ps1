# =========================================================
# NETWORK CONFIGURATION
# Arquivo..........: network-config.ps1
# Versão...........: 1.0.0
# Data.............: 08-06-2026
# Atualização......: 08-06-2026
# Autor............: Glauber GF (mcnd2)
#
# Descrição........:
#   - Configura rede para IP estático.
# =========================================================

param(
    [string]$IP = "192.168.0.154",
    [int]$Prefix = 24,
    [string]$Gateway = "192.168.0.1",
    [string]$DNS = "192.168.0.161"
)

$LogFile = "C:\Windows\Temp\network-config.log"
Start-Transcript -Path $LogFile -Append -Force

Write-Host "---------------------"
Write-Host "Configuração de Rede"
Write-Host "---------------------"

# Seleciona interface ativa
$Nic = Get-NetAdapter | Where-Object Status -eq Up | Select-Object -First 1
Write-Host ""
Write-Host "Interface encontrada: $($Nic.Name)"

# Desativa DHCP
Write-Host ""
Write-Host "Desabilitando DHCP..."
Set-NetIPInterface -InterfaceIndex $Nic.ifIndex -Dhcp Disabled

# Remove IPs existentes
Write-Host ""
Write-Host "Removendo IPs antigos..."
Get-NetIPAddress -InterfaceIndex $Nic.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue |
    Remove-NetIPAddress -Confirm:$false -ErrorAction SilentlyContinue

# Aplica novo IP
Write-Host ""
Write-Host "Configurando IP estático..."
New-NetIPAddress `
    -InterfaceIndex $Nic.ifIndex `
    -IPAddress $IP `
    -PrefixLength $Prefix `
    -DefaultGateway $Gateway

# Configura DNS
Write-Host ""
Write-Host "Configurando DNS..."
Set-DnsClientServerAddress `
    -InterfaceIndex $Nic.ifIndex `
    -ServerAddresses $DNS

Write-Host ""
Write-Host "Configuração de rede finalizada."

Stop-Transcript