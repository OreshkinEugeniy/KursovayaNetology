variable "project_config" {
  type        = map(string)
  description = "Конфигурация проекта в Yandex Cloud"
  default = {
    "cloud_id"           = var.cloud_id
    "folder_id"          = var.folder_id
    "zone-vm-1"          = "ru-central1-a"
    "zone-vm-2"          = "ru-central1-d"
    "service_account_id" = var.service_account_id
  }
}

variable "yc_token" {
  type    = string
  default = "$TF_VAR_yc_token"
}


variable "vm_data" {
  type        = map(string)
  description = "Данные для доступа к вм"
  default = {
    "vm_user" = "ubuntu"
    "ssh_key" = var.ssh_key
  }
}

variable "target_group" {
  type        = map(string)
  description = "даннные таргет группы vms-backend"
  default = {
    "vms_tg_name"        = "vms_backend"
    "vms_tg_id"          = "ds7mhg2ss2chomnsi0c3"
    "prometheus_tg_name" = "prometheus_backend"
    "prometheus_tg_id"   = "ds7mhg2ss2chomnsi0c3"
  }
}

variable "domain" {
  type = map(string)
  default = {
    "domain"            = "gardensline.ru"
    "prometheus_domain" = "prometheus.gardensline.ru"
  }
}

variable "ubuntu_2404LTS_image" {
  type    = string
  default = "fd8vrf89cb61idivs9os"
}
