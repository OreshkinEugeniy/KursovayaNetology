
# -------- VMS Target Group -----------
resource "yandex_alb_target_group" "vms-target-group" {
  name = "vms-target-group"

  target {
    subnet_id  = yandex_vpc_subnet.subnet-vm-1.id
    ip_address = yandex_compute_instance.vm-1.network_interface[0].ip_address
  }

  target {
    subnet_id  = yandex_vpc_subnet.subnet-vm-2.id
    ip_address = yandex_compute_instance.vm-2.network_interface[0].ip_address
  }

}

/*

# -------- Prometheus Target Group -----------

resource "yandex_alb_target_group" "prometheus-target-group" {
  name = "prometheus-target-group"

  target {
    subnet_id  = yandex_vpc_subnet.subnet-vm-2.id
    ip_address = yandex_compute_instance.vm-prometheus.network_interface[0].ip_address
  }
}
*/