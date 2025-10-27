# Step 1: Define the provider
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

# Step 2: Configure the Docker provider
provider "docker" {}

# Step 3: Pull a Docker image (e.g., Nginx)
resource "docker_image" "nginx_image" {
  name = "nginx:latest"
}

# Step 4: Create a Docker container
resource "docker_container" "nginx_container" {
  name  = "my-nginx-container"
  image = docker_image.nginx_image.name
  ports {
    internal = 80
    external = 8080
  }
}
