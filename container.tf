resource "docker_container" "gitlab" {
  name     = "gitlab"
  image    = docker_image.gitlab.image_id
  hostname = var.gitlab_hostname

  # Ensure config files exist before we start the container
  depends_on = [
    local_file.gitlab_rb,
    local_file.etc_readme
  ]

  # Ports: HTTPS on host:8443, SSH on host:2222
  ports {
    internal = 443
    external = var.https_host_port
  }
  ports {
    internal = 22
    external = var.ssh_host_port
  }

  # Bind-mounted config & certs
  mounts {
    target    = "/etc/gitlab"
    source    = abspath(var.etc_dir)
    type      = "bind"
    read_only = false
  }
  mounts {
    target    = "/etc/gitlab/ssl"
    source    = abspath(var.ssl_dir)
    type      = "bind"
    read_only = false
  }

  # Persistent data & logs
  mounts {
    target = "/var/log/gitlab"
    source = docker_volume.gitlab_logs.name
    type   = "volume"
  }
  mounts {
    target = "/var/opt/gitlab"
    source = docker_volume.gitlab_data.name
    type   = "volume"
  }

  # Resources
  memory     = var.memory_limit_mb * 1024 * 1024
  cpu_shares = var.cpu_shares
  shm_size   = var.shm_size_mb * 1024 * 1024

  # Healthcheck
  healthcheck {
    test         = ["CMD-SHELL", "/opt/gitlab/bin/gitlab-healthcheck || exit 1"]
    interval     = "30s"
    timeout      = "10s"
    start_period = "60s"
    retries      = 20
  }

  networks_advanced {
    name = docker_network.gitlab.name
  }

  lifecycle {
    ignore_changes = [labels]
  }
}
