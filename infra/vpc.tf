resource "yandex_vpc_network" "main" {
  name = "terraform-network"
}

resource "yandex_vpc_subnet" "main_subnet" {
  name           = "terraform-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = ["10.10.0.0/24"]
}

resource "yandex_vpc_security_group" "prod" {
  name       = "terraform-network-sg"
  network_id = yandex_vpc_network.main.id

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol       = "TCP"
    port           = "22"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol       = "TCP"
    port           = "8200"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}
