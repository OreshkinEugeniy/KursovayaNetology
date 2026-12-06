
# -------- VMS LB Certificate ---------


resource "yandex_cm_certificate" "loadbalancer-certificate" {
  name    = "loadbalancer-certificate"
  domains = [var.domain["domain"]]

  managed {
    challenge_type  = "DNS_CNAME"
    challenge_count = 1
  }
}

resource "yandex_dns_recordset" "dns-recordset" {
  count   = yandex_cm_certificate.loadbalancer-certificate.managed[0].challenge_count
  zone_id = yandex_dns_zone.dns-zone.id
  name    = yandex_cm_certificate.loadbalancer-certificate.challenges[count.index].dns_name
  type    = yandex_cm_certificate.loadbalancer-certificate.challenges[count.index].dns_type
  data    = [yandex_cm_certificate.loadbalancer-certificate.challenges[count.index].dns_value]
  ttl     = 60
}

data "yandex_dns_zone" "dns-zone" {
  name = yandex_dns_zone.dns-zone.name # это поле name из yc dns zone list, не домен!
}

# -------- Prometheus LB Certificate ---------
/*
resource "yandex_cm_certificate" "prometheus-certificate" {
  name    = "prometheus-certificate"
  domains = [var.domain["prometheus_domain"]]

  managed {
    challenge_type  = "DNS_CNAME"
    challenge_count = 1
  }
}

resource "yandex_dns_recordset" "dns-prometheus-recordset" {
  count   = yandex_cm_certificate.loadbalancer-certificate.managed[0].challenge_count
  zone_id = yandex_dns_zone.prometheus-dns-zone.id
  name    = yandex_cm_certificate.prometheus-certificate.challenges[count.index].dns_name
  type    = yandex_cm_certificate.prometheus-certificate.challenges[count.index].dns_type
  data    = [yandex_cm_certificate.prometheus-certificate.challenges[count.index].dns_value]
  ttl     = 60
}
*/