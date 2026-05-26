variable "environment" {
  type = string
  default = "dev"
}

variable "project_name" {
  type = string
  default = "devops-portfolio"
}

variable "postgres_image" {
  type = string
  default = "postgres:16-alpine"
}

variable "backend_image" {
  type = string
  default = "nginx:latest"
}

variable "frontend_image" {
  type = string
  default = "nginx:latest"
}

variable "postgres_db" {
  type = string
}

variable "postgres_password" {
  type = string
  sensitive = true
}

variable "backend_port" {
  type = number
}

variable "backend_replicas" {
  type = number
}

variable "frontend_port" {
  type = number
}

variable "network_subnet" {
  type = string
}

variable "monitoring_subnet" {
  type = string
}
