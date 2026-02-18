resource "libvirt_pool" "pool" {
  name = "${var.prefix}pool"
  type = "dir"
  path = "${var.pool_path}${var.prefix}pool"
}
resource "libvirt_volume" "image" {
  name   = "${var.prefix}image"
  format = "qcow2"
  pool   = libvirt_pool.pool.name
  source = var.image.url
}
resource "libvirt_volume" "root" {
  count = var.vm_count
  name           = "${var.prefix}root-${count.index}"
  pool           = libvirt_pool.pool.name
  base_volume_id = libvirt_volume.image.id
  size           = var.vm.disk
}
resource "libvirt_domain" "vm" {
  name   = "${var.prefix}${count.index}"
  memory = var.vm.ram
  vcpu   = var.vm.cpu
  qemu_agent = true
  autostart  = true
  cloudinit = libvirt_cloudinit_disk.commoninit[count.index].id
  count = var.vm_count
  network_interface {
    network_name   = "default"
    wait_for_lease = true
  }

  disk {
    volume_id = libvirt_volume.root[count.index].id
  }
}

data "template_file" "network_config" {
  template = file("${path.module}/network_config.cfg")
}
resource "libvirt_cloudinit_disk" "commoninit" {
  count = var.vm_count
  name  = "commoninit-${count.index}.iso"
  user_data = templatefile("${path.module}/cloud_init.cfg", {
    hostname = "${var.prefix}${count.index}"
  })
  pool = libvirt_pool.pool.name
}