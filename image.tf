resource "docker_image" "gitlab" {
  name         = var.gitlab_image
  keep_locally = true
}
