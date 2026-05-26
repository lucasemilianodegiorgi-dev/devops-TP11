resource "docker_network" "app_network" {
  name = "${var.project_name}-app-${var.environment}"

  ipam_config {
    subnet = var.app_subnet
  }

  labels {
    label = "project"
    value = var.project_name
  }

  labels {
    label = "environment"
    value = var.environment
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }
}

resource "docker_network" "monitoring_network" {
  name = "${var.project_name}-monitoring-${var.environment}"

  ipam_config {
    subnet = var.monitoring_subnet
  }

  labels {
    label = "project"
    value = var.project_name
  }

  labels {
    label = "environment"
    value = var.environment
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }
}
