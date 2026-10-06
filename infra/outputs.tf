output "vm_dev_name" {
  description = "Dev VM name"
  value       = yandex_compute_instance.dev.name
}

output "vm_dev_address" {
  description = "Dev VM public IP"
  value       = yandex_compute_instance.dev.network_interface[0].nat_ip_address
}

output "vm_prod_name" {
  description = "Prod VM name"
  value       = yandex_compute_instance.prod.name
}

output "vm_prod_address" {
  description = "Prod VM public IP"
  value       = yandex_compute_instance.prod.network_interface[0].nat_ip_address
}
