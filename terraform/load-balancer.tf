resource "yandex_alb_load_balancer" "vms-load-balancer" {
  name       = "vms-load-balancer"
  network_id = yandex_vpc_network.network-vm-1.id

  allocation_policy {
    location {
      zone_id   = var.project_config["zone-vm-1"]
      subnet_id = yandex_vpc_subnet.subnet-vm-1.id
    }

    location {
      zone_id   = var.project_config["zone-vm-2"]
      subnet_id = yandex_vpc_subnet.subnet-vm-2.id
    }
  }

  # HTTP → HTTPS
  listener {
    name = "vms-http-listener"

    endpoint {
      address {
        external_ipv4_address {
          address = yandex_vpc_address.load-balancer-public-ip.external_ipv4_address[0].address
        }
      }

      ports = [80]
    }

    http {
      redirects {
        http_to_https = true
      }
    }
  }

  # HTTPS с сертификатом из Certificate Manager
  listener {
    name = "vms-https-listener"

    endpoint {
      address {
        external_ipv4_address {
          address = yandex_vpc_address.load-balancer-public-ip.external_ipv4_address[0].address
        }
      }

      ports = [443]
    }

    tls {
      default_handler {
        certificate_ids = [
          yandex_cm_certificate.loadbalancer-certificate.id
        ]

        http_handler {
          http_router_id = yandex_alb_http_router.web-http-router.id
        }
      }
    }
  }
}





# -------- Старая версия -----------

/*resource "yandex_alb_load_balancer" "vms-load-balancer" {
  name       = "vms-load-balancer"
  network_id = yandex_vpc_network.network-vm-1.id

  allocation_policy {
    location {
      zone_id   = var.project_config["zone-vm-1"]
      subnet_id = yandex_vpc_subnet.subnet-vm-1.id
    }

    location {
      zone_id   = var.project_config["zone-vm-2"]
      subnet_id = yandex_vpc_subnet.subnet-vm-2.id
    }
  }

  listener {
    name = "vms-http-listener"

    endpoint {
      address {
        external_ipv4_address {
          address = yandex_vpc_address.load-balancer-public-ip.external_ipv4_address[0].address
        }
      }
      ports = [80]
    }

    http {
      redirects {
        http_to_https = true
      }
      #handler {
      # http_router_id = yandex_alb_http_router.web-http-router.id
      #}
    }
  }

  /* listener {
    name = "https"

    endpoint {
      address {
        external_ipv4_address {
          address = yandex_vpc_address.load-balancer-public-ip.external_ipv4_address[0].address
        }
      }
      ports = [443]
    }

    tls {
      default_handler {
        certificate_ids = [yandex_cm_certificate.loadbalancer-certificate.id]

        http_handler {
          http_router_id = yandex_alb_http_router.web-http-router.id
        }
      }
    }
  }
  
}


# TLS Listener
/*listener {
    name = "https"

    endpoint {
      address {
        external_ipv4_address {
          address = yandex_vpc_address.load-balancer-public-ip.external_ipv4_address[0].address
        }
      }
      ports = [443]
    }

    #tls {
    # default_handler {
    #certificate_ids = [var.alb_certificate_id]
    #
    #     http_handler {
    #      http_router_id = yandex_alb_http_router.vms-http-router.id
    #   }
    #}
  }

*/

