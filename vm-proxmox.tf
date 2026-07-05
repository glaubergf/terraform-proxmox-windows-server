# --------------------------
# PROXMOX (UEFI + VIRTIO)
# --------------------------

resource "proxmox_vm_qemu" "win2022" {

  name               = var.vm_name
  target_node        = var.node
  vmid               = var.vm_vmid
  bios               = "ovmf" # UEFI
  machine            = "pc-q35-10.0+pve1"
  qemu_os            = "win11"
  memory             = var.vm_memory
  balloon            = floor(var.vm_memory / 2)
  scsihw             = "virtio-scsi-single"
  start_at_node_boot = true
  agent              = 1

  vga {
    type = "virtio"
  }

  cpu {
    cores   = var.vm_cores
    sockets = var.vm_sockets
    type    = "x86-64-v2-AES"
  }

  efidisk {
    storage = var.storage_proxmox
  }

  # --------------------------
  # DISCO PRINCIPAL
  # --------------------------

  disk {
    slot     = "scsi0"
    size     = var.disk_size
    storage  = var.storage_proxmox
    type     = "disk"
    format   = "raw"
    iothread = true
  }

  # --------------------------
  # REDE
  # --------------------------

  network {
    id      = 0
    model   = "virtio"
    bridge  = var.bridge
    macaddr = var.vm_macaddr
  }

  # --------------------------
  # CD-ROM 1 - WINDOWS ISO CUSTOM (BOOT)
  # --------------------------

  disk {
    slot = "ide0"
    type = "cdrom"
    iso  = "${var.storage_iso}:iso/Windows_Server_2022_Auto.iso"
  }

  # --------------------------
  # CD-ROM 2 - VIRTIO ISO (DRIVERS)
  # --------------------------

  #disk {
  #  slot = "ide1"
  #  type = "cdrom"
  #  iso  = "${var.storage_iso}:iso/virtio-win-0.1.266.iso"
  #}

  # --------------------------
  # CD-ROM 3 - LANGUAGE PACK ISO (PORTUGUÊS DO BRASIL)
  # --------------------------

  #disk {
  #  slot = "ide2"
  #  type = "cdrom"
  #  iso  = "${var.storage_iso}:iso/SERVER_LOF_PACKAGES_OEM.iso"
  #}

  # --------------------------
  # BOOT ORDER
  # --------------------------

  boot = "order=ide0;scsi0"

  lifecycle {
    ignore_changes = [
      network
    ]
  }
}