output "app_url" {
  value = module.app.frontend_url
}

output "app_network" {
  value = module.network.app_network_name
}

output "monitoring_network" {
  value = module.network.monitoring_network_name
}

output "postgres_volume" {
  value = module.storage.postgres_volume_name
}
