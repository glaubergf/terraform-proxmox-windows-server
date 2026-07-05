# =========================================================
# CHANGE EDITION
# Arquivo..........: change.ps1
# Versão...........: 1.0.0
# Data.............: 10-06-2026
# Atualização......: 13-06-2026
# Autor............: Glauber GF (mcnd2)
#
# Descrição........:
#   - Executa script "Change_Windows_Edition.cmd" (MAS)
#   - Detecta a edição atual
#   - Converte ServerDatacenterEval -> ServerDatacenter
# =========================================================

$wshell  = New-Object -ComObject WScript.Shell
$LogFile = "C:\Windows\Temp\change-windows-edition.log"

Start-Transcript -Path $LogFile -Append -Force

try {

    Write-Host "---------------------------------" -ForegroundColor Yellow
    Write-Host "Iniciando Mudança de Edição (MAS)" -ForegroundColor Yellow
    Write-Host "---------------------------------" -ForegroundColor Yellow

    # =====================================================
    # DETECTA EDIÇÃO ATUAL
    # =====================================================

    Write-Host "`nVerificando edição atual..." -ForegroundColor Cyan

    $dism = cmd.exe /c "dism /online /get-currentedition"
    $dismText = $dism | Out-String

    $CurrentEdition = [regex]::Match(
        $dismText,
        'Server(?:Datacenter|Standard)(?:Eval)?'
    ).Value

    if ([string]::IsNullOrWhiteSpace($CurrentEdition)) {
        throw "`nNao foi possível determinar a edição atual."
    }

    Write-Host "`nEdição detectada: [$CurrentEdition]" -ForegroundColor Cyan

    Start-Sleep -Seconds 3

    if ($CurrentEdition -eq "ServerDatacenter") {

        Write-Host "`nJá está em 'ServerDatacenter'." -ForegroundColor Green
        Write-Host "`nNada a fazer." -ForegroundColor Green

        exit 0
    }

    Write-Host "`nEdição não é 'ServerDatacenter'. Prosseguindo..." -ForegroundColor Yellow

    # =====================================================
    # EXECUTA MAS
    # =====================================================

    Write-Host "`nExecutando script 'Change Windows Edition'..." -ForegroundColor Cyan

    Start-Process `
        "C:\Setup\MAS\Change_Windows_Edition.cmd"

    Get-Process |
    Where-Object {$_.MainWindowTitle} |
    Sort-Object StartTime -Descending |
    Select-Object -First 20 `
        Name,Id,MainWindowTitle |
    Format-Table -AutoSize

    Write-Host "`nAguardando abertura da janela de mudança..." -ForegroundColor Cyan
    
    Start-Sleep -Seconds 20

    # =====================================================
    # OPÇÃO 1 - ServerDatacenter
    # =====================================================
    
    $wshell.SendKeys("1{ENTER}")

    Write-Host "`nSelecionando edição 'ServerDatacenter'. Aguarde..." -ForegroundColor Cyan

    Start-Sleep -Seconds 60

    # =====================================================
    # CONFIRMAÇÃO - REINICIAR
    # =====================================================

    $wshell.SendKeys("Y{ENTER}")

    Write-Host "`n✓ Confirmação da conversão." -ForegroundColor Cyan
    Write-Host "`nMudança de edição concluída com sucesso!" -ForegroundColor Green
    Write-Host "`nReiniciando o sistema..." -ForegroundColor Green

    Start-Sleep -Seconds 3
    
    exit 0
}
catch {

    Write-Host "`nERRO: $($_.Exception.Message)" -ForegroundColor Red

    exit 1
}
finally {

    try {
        Stop-Transcript
    }
    catch {
    }
}
