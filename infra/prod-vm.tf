data "yandex_compute_image" "image" {
  family = var.image_id
}

resource "yandex_compute_instance" "this" {
  name        = var.name
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    initialize_params {
      type     = var.disk_type
      image_id = data.yandex_compute_image.image.id
      size     = var.disk_size
    }
  }

  network_interface {
    subnet_id          = var.subnet_id
    security_group_ids = [yandex_vpc_security_group.prod.id]
  }
}
