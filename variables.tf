# Префикс для создаваемых объектов
variable "prefix" {
  type    = string
  default = "k8s-"
}

# Путь, где будет хранится пул проекта
variable "pool_path" {
  type    = string
  default = "/var/lib/libvirt/"
}

# Параметры облачного образа
variable "image" {
  type = object({
    name = string
    url  = string
  })
}

# Параметры виртуальной машины
variable "vm" {
  type = object({
    cpu    = number
    ram    = number
    disk   = number
    bridge = string
  })
}

variable "vm_count" {
  type    = number
  default = 1
  validation {
    condition     = var.vm_count > 0
    error_message = "vm_count must be > 0"
  }
}
