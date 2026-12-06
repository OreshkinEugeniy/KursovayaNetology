resource "local_file" "ansible_inventory" {
  filename        = abspath("${path.module}/../ansible/inventory.ini")
  file_permission = "0644"

  content = <<-EOT
[bastion]
vm-bastion ansible_host=${yandex_compute_instance.vm-bastion.network_interface[0].nat_ip_address} subnet=${yandex_vpc_subnet.subnet-vm-bastion.v4_cidr_blocks[0]}

[bastion:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/id_ed25519
ansible_ssh_common_args='-o StrictHostKeyChecking=accept-new'

[servers]
vm-1 ansible_host=${yandex_compute_instance.vm-1.network_interface[0].ip_address} subnet=${yandex_vpc_subnet.subnet-vm-1.v4_cidr_blocks[0]}
vm-2 ansible_host=${yandex_compute_instance.vm-2.network_interface[0].ip_address} subnet=${yandex_vpc_subnet.subnet-vm-2.v4_cidr_blocks[0]}

[servers:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/id_ed25519
ansible_ssh_common_args= -o StrictHostKeyChecking=accept-new -o ProxyJump=ubuntu@${yandex_compute_instance.vm-bastion.network_interface[0].nat_ip_address}

[prometheus]
vm-prometheus ansible_host=${yandex_compute_instance.vm-prometheus.network_interface[0].ip_address} subnet=${yandex_vpc_subnet.subnet-vm-2.v4_cidr_blocks[0]}

[prometheus:vars]
ansible_user=ubuntu
ansible_ssh_common_args= -o StrictHostKeyChecking=accept-new -o ProxyJump=ubuntu@${yandex_compute_instance.vm-bastion.network_interface[0].nat_ip_address}
ansible_ssh_private_key_file=~/.ssh/id_ed25519

[grafana]
vm-grafana ansible_host=${yandex_compute_instance.vm-grafana.network_interface[0].nat_ip_address} subnet=${yandex_vpc_subnet.subnet-vm-2.v4_cidr_blocks[0]}

[grafana:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/id_ed25519
ansible_ssh_common_args='-o StrictHostKeyChecking=accept-new'

[elasticsearch]
vm-elasticsearch ansible_host=${yandex_compute_instance.vm-elasticsearch.network_interface[0].ip_address} subnet=${yandex_vpc_subnet.subnet-vm-1.v4_cidr_blocks[0]}

[elasticsearch:vars]
ansible_user=ubuntu
ansible_ssh_common_args= -o StrictHostKeyChecking=accept-new -o ProxyJump=ubuntu@${yandex_compute_instance.vm-bastion.network_interface[0].nat_ip_address}
ansible_ssh_private_key_file=~/.ssh/id_ed25519

[kibana]
vm-kibana ansible_host=${yandex_compute_instance.vm-kibana.network_interface[0].nat_ip_address} subnet=${yandex_vpc_subnet.subnet-vm-1.v4_cidr_blocks[0]}

[kibana:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/id_ed25519
ansible_ssh_common_args= -o StrictHostKeyChecking=accept-new -o ProxyJump=ubuntu@46.21.244.30



EOT




}