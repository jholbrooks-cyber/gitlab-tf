output "gitlab_urls" {
  description = "Access URLs for GitLab."
  value = {
    https = var.external_url
    ssh   = "ssh://git@localhost:${var.ssh_host_port}"
  }
}
