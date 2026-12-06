
# -------- VMS Backend-Group -----------

resource "yandex_alb_backend_group" "vms-backend-group" {
  name = "vms-backend-group"

  http_backend {
    name             = "vms-backend"
    weight           = 1
    port             = 80
    target_group_ids = [yandex_alb_target_group.vms-target-group.id]
    load_balancing_config {
      panic_threshold = 90
    }
    healthcheck {
      timeout             = "10s"
      interval            = "2s"
      healthy_threshold   = 10
      unhealthy_threshold = 15
      http_healthcheck {
        path              = "/health"
        host              = "gardensline.ru"
        expected_statuses = [200, 201, 202]
      }
    }
  }
}


/*
# -------- Prometheus Backend-Group -----------

resource "yandex_alb_backend_group" "prometheus-backend-group" {
  name = "prometheus-backend-group"

  http_backend {
    name             = "prometheus-backend"
    weight           = 1
    port             = 9090
    target_group_ids = [yandex_alb_target_group.prometheus-target-group.id]
    load_balancing_config {
      panic_threshold = 90
    }
    healthcheck {
      timeout             = "10s"
      interval            = "2s"
      healthy_threshold   = 10
      unhealthy_threshold = 15
      stream_healthcheck {}
    }
  }
}
*/