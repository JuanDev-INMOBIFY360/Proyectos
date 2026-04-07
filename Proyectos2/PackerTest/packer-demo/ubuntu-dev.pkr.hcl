packer {
  required_plugins {
    docker = {
      source  = "github.com/hashicorp/docker"
      version = ">= 1.0.0"
    }
  }
}

source "docker" "dev" {
  image  = "ubuntu:22.04"
  commit = true
}

build {
  sources = ["source.docker.dev"]

  provisioner "shell" {
    inline = [
      "apt update",

      # Lenguajes base
      "apt install -y python3 python3-pip",
      "apt install -y openjdk-17-jdk",
      "apt install -y curl",

      # Node
      "curl -fsSL https://deb.nodesource.com/setup_18.x | bash -",
      "apt install -y nodejs",

      # Verificación
      "python3 --version",
      "java -version",
      "node --version",
      "npm --version"
    ]
  }
}
