output "vm_names" {
  value = [
    for vm in libvirt_domain.vm :
    vm.name
  ]
}

output "vm_ips" {
  value = [
    for vm in libvirt_domain.vm :
    vm.network_interface[0].addresses[0]
  ]
}