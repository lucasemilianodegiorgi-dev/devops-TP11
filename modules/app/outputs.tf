output "backend_container_ids" {
  value = [for c in docker_container.backend : c.id]
}

output "frontend_url" {
  value = "http://localhost:${var.frontend_port}"
}
