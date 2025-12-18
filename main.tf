resource "proxmox_lxc" "routeur" {
  target_node  = var.node
  hostname     = "Routeur"
  vmid         = 300
  ostemplate   = var.template
  password     = var.password
  unprivileged = true
  pool         = var.pool
  cores        = 1
  memory       = 128
  swap         = 0
  start	       = true

  rootfs {
    storage = var.storage
    size    = "4G"
  }

  network {
    name   = "eth0"
    bridge = "vmbr0"
    ip     = "dhcp"
  }

  network {
    name   = "eth1"
    bridge = "BLEU"
    ip     = "192.168.20.254/24"
  }

  network {
    name   = "eth2"
    bridge = "VERT"
    ip     = "192.168.10.254/24"
  }

}

resource "proxmox_lxc" "client_vert" {
count = 1
target_node = var.node
hostname = "ClientV"
vmid = 301
ostemplate = var.template
password = var.password
unprivileged = true
pool = var.pool
cores = 1
memory = 128
swap = 0
depends_on = [proxmox_lxc.routeur]
rootfs {
storage = var.storage
size = "4G"

}
network {
name = "eth0"
bridge = "VERT"
ip = "192.168.10.10/24"
gw = "192.168.10.254"
}
start = true
}
resource "proxmox_lxc" "client_bleu" {
count = 1
target_node = var.node
hostname = "ClientB"
vmid = 302
ostemplate = var.template
password = var.password
unprivileged = true
pool = var.pool
cores = 1
memory = 128
swap = 0
depends_on = [proxmox_lxc.routeur]
rootfs {
storage = var.storage
size = "4G"
}
network {
name = "eth0"
bridge = "BLEU"
ip = "192.168.20.10/24"
gw = "192.168.20.254"
}
start = true
}


