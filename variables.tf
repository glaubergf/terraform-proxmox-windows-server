variable "proxmox_url" {
  description = "URL do servidor Proxmox"
  type        = string
}

variable "proxmox_token_id" {
  description = "ID do token da API do Proxmox"
  type        = string
  sensitive   = true
}

variable "proxmox_token_secret" {
  description = "Segredo do token da API do Proxmox"
  type        = string
  sensitive   = true
}

variable "vm_hostname" {
  description = "Nome do host da máquina virtual"
  type        = string
}

variable "vm_ip" {
  description = "Endereço IP da máquina virtual"
  type        = string
}

variable "vm_domain" {
  description = "Domínio da máquina virtual"
  type        = string
}

variable "vm_admin_password" {
  description = "Senha do usuário administrador da máquina virtual"
  type        = string
  sensitive   = true
}

variable "vm_user" {
  description = "Nome do usuário da máquina virtual"
  type        = string
}

variable "vm_user_password" {
  description = "Senha do usuário da máquina virtual"
  type        = string
  sensitive   = true
}

variable "srv_proxmox" {
  description = "Endereço do servidor Proxmox"
  type        = string
}

variable "vm_name" {
  description = "Nome da máquina virtual"
  type        = string
}

variable "node" {
  description = "Nome do nó Proxmox onde a máquina virtual será criada"
  type        = string
}

variable "vm_vmid" {
  description = "ID da máquina virtual (VMID) no Proxmox"
  type        = number
}

variable "vm_memory" {
  description = "Quantidade de memória RAM para a máquina virtual (em MB)"
  type        = number
}

variable "vm_cores" {
  description = "Quantidade de núcleos de CPU para a máquina virtual"
  type        = number
}

variable "vm_sockets" {
  description = "Quantidade de sockets de CPU para a máquina virtual"
  type        = number
}

variable "storage_proxmox" {
  description = "Nome do armazenamento Proxmox para os discos da máquina virtual"
  type        = string
}

variable "storage_iso" {
  description = "Nome do armazenamento Proxmox para as ISOs da máquina virtual"
  type        = string
}

variable "bridge" {
  description = "Nome da bridge de rede Proxmox para a máquina virtual"
  type        = string
}

variable "vm_macaddr" {
  description = "Endereço MAC para a interface de rede da máquina virtual"
  type        = string
}

variable "disk_size" {
  description = "Tamanho do disco da máquina virtual (ex: '50G')"
  type        = string
}