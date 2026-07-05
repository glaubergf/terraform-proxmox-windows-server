# =========================================================
# BOOTSTRAP
# Arquivo..........: bootstrap.ps1
# Versão...........: 1.0.0
# Data.............: 11-06-2026
# Atualização......: 15-06-2026
# Autor............: Glauber GF (mcnd2)
#
# Descrição........:
#   - Orquestra toda a instalação pós-deploy.
#   - Controla reboots e estágios da automação.
# =========================================================

$StageFile = "C:\Setup\deployment-stage.txt"
$LogFile   = "C:\Windows\Temp\bootstrap.log"

Start-Transcript -Path $LogFile -Append -Force

Write-Host ""
Write-Host "------------------------"
Write-Host "BOOTSTRAP WINDOWS SERVER"
Write-Host "------------------------"
Write-Host ""

# =========================================================
# STAGE 1
# =========================================================

if (-not (Test-Path $StageFile))
{
    Write-Host "Stage 1 iniciado..."
    
    & "C:\Setup\qemu-ga-install.ps1"
    
    & "C:\Setup\network-config.ps1"
    
    & "C:\Setup\initial-config.ps1"
    
    & "C:\Setup\language-pack.ps1"
    
    Set-Content $StageFile "2"
    
    schtasks /create `
     /tn "BootstrapDeployment" `
     /sc ONLOGON `
     /ru Administrator `
     /rl HIGHEST `
     /tr "powershell.exe -ExecutionPolicy Bypass -File C:\Setup\bootstrap.ps1" `
     /f
    
    Stop-Transcript
    
    shutdown.exe /r /t 2
    
    exit
}

# =========================================================
# STAGE 2
# =========================================================

$Stage = Get-Content $StageFile

if ($Stage -eq "2")
{
    Write-Host "Stage 2 iniciado..."

    & "C:\Setup\MAS\change.ps1"
    
    Write-Host ""
    Write-Host "Validando edição do Windows..." -ForegroundColor Cyan
    
    $currentEdition = (
    dism /online /Get-CurrentEdition |
    Where-Object { $_ -match ":" } |
    Select-Object -Last 1
    ).Split(":")[-1].Trim()
    
    Write-Host "Edição detectada: [$currentEdition]"
    
    if ($currentEdition -ne "ServerDatacenter")
    {
        Write-Host ""
        Write-Host "Falha na conversão da edição." -ForegroundColor Red
    
        Stop-Transcript
        exit 1
    }
    
    Write-Host "✓ Edição validada com sucesso." -ForegroundColor Green

    Set-Content $StageFile "3"
    
    Stop-Transcript
    
    shutdown.exe /r /t 2
    
    exit
}

# =========================================================
# STAGE 3
# =========================================================

if ($Stage -eq "3")
{
    Write-Host "Stage 3 iniciado..."

    & "C:\Setup\MAS\activate.ps1"

    Write-Host ""
    Write-Host "Validando ativação..." -ForegroundColor Cyan
    
    $ActivationResult = cscript.exe //nologo C:\Windows\System32\slmgr.vbs /xpr
    
    $ActivationResult | ForEach-Object {
        Write-Host $_
    }
    
    if ($ActivationResult -join " " -notmatch "ativada permanentemente")
    {
        Write-Host ""
        Write-Host "Falha na validação da ativação." -ForegroundColor Red
    
        Stop-Transcript
        exit 1
    }
    
    Write-Host "✓ Ativação validada com sucesso." -ForegroundColor Green

    Set-Content $StageFile "4"

    Stop-Transcript

    shutdown.exe /r /t 2

    exit
}

# =========================================================
# STAGE 4
# FINALIZAÇÃO - DESABILITA LOGON AUTOMÁTICO
# =========================================================

if ($Stage -eq "4")
{
    Write-Host "Finalizando instalação..."
    
    $Winlogon = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon"
    
    Set-ItemProperty `
        -Path $Winlogon `
        -Name AutoAdminLogon `
        -Value "0"
    
    Remove-ItemProperty `
        -Path $Winlogon `
        -Name DefaultPassword `
        -ErrorAction SilentlyContinue
    
    Remove-Item $StageFile -Force -ErrorAction SilentlyContinue
    
    New-Item `
        -ItemType File `
        -Path "C:\Setup\deployment.done" `
        -Force | Out-Null
    
    Write-Host "Stages de automação concluída."
    
    # DEPLOYMENT SUMMARY
    $SummaryFile = "C:\Setup\deployment-summary.txt"
    
    $BootstrapVersion = "1.1.0"

    $EditionName = (
    dism /online /Get-CurrentEdition |
    Where-Object { $_ -match ":" } |
    Select-Object -Last 1
    ).Split(":")[-1].Trim()
    
    $Activation = (
        (cscript.exe //nologo C:\Windows\System32\slmgr.vbs /xpr | Out-String).Trim() -split "`r?`n"
    )[-1].Trim()

    $Language = (
        (Get-Culture).Name
    )
    
    $QEMUGuestAgent = (
        (Get-Service qemu-ga).Status.ToString()
    )
    
    $IPAddress = (
        Get-NetIPAddress -AddressFamily IPv4 |
        Where-Object {
            $_.IPAddress -notlike "127.*" -and
            $_.IPAddress -notlike "169.254*" -and
            $_.PrefixOrigin -eq "Manual"
        } |
        Select-Object -First 1 -ExpandProperty IPAddress
    )
    
    $TimeZone = "{0} ({1})" -f `
        (Get-TimeZone).DisplayName,
        (Get-TimeZone).Id
            
    $CompletedAt = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

@"
=========================================
DEPLOYMENT SUMMARY
=========================================

Bootstrap Version...: $BootstrapVersion
Edition Name........: $EditionName
Hostname............: $env:COMPUTERNAME
Activation..........: $Activation
Language............: $Language
QEMU Guest Agent....: $QEMUGuestAgent
IP Address..........: $IPAddress
Time Zone...........: $TimeZone
Completed...........: $CompletedAt

=========================================
"@ | Set-Content $SummaryFile -Encoding UTF8

    schtasks /delete /tn "BootstrapDeployment" /f
    
    Stop-Transcript
    
    shutdown.exe /r /t 2
    
    exit
}

Stop-Transcript
