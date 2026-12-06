
resource "yandex_alb_http_router" "web-http-router" {
  name = "web-http-router"
}

resource "yandex_alb_virtual_host" "vms" {
  name           = "web-virtual-host"
  http_router_id = yandex_alb_http_router.web-http-router.id

  route {
    name = "all-requests"

    http_route {
      http_match {
        path {
          prefix = "/"
        }
      }

      http_route_action {
        backend_group_id = yandex_alb_backend_group.vms-backend-group.id
        timeout          = "10s"
      }
    }
  }
  authority = ["gardensline.ru"]
}

/*
resource "yandex_alb_virtual_host" "prometheus" {
  name           = "prometheus"
  http_router_id = yandex_alb_http_router.web-http-router.id
  authority      = ["prometheus.gardensline.ru"]

  route {
    name = "prometheus-ui"

    http_route {
      http_route_action {
        backend_group_id = yandex_alb_backend_group.prometheus-backend-group.id
      }
    }
  }
}

output "http_router_id" {
  value = yandex_alb_http_router.web-http-router.id
}
*/