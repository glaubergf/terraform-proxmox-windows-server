# Changelog

Todas as alterações relevantes deste projeto serão documentadas neste arquivo.

O formato segue o padrão **Keep a Changelog** e o projeto utiliza **Semantic Versioning**.

---

## [1.0.0] - 15-06-2026

### Added

* Automação completa da instalação do Windows Server 2022 através de **Autounattend.xml**.
* Framework **Bootstrap Multi-Stage** para execução da configuração pós-instalação.
* Controle de estágios utilizando arquivo de estado (`deployment-stage.txt`).
* Criação automática da tarefa agendada `BootstrapDeployment`.
* Instalação automática do **QEMU Guest Agent**.
* Configuração automática de rede estática.
* Configuração inicial do servidor:

  * Renomeação do computador
  * Time Zone
  * RDP
  * Firewall
  * Sincronização de horário
  * Desabilitação da hibernação
  * Contas Administrator e Operador configuradas
* Instalação automática do **Language Pack Português (Brasil)**.
* Instalação automática do **Language Features Basic**.
* Configuração completa do idioma:

  * Display Language
  * Locale
  * Regional Format
  * Sistema
  * Teclado ABNT2
* Conversão automática da edição:

  * Windows Server Datacenter Evaluation → Windows Server Datacenter
  
* Integração automática com **Microsoft Activation Scripts (MAS)**.
* Ativação automática do Windows utilizando **TSforge**.
* Desativação automática do AutoAdminLogon ao término da implantação.
* Criação do arquivo:

```
C:\Setup\deployment.done
```

* Geração automática do relatório:

```
C:\Setup\deployment-summary.txt
```

contendo:

* Bootstrap Version
* Edition
* Activation Status
* Hostname
* IP Address
* Language
* Time Zone
* QEMU Guest Agent Status
* Deployment Timestamp

---

### Changed

* Refatoração completa do processo de bootstrap.
* Separação da instalação em quatro estágios independentes.
* Melhoria dos logs de todas as etapas.
* Padronização das mensagens exibidas durante a instalação.
* Padronização dos nomes dos scripts.
* Organização da estrutura da ISO customizada.
* Validação automática da conversão da edição antes da ativação.
* Validação automática da ativação após execução do TSforge.
* Remoção automática dos arquivos temporários de implantação.
* Finalização automática da tarefa agendada.

---

### Fixed

* Corrigido problema onde o idioma de exibição permanecia em inglês após instalação do Language Pack.
* Corrigido o processo de configuração regional do Windows.
* Corrigido o fluxo de múltiplos reinícios durante a instalação.
* Corrigido o encerramento do MAS após ativação.
* Corrigido o fluxo de retorno ao menu principal do TSforge.
* Corrigido o processo de ativação que eventualmente permanecia em Notification Mode.
* Corrigida a validação da edição após conversão.
* Corrigida a geração do Deployment Summary.
* Corrigidos problemas de sincronização entre os estágios do bootstrap.
* Corrigidos diversos problemas de temporização durante a automação.

---

## Development History

### 01-06-2026 → 15-06-2026

Durante o desenvolvimento desta primeira versão foram implementados e refinados diversos componentes do projeto, incluindo:

* Estrutura completa da ISO customizada.
* Desenvolvimento do Autounattend.xml.
* Framework Bootstrap Multi-Stage.
* Scripts PowerShell modulares.
* Automatização completa do pós-instalação.
* Integração com QEMU Guest Agent.
* Configuração automática de rede.
* Configuração regional em Português (Brasil).
* Conversão automática da edição Evaluation.
* Integração com Microsoft Activation Scripts (MAS).
* Sistema de logs por etapa.
* Deployment Summary.
* Diversas correções de estabilidade, sincronização e confiabilidade da automação.

Esta versão representa a primeira release estável do projeto.
