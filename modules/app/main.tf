resource "docker_image" "postgres" {
  name = var.postgres_image
}

resource "docker_image" "backend" {
  name = var.backend_image
}

resource "docker_image" "frontend" {
  name = var.frontend_image
}

resource "docker_container" "postgres" {
  name  = "${var.project_name}-postgres-${var.environment}"
  image = docker_image.postgres.image_id

  restart = "unless-stopped"

  env = [
    "POSTGRES_DB=${var.postgres_db}",
    "POSTGRES_PASSWORD=${var.postgres_password}"
  ]

  volumes {
    volume_name    = var.postgres_volume_name
    container_path = "/var/lib/postgresql/data"
  }

  networks_advanced {
    name = var.app_network_name
    aliases = ["postgres"]
  }
}

resource "docker_container" "backend" {
  count = var.backend_replicas

  name  = "${var.project_name}-backend-${var.environment}-${count.index}"

  image = docker_image.backend.image_id

  restart = "unless-stopped"

  depends_on = [docker_container.postgres]

  ports {
    internal = var.backend_port
    external = var.backend_port
  }

  networks_advanced {
    name = var.app_network_name
    aliases = ["backend-${count.index}"]
  }
}

resource "docker_container" "frontend" {
  name  = "${var.project_name}-frontend-${var.environment}"

  image = docker_image.frontend.image_id

  restart = "unless-stopped"

  depends_on = [docker_container.backend]

  ports {
    internal = 80
    external = var.frontend_port
  }

  networks_advanced {
    name = var.app_network_name
    aliases = ["frontend"]
  }
}
