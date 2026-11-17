data "yandex_compute_image" "dev_image" {
  family = var.image_id
}

resource "yandex_compute_instance" "dev" {
  name        = "dev-vm"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    initialize_params {
      type     = var.disk_type
      image_id = data.yandex_compute_image.dev_image.id
      size     = var.disk_size
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.main_subnet.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.dev.id]
  }

  metadata = {
    ssh-keys = "ubuntu:${var.ssh_public_key}"
  }
}
