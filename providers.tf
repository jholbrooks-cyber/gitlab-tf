provider "docker" {
  # On Windows: host = "npipe:////./pipe/docker_engine"
  host = "unix:///var/run/docker.sock"
}
