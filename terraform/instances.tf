
# ---- Нахождение образа для вм
data "yandex_compute_image" "my_image" {
  family = "ubuntu-2404-lts"
}

output "image" {
  value = data.yandex_compute_image.my_image.id
}



resource "yandex_compute_instance" "vm-1" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-1"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone-vm-1"]


  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-1.id
    auto_delete = false
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-vm-1.id
    nat       = false
    #nat_ip_address = yandex_vpc_address.vm-1-public-ip.external_ipv4_address[0].address
  }
}


resource "yandex_compute_instance" "vm-2" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-2"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone-vm-2"]

  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-2.id
    auto_delete = false
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-vm-2.id
    nat       = false
    #nat_ip_address = yandex_vpc_address.vm-2-public-ip.external_ipv4_address[0].address
  }
}
# ------ Disks For vm-1 and vm-2 ------------

resource "yandex_compute_disk" "web-data-vm-1" {
  name     = "web-data-vm-1"
  zone     = var.project_config["zone-vm-1"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}

resource "yandex_compute_disk" "web-data-vm-2" {
  name     = "web-data-vm-2"
  zone     = var.project_config["zone-vm-2"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}


# ------------ Bastion VM -----------
resource "yandex_compute_instance" "vm-bastion" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-bastion"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone-vm-1"]


  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-bastion.id
    auto_delete = false
  }

  network_interface {
    subnet_id      = yandex_vpc_subnet.subnet-vm-bastion.id
    nat            = true
    nat_ip_address = yandex_vpc_address.vm-bastion-public-ip.external_ipv4_address[0].address
  }
}

# ---------- Bastion VM Disk --------------
resource "yandex_compute_disk" "web-data-vm-bastion" {
  name     = "web-data-vm-bastion"
  zone     = var.project_config["zone-vm-1"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}

# ------------ Prometheus VM --------------

resource "yandex_compute_instance" "vm-prometheus" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-prometheus"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone-vm-2"]

  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-prometheus.id
    auto_delete = false
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-vm-2.id
    nat       = false
  }
}
# ------------ Disk For vm-prometheus --------------

resource "yandex_compute_disk" "web-data-vm-prometheus" {
  name     = "web-data-vm-prometheus"
  zone     = var.project_config["zone-vm-2"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}

# ------------ Grafana VM --------------

resource "yandex_compute_instance" "vm-grafana" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-grafana"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone-vm-2"]

  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-grafana.id
    auto_delete = false
  }

  network_interface {
    subnet_id      = yandex_vpc_subnet.subnet-vm-2.id
    nat            = true
    nat_ip_address = yandex_vpc_address.vm-grafana-public-ip.external_ipv4_address[0].address
  }
}
# ------------ Disk For vm-prometheus --------------

resource "yandex_compute_disk" "web-data-vm-grafana" {
  name     = "web-data-vm-grafana"
  zone     = var.project_config["zone-vm-2"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}

# ------------ Elasticsearch VM --------------

resource "yandex_compute_instance" "vm-elasticsearch" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-elasticsearch"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone-vm-1"]

  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-elasticsearch.id
    auto_delete = false
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-vm-1.id
    nat       = false
  }
}
# ------------ Disk For vm-elasticsearch --------------

resource "yandex_compute_disk" "web-data-vm-elasticsearch" {
  name     = "web-data-vm-elasticsearch"
  zone     = var.project_config["zone-vm-1"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}

# ------------ Kibana VM --------------

resource "yandex_compute_instance" "vm-kibana" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-kibana"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone-vm-1"]

  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-kibana.id
    auto_delete = false
  }

  network_interface {
    subnet_id      = yandex_vpc_subnet.subnet-vm-1.id
    nat            = true
    nat_ip_address = yandex_vpc_address.vm-kibana-public-ip.external_ipv4_address[0].address

  }
}
# ------------ Disk For vm-kibana --------------

resource "yandex_compute_disk" "web-data-vm-kibana" {
  name     = "web-data-vm-kibana"
  zone     = var.project_config["zone-vm-1"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}