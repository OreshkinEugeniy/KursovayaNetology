output "prometheus_vars" {
  value = {
    prometheus_targets = {
      node = [{
        targets = [
          "${yandex_compute_instance.vm-1.network_interface[0].ip_address}:9100",
          "${yandex_compute_instance.vm-2.network_interface[0].ip_address}:9100",
        ]
      }]
    }
  }
}