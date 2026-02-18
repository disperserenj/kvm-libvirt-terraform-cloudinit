prefix = "k0s-"

pool_path = "/home/disperser/work/pool_vm"

image = {
  name = "ubuntu-focal"
  url  = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
}

vm = {
  bridge = "br0"
  cpu    = 2
  disk   = 10 * 1024 * 1024 * 1024
  ram    = 2072
}
vm_count = 3