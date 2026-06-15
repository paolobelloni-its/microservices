terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.0"
    }
  }
}

provider "docker" {}

############################################
# NETWORK
############################################
resource "docker_network" "app_net" {
  name = "app_network"
}

############################################
# IMAGES (build da Dockerfile)
############################################

resource "docker_image" "users" {
  name = "users:latest"

  build {
    context = "${path.module}/users"
  }
}

resource "docker_image" "threads" {
  name = "threads:latest"

  build {
    context = "${path.module}/threads"
  }
}

resource "docker_image" "posts" {
  name = "posts:latest"

  build {
    context = "${path.module}/post"
  }
}

############################################
# CONTAINERS
############################################

resource "docker_container" "users" {
  name  = "users"
  image = docker_image.users.image_id

  ports {
    internal = 3000
    external = 3001
  }

  networks_advanced {
    name = docker_network.app_net.name
  }
}

resource "docker_container" "threads" {
  name  = "threads"
  image = docker_image.threads.image_id

  ports {
    internal = 3000
    external = 3002
  }

  networks_advanced {
    name = docker_network.app_net.name
  }
}

resource "docker_container" "posts" {
  name  = "posts"
  image = docker_image.posts.image_id

  ports {
    internal = 3000
    external = 3003
  }

  networks_advanced {
    name = docker_network.app_net.name
  }
}
