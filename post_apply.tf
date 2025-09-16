# Fix SSL permissions/ownership inside the container (root:root; key=600, cert=644)
resource "null_resource" "fix_ssl_perms" {
  triggers = {
    crt_hash = try(filesha1("${abspath(var.ssl_dir)}/${var.ssl_cert_filename}"), "")
    key_hash = try(filesha1("${abspath(var.ssl_dir)}/${var.ssl_key_filename}"), "")
  }

  depends_on = [docker_container.gitlab]

  provisioner "local-exec" {
    command = <<-CMD
      docker exec gitlab bash -lc '
        set -e
        chown root:root /etc/gitlab/ssl/${var.ssl_cert_filename} /etc/gitlab/ssl/${var.ssl_key_filename} || true
        chmod 644 /etc/gitlab/ssl/${var.ssl_cert_filename} || true
        chmod 600 /etc/gitlab/ssl/${var.ssl_key_filename} || true
      '
    CMD
  }
}

# Reconfigure GitLab when config or certs change
resource "null_resource" "reconfigure_gitlab" {
  triggers = {
    rb_hash  = sha1(local.gitlab_rb_content)  # based on content, not file existence
    crt_hash = try(filesha1("${abspath(var.ssl_dir)}/${var.ssl_cert_filename}"), "")
    key_hash = try(filesha1("${abspath(var.ssl_dir)}/${var.ssl_key_filename}"), "")
  }

  depends_on = [
    docker_container.gitlab,
    null_resource.fix_ssl_perms
  ]

  provisioner "local-exec" {
    command = <<-CMD
      docker exec gitlab bash -lc '
        set -e
        gitlab-ctl reconfigure
        gitlab-ctl restart
        gitlab-ctl status nginx
      '
    CMD
  }
}
