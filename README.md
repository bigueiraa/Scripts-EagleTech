# 🦅 EagleTech Toolkit

Menu em PowerShell que reúne as tarefas de manutenção mais comuns do suporte em Windows 10 e 11: limpeza, rede, disco, impressão e integridade do sistema.

Em vez de lembrar e digitar cada comando, o técnico escolhe um número.

```text
============================================================
                  E A G L E   T E C H
            Suporte e Manutencao Avancada
============================================================

  [1] Limpeza Profunda (Temp, Prefetch e Disco)
  [2] Reparar e Resetar Rede (Release/Renew/Flush)
  [3] Limpar Apenas DNS (Flush DNS)
  [4] Verificar Disco (Chkdsk no proximo boot)
  [5] Informacoes do Sistema
  [6] Abrir Gerenciador de Dispositivos
  [7] Reiniciar Spooler de Impressao
  [8] Atualizar Politicas de Grupo (GPUPDATE)
  [9] Reparar Arquivos do Windows (SFC /Scannow)
  [10] Sair
```

## Como usar

1. Baixe o [EagleTech_Toolkit.zip](https://github.com/bigueiraa/Scripts-EagleTech/raw/main/EagleTech_Toolkit.zip).
2. Extraia **os dois arquivos** para a mesma pasta.
3. Clique com o botão direito em `Iniciar_EagleTech_Toolkit.bat` e escolha **Executar como administrador**.
4. Digite o número da opção e pressione Enter.

**Requisitos:** Windows 10 ou 11 e permissão de administrador. Sem ela, o script avisa e encerra sem alterar nada.

## O que cada opção faz

| Opção | Quando usar | O que executa |
|---|---|---|
| 1. Limpeza profunda | Pouco espaço em disco, acúmulo de temporários | Apaga o conteúdo das pastas Temp e Prefetch e abre o `cleanmgr /sagerun:1` |
| 2. Resetar rede | PC sem IP válido ou sem navegação | `ipconfig /release`, `/renew` e `/flushdns` |
| 3. Limpar DNS | Site que mudou de endereço ou não abre só neste PC | `ipconfig /flushdns` |
| 4. Verificar disco | Suspeita de erro no disco ou no sistema de arquivos | `chkdsk C: /f /r /x` |
| 5. Informações do sistema | Levantamento inicial do equipamento | `systeminfo` |
| 6. Gerenciador de Dispositivos | Falha de driver ou de hardware | `devmgmt.msc` |
| 7. Reiniciar spooler | Impressora parada ou fila travada | Reinicia o serviço `Spooler` |
| 8. Atualizar políticas | Política de domínio não aplicada | `gpupdate /force` |
| 9. Reparar arquivos | Erros ou instabilidade no Windows | `sfc /scannow` |

## Cuidados antes de usar

- **Opção 1:** os arquivos temporários são apagados sem pedir confirmação. O `cleanmgr` só limpa as categorias marcadas antes com `cleanmgr /sageset:1`, que precisa ser executado uma vez em cada computador.
- **Opção 2:** a conexão cai por alguns segundos. Evite usar durante um acesso remoto.
- **Opção 4:** o Windows pede confirmação para agendar a verificação. Ela roda na próxima inicialização e pode levar horas em discos grandes. Faça backup antes se houver suspeita de defeito.
- **Opção 9:** a verificação pode demorar. O resultado aparece na própria tela, e os detalhes ficam em `C:\Windows\Logs\CBS\CBS.log`.

## Arquivos

| Arquivo | Função |
|---|---|
| `Toolkit_EagleTech.ps1` | Código-fonte do menu, para consulta |
| `EagleTech_Toolkit.zip` | Pacote pronto para uso, com o script e o iniciador `.bat` |

O iniciador usa `-ExecutionPolicy Bypass` apenas nessa execução e não altera a política de scripts do Windows.

## Veja também

[EagleTech ToolNetCMD](https://github.com/bigueiraa/Scripts-EagleTech-ToolNet): menu de testes e diagnóstico de conexão.

## Autor

**Cleiton Souza**, Analista de Suporte N1/N2, Redes e Telecom, fundador da Eagle Tech

[LinkedIn](https://www.linkedin.com/in/cleitonsouza-ti) · [Site da Eagle Tech](https://eagletechx.vercel.app)

> *Automatizando o suporte, valorizando o seu tempo.*
