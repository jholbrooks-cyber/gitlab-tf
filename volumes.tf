# Persist data and logs (config is bind-mounted, not a volume)
resource "docker_volume" "gitlab_logs" { name = "gitlab-logs" }
resource "docker_volume" "gitlab_data" { name = "gitlab-data" }
