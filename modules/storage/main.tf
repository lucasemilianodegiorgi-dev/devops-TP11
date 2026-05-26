resource "docker_volume" "postgres_data" {
  name = "${var.project_name}-postgres-${var.environment}"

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

resource "docker_volume" "grafana_data" {
  name = "${var.project_name}-grafana-${var.environment}"
}

resource "docker_volume" "prometheus_data" {
  name = "${var.project_name}-prometheus-${var.environment}"
}
