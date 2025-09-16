locals {
  # Paths inside the container
  ssl_cert_path_container = "/etc/gitlab/ssl/${var.ssl_cert_filename}"
  ssl_key_path_container  = "/etc/gitlab/ssl/${var.ssl_key_filename}"

  # Path to the file we write on the host (bind-mounted as /etc/gitlab/gitlab.rb)
  gitlab_rb_host_path = "${abspath(var.etc_dir)}/gitlab.rb"

  # Content of /etc/gitlab/gitlab.rb (HTTP/2 disabled to avoid localhost TLS quirks)
  gitlab_rb_content = <<EOT
external_url "${var.external_url}"
letsencrypt["enable"] = false
gitlab_rails["gitlab_shell_ssh_port"] = ${var.ssh_host_port}

nginx["enable"] = true
nginx["listen_port"] = 443
nginx["listen_https"] = true
nginx["http2_enabled"] = false
nginx["redirect_http_to_https"] = false
nginx["ssl_certificate"] = "${local.ssl_cert_path_container}"
nginx["ssl_certificate_key"] = "${local.ssl_key_path_container}"
EOT
}
