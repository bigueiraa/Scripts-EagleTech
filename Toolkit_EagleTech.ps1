<#
.SYNOPSIS
Eagle Tech Toolkit - Ferramenta de Manutencao Avancada
.DESCRIPTION
Script de manutencao e suporte rodando direto da memoria (In-Memory Execution).
.AUTHOR
biGG (Eagle Tech)
#>

# Verifica se o terminal esta rodando como Administrador
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Acesso Negado: Execute o PowerShell como Administrador para usar a ferramenta da Eagle Tech."
    Start-Sleep -Seconds 3
    exit
}

function Mostrar-Menu {
    Clear-Host
    Write-Host "============================================================" -ForegroundColor Cyan
    Write-Host "                  E A G L E   T E C H                       " -ForegroundColor White
    Write-Host "            Suporte e Manutencao Avancada                   " -ForegroundColor Gray
    Write-Host "============================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  [1] Limpeza Profunda (Temp, Prefetch e Disco)"
    Write-Host "  [2] Reparar e Resetar Rede (Release/Renew/Flush)"
    Write-Host "  [3] Limpar Apenas DNS (Flush DNS)"
    Write-Host "  [4] Verificar Disco (Chkdsk no proximo boot)"
    Write-Host "  [5] Informacoes do Sistema"
    Write-Host "  [6] Abrir Gerenciador de Dispositivos"
    Write-Host "  [7] Reiniciar Spooler de Impressao"
    Write-Host "  [8] Atualizar Politicas de Grupo (GPUPDATE)"
    Write-Host "  [9] Reparar Arquivos do Windows (SFC /Scannow)"
    Write-Host "  [10] Sair"
    Write-Host ""
    Write-Host "============================================================" -ForegroundColor Cyan
}

$executando = $true

while ($executando) {
    Mostrar-Menu
    $opcao = Read-Host "Escolha uma opcao (1-10)"

    switch ($opcao) {
        '1' {
            Clear-Host
            Write-Host "Limpando arquivos temporarios e Prefetch..." -ForegroundColor Yellow
            
            # Limpeza Temp Usuario
            Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
            # Limpeza Temp Windows
            Remove-Item -Path "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
            # Limpeza Prefetch
            Remove-Item -Path "C:\Windows\Prefetch\*" -Recurse -Force -ErrorAction SilentlyContinue
            
            Write-Host "Executando Limpeza de Disco (Cleanmgr)..." -ForegroundColor Yellow
            Start-Process "cleanmgr" -ArgumentList "/sagerun:1" -Wait
            
            Write-Host "`nLimpeza profunda concluida com sucesso!" -ForegroundColor Green
            Pause
        }
        '2' {
            Clear-Host
            Write-Host "Renovando IP e limpando DNS..." -ForegroundColor Yellow
            ipconfig /release | Out-Null
            ipconfig /renew | Out-Null
            ipconfig /flushdns | Out-Null
            Write-Host "`nRede atualizada com sucesso! Nenhuma senha Wi-Fi foi apagada." -ForegroundColor Green
            Pause
        }
        '3' {
            Clear-Host
            Write-Host "Limpando cache de DNS..." -ForegroundColor Yellow
            ipconfig /flushdns | Out-Null
            Write-Host "`nCache DNS limpo!" -ForegroundColor Green
            Pause
        }
        '4' {
            Clear-Host
            Write-Host "Agendando checagem de disco completa..." -ForegroundColor Yellow
            Start-Process "chkdsk" -ArgumentList "C: /f /r /x" -Wait
            Write-Host "`nAgendamento concluido para a proxima inicializacao!" -ForegroundColor Green
            Pause
        }
        '5' {
            Clear-Host
            Write-Host "Coletando Informacoes do Sistema..." -ForegroundColor Yellow
            systeminfo
            Pause
        }
        '6' {
            Clear-Host
            Write-Host "Abrindo Gerenciador de Dispositivos..." -ForegroundColor Yellow
            Start-Process "devmgmt.msc"
        }
        '7' {
            Clear-Host
            Write-Host "Reiniciando o servico de Spooler de Impressao..." -ForegroundColor Yellow
            Restart-Service -Name Spooler -Force
            Write-Host "`nSpooler reiniciado com sucesso!" -ForegroundColor Green
            Pause
        }
        '8' {
            Clear-Host
            Write-Host "Atualizando Politicas de Grupo..." -ForegroundColor Yellow
            Start-Process "gpupdate" -ArgumentList "/force" -Wait
            Write-Host "`nPoliticas atualizadas com sucesso!" -ForegroundColor Green
            Pause
        }
        '9' {
            Clear-Host
            Write-Host "Verificando integridade dos arquivos do sistema (SFC)..." -ForegroundColor Yellow
            Start-Process "sfc" -ArgumentList "/scannow" -Wait
            Write-Host "`nVerificacao e reparo finalizados!" -ForegroundColor Green
            Pause
        }
        '10' {
            Clear-Host
            Write-Host "Encerrando Eagle Tech Toolkit... Ate a proxima!" -ForegroundColor Cyan
            $executando = $false
            Start-Sleep -Seconds 2
        }
        default {
            Write-Host "Opcao invalida, tente novamente." -ForegroundColor Red
            Start-Sleep -Seconds 2
        }
    }
}