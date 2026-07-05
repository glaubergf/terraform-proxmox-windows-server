# =========================================================
# ACTIVATE EDITION
# Arquivo..........: activate.ps1
# Versão...........: 1.0.0
# Data.............: 10-06-2026
# Atualização......: 14-06-2026
# Autor............: Glauber GF (mcnd2)
#
# Descrição........:
#   - Executa script "TSforge_Activation.cmd" (MAS) para 
#     ativação do Windows Server 2022.
# =========================================================

$wshell = New-Object -ComObject WScript.Shell
$LogFile = "C:\Windows\Temp\tsforge-activation.log"

Start-Transcript -Path $LogFile -Append -Force

try {
    Write-Host "--------------------------------" -ForegroundColor Yellow
    Write-Host "Iniciando Ativação TSforge (MAS)" -ForegroundColor Yellow
    Write-Host "--------------------------------" -ForegroundColor Yellow

    # Executa o script
    Start-Process cmd.exe -ArgumentList "/c `"C:\Setup\MAS\TSforge_Activation.cmd`"" -WindowStyle Normal
    
    # Aguarda a janela de ativação abrir
    Write-Host "`nAguardando abertura da janela de ativação..." -ForegroundColor Cyan
    Start-Sleep -Seconds 10
    Write-Host "`nAguardando processamento da ativação..." -ForegroundColor Cyan

    # Escolhe a opção desejada para ativação
    $wshell.SendKeys("1{ENTER}")
    Write-Host "`n✓ Selecionando opção '[1] Activate - Windows'..." -ForegroundColor Green
    Start-Sleep -Seconds 50

    # Pressione qualquer tecla para voltar
    $wshell.SendKeys(" {ENTER}")
    Write-Host "`n✓ Press any key. Retornando ao menu principal..." -ForegroundColor Green
    Start-Sleep -Seconds 2

    # Escolhe a opção 0 para sair do script
    $wshell.SendKeys("0{ENTER}")
    Write-Host "`n✓ Ativação finalizada com sucesso! Saindo do script." -ForegroundColor Green
    Start-Sleep -Seconds 2
}
catch {

    Write-Host ""
    Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red

    exit 1
}
finally {

    try {
        Stop-Transcript
    }
    catch {
    }
}

exit 0
