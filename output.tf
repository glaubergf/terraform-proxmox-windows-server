output "vm_id" {
  description = "ID da máquina virtual no Proxmox"
  value       = proxmox_vm_qemu.win2022.vmid
}

output "vm_name" {
  description = "Nome da máquina virtual"
  value       = proxmox_vm_qemu.win2022.name
}

output "vm_domain" {
  description = "Domínio da máquina virtual"
  value       = var.vm_domain
}