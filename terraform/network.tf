resource "yandex_vpc_network" "network-vm-1" {
  name = "network-vm-1"
}

#resource "yandex_vpc_network" "network-vm-2" {
#  name = "network-vm-2"
#}

resource "yandex_vpc_subnet" "subnet-vm-1" {
  name           = "subnet-vm-1"
  zone           = var.project_config["zone-vm-1"]
  v4_cidr_blocks = ["192.168.10.0/24"]
  network_id     = yandex_vpc_network.network-vm-1.id
  route_table_id = yandex_vpc_route_table.bastion_egress.id
}

resource "yandex_vpc_subnet" "subnet-vm-2" {
  name           = "subnet-vm-2"
  zone           = var.project_config["zone-vm-2"]
  v4_cidr_blocks = ["192.168.20.0/24"]
  network_id     = yandex_vpc_network.network-vm-1.id
  route_table_id = yandex_vpc_route_table.bastion_egress.id
}


resource "yandex_vpc_subnet" "subnet-vm-bastion" {
  name           = "subnet-vm-bastion"
  zone           = var.project_config["zone-vm-1"]
  v4_cidr_blocks = ["192.168.30.0/24"]
  network_id     = yandex_vpc_network.network-vm-1.id
}

resource "yandex_vpc_address" "vm-bastion-public-ip" {
  name = "vm-bastion-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone-vm-1"]
  }
}

resource "yandex_vpc_address" "vm-grafana-public-ip" {
  name = "vm-grafana-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone-vm-2"]
  }
}

resource "yandex_vpc_address" "vm-kibana-public-ip" {
  name = "vm-kibana-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone-vm-1"]
  }
}
/*
resource "yandex_vpc_address" "vm-2-public-ip" {
  name = "vm-2-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone-vm-2"]
  }
}
*/
resource "yandex_vpc_address" "load-balancer-public-ip" {
  name = "load-balancer-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone-vm-1"]
  }
}


# ------- Создание DNS Zone -----------
resource "yandex_dns_zone" "dns-zone" {
  name = "dns-zone"
  zone = "gardensline.ru." # <-- ВАШ ДОМЕН с точкой в конце
  # description = "Зона для example.com"
}
/*
resource "yandex_dns_zone" "prometheus-dns-zone" {
  name = "prometheus-dns-zone"
  zone = "prometheus.gardensline.ru." # <-- ВАШ ДОМЕН с точкой в конце
  # description = "Зона для example.com"
}
*/

# ---------- создание таблицы маршрутизации ------------
resource "yandex_vpc_route_table" "bastion_egress" {
  name       = "bastion-egress"
  network_id = yandex_vpc_network.network-vm-1.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    next_hop_address   = "192.168.30.24"
  }
}

output "bastion_route_table_id" {
  value = yandex_vpc_route_table.bastion_egress.id
}