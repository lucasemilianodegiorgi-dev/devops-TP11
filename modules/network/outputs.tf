output "app_network_name" {
  value = docker_network.app_network.name
}

output "monitoring_network_name" {
  value = docker_network.monitoring_network.name
}
