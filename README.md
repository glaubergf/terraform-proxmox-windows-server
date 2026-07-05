<!---
# ================================================================
Projeto..........: terraform-proxmox-windows-server
Versão...........: 1.1.0
Autor............: Glauber GF (mcnd2)
Data.............: 01-06-2026
Atualizado.......: 15-06-2026
Descrição........:
  - ISO customizada do Windows Server 2022 com instalação automática 
    do Language Pack PT-BR, teclado ABNT2 e QEMU Guest Agent para
    ambientes Proxmox VE.
# ================================================================
-->

# 🪟 Windows Server 2022 Automated Deployment ISO for Proxmox VE

![Image](https://github.com/glaubergf/terraform-proxmox-windows-server/blob/main/images/proxmox-windows-server-automated-deployment.png)

![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)

Automação completa para criação de uma ISO customizada do Windows Server 2022 com instalação totalmente automatizada, configuração pós-deploy, integração com Proxmox VE, conversão automática de edição, ativação do sistema, idioma Português (Brasil) e geração de relatórios de implantação.

O objetivo deste projeto é gerar uma mídia customizada, pronta para uso em ambientes virtualizados, eliminando tarefas manuais após a instalação do sistema operacional.

---

## 🚀 Recursos

### Instalação Automatizada

✅ Instalação não assistida via Autounattend.xml

✅ Instalação automática dos drivers VirtIO

✅ Instalação automática do QEMU Guest Agent

✅ Configuração inicial do sistema operacional

✅ Configuração automática de rede

✅ Configuração regional completa PT-BR

✅ Configuração automática do teclado ABNT2

✅ Configuração automática de timezone

✅ Habilitação de RDP

✅ Configuração automática do Firewall para acesso remoto

### Conversão e Ativação

* Conversão automática: ServerDatacenterEval → ServerDatacenter
* Ativação automática do Windows utilizando Scripts
* Validação automática da edição instalada
* Validação automática da ativação

### Auditoria e Controle

* Execução controlada por estágios
* Logs individuais para cada etapa
* Arquivo de controle deployment.done
* Relatório final deployment-summary.txt
* Remoção automática do Auto Logon
* Remoção automática da Scheduled Task após conclusão

---

## 🎯 Resultado Final

Após a conclusão da instalação:

✅ Windows Server 2022 Datacenter

✅ Sistema ativado

✅ Interface em Português (Brasil)

✅ Teclado ABNT2

✅ Timezone Brasil

✅ QEMU Guest Agent operacional

✅ Rede configurada

✅ RDP habilitado

✅ Firewall configurado

✅ Deployment Summary gerado

✅ Nenhuma intervenção manual necessária


---

## ⚙️ Fluxo de Execução

```text
Instalação do Windows
          │
          ▼
Stage 1
├── qemu-ga-install.ps1
├── network-config.ps1
├── initial-config.ps1
└── language-pack.ps1

          │
          ▼
Reinicialização

          │
          ▼
Stage 2
└── change.ps1
    └── ServerDatacenterEval → ServerDatacenter

          │
          ▼
Reinicialização

          │
          ▼
Stage 3
└── activate.ps1
    └── Ativação automática do Windows

          │
          ▼
Reinicialização

          │
          ▼
Stage 4
├── Geração do deployment-summary.txt
├── Criação do deployment.done
├── Remoção do Auto Logon
└── Remoção da Scheduled Task

          │
          ▼
Deploy Finalizado
```

---

## 📋 Deployment Summary

Ao final da instalação é gerado automaticamente:

C:\Setup\deployment-summary.txt

Exemplo:

```text
=========================================
DEPLOYMENT SUMMARY
=========================================
    
Bootstrap Version...: 1.0.0
Edition Name...... .: ServerDatacenter
Hostname............: TF-PM-WINSRV
Activation..........: A máquina está ativada permanentemente.
Language............: pt-BR
QEMU Guest Agent....: Running  
IP Address..........: 192.168.0.154
Time Zone...........: (UTC-03:00) Brasília (E. South America Standard Time)
Completed...........: 2026-06-15 00:45:39
    
=========================================
```

---

## 📦 Componentes Instalados

### Sistema Operacional

* Windows Server 2022

### Drivers VirtIO

* NetKVM
* Balloon
* vioscsi
* vioserial

### Language Pack

* Microsoft-Windows-Server-Language-Pack_x64_pt-br
* Microsoft-Windows-LanguageFeatures-Basic-pt-br

### Ferramentas

* QEMU Guest Agent
* Scripts

---

## 📁 Estrutura do Projeto

```text
terraform-proxmox-windows-server 
├── custom
│   ├── Autounattend.xml
│   ├── bootstrap.ps1
│   ├── initial-config.ps1
│   ├── language-pack.ps1
│   ├── MAS
│   │   ├── activate.ps1
│   │   ├── change.ps1
│   │   ├── MAS_activate.cmd
│   │   └── MAS_change.cmd
│   ├── network-config.ps1
│   └── qemu-ga-install.ps1
├── note
│   └── create-iso.txt
├── output.tf
├── provider.tf
├── README.md
├── security
│   └── MAS
│       └── *
├── terraform.tfvars
├── variables.tf
└── vm-proxmox.tf

```

---

## 🖥️ Compatibilidade

|Plataforma                     | Status |
|-------------------------------|--------|
|Proxmox VE 9.x	                | ✅     |
|Windows Server 2022 Standard   | ✅     |
|Windows Server 2022 Datacenter | ✅     |
|QEMU Guest Agent               | ✅     |

---

## 📋 Requisitos

* ISO original do Windows Server 2022
* Language Pack PT-BR compatível com a versão utilizada
* Drivers VirtIO
* Ambiente Linux para geração da ISO
* xorriso
* 7zip

---

## 🔨 Construção da ISO

### No Linux, montar a ISO original:

```bash
sudo mount -o loop IMAGEM.iso custom_iso/
```

#### Copiar os arquivos:

|Origem          | Destino |
|----------------|---------|
|Scripts ".ps1" | custom_iso/Setup/
|"Autounattend.xml" | raiz da ISO
|"qemu-ga-x86_64.msi" | custom_iso/QemuGuestAgent/
|Arquivos ".cab" | custom_iso/LanguagePack/
|Drivers VirtIO (NetKVM/Balloon/vioscsi/vioserial) | custom_iso/VirtIO/< driver >/2k22/amd64/

#### Gerar a ISO customizada:

```bash
xorriso -as mkisofs \
  -iso-level 3 \
  -J \
  -joliet-long \
  -U \
  -volid "WS2022AUTO" \
  -eltorito-boot boot/etfsboot.com \
  -no-emul-boot \
  -boot-load-size 8 \
  -eltorito-catalog boot/boot.cat \
  -eltorito-alt-boot \
  -e efi/microsoft/boot/efisys.bin \
  -no-emul-boot \
  -o Windows_Server_2022_PTBR.iso \
  custom_iso/
```

As opções acima evitam truncamento de nomes longos como os pacotes CAB utilizados pelo Language Pack.

## 📥 Link para download das imagens ISO

- [Windows Server 2022](https://go.microsoft.com/fwlink/p/?linkid=2195686&clcid=0x416&culture=pt-br&country=br)

- [VirtIO](https://fedorapeople.org/groups/virt/virtio-win/direct-downloads/archive-virtio/?C=M;O=D)

- [Language Pack](https://go.microsoft.com/fwlink/p/?linkid=2195333)

---

## 🤝 Contribuições

Contribuições são bem-vindas.

---

## 📜 Licença

Este projeto está licenciado sob os termos da:

**GNU General Public License v3**

https://www.gnu.org/licenses/gpl-3.0.html

A licença aplica-se exclusivamente aos scripts, automações, arquivos de configuração e documentação desenvolvidos neste repositório.

Os componentes Microsoft utilizados durante a construção da ISO permanecem sujeitos aos respectivos termos de licenciamento da Microsoft.

---

## 🏛️ Aviso Legal

```text
Copyright (c) 2026 Glauber GF (mcnd2)

Este programa é software livre: você pode redistribuí-lo e/ou modificá-lo
sob os termos da GNU General Public License conforme publicada pela
Free Software Foundation, na versão 3 da Licença ou posterior.

Este programa é distribuído na esperança de ser útil,
mas SEM NENHUMA GARANTIA.

Veja a Licença Pública Geral GNU para mais detalhes.
```
