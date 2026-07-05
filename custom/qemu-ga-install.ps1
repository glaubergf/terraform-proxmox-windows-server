# =========================================================
# INSTALL QEMU GUEST AGENT
# Arquivo..........: qemu-ga-install.ps1
# Versão...........: 1.0.0
# Data.............: 05-06-2026
# Atualização......: 08-06-2026
# Autor............: Glauber GF (mcnd2)
#
# Descrição........:
#   - Script para instalar o QEMU Guest Agent e configurar a 
#     sincronização de horário via NTP.
# =========================================================

$LogFile = "C:\Windows\Temp\qemu-ga-install.log"

Start-Transcript -Path $LogFile -Append -Force

$InstallErrors = $false

Write-Host "------------------------------"
Write-Host "Instalação do QEMU Guest Agent"
Write-Host "------------------------------"
Write-Host ""

$msiPath = "C:\Setup\QemuGuestAgent\qemu-ga-x86_64.msi"

if (-not (Test-Path $msiPath)) {

    Write-Host "Executável MSI não encontrado: $msiPath"
    $InstallErrors = $true

} else {

    Write-Host "Instalando QEMU Guest Agent..."

    $msi = Start-Process `
        -FilePath "msiexec.exe" `
        -ArgumentList "/i `"$msiPath`" /quiet /norestart" `
        -Wait `
        -PassThru

    if ($msi.ExitCode -ne 0) {

        Write-Host "Falha na instalação. ExitCode=$($msi.ExitCode)"
        $InstallErrors = $true
    }
}

Start-Sleep -Seconds 10

$service = Get-Service -Name QEMU-GA -ErrorAction SilentlyContinue

if ($service) {

    Set-Service -Name QEMU-GA -StartupType Automatic

    if ($service.Status -ne "Running") {
        Start-Service QEMU-GA
    }

    Write-Host "QEMU Guest Agent em execução."

} else {

    Write-Host "ATENÇÃO: Serviço QEMU-GA não encontrado."
    $InstallErrors = $true
}

Write-Host ""
if ($InstallErrors) {

    Write-Host "Instalação concluída com avisos."

} else {

    Write-Host "QEMU Guest Agent instalado com sucesso."
}

Stop-Transcript