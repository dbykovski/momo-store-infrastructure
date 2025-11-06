# 🌐 VPC network for momo-store project
resource "yandex_vpc_network" "this" {
  name = var.network_name
}

# 🧩 Subnet for Kubernetes cluster (zone A)
resource "yandex_vpc_subnet" "subnet-a" {
  name           = "momo-subnet-a"
  zone           = var.default_zone
  network_id     = yandex_vpc_network.this.id
  v4_cidr_blocks = [var.subnet_a_cidr]
}