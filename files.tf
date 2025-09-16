# Ensure host config exists (and is tracked in VCS)
resource "local_file" "gitlab_rb" {
  filename = local.gitlab_rb_host_path
  content  = local.gitlab_rb_content
}

# Tiny marker/readme so the directory exists even before the file is created
resource "local_file" "etc_readme" {
  filename = "${abspath(var.etc_dir)}/README.txt"
  content  = "This directory is bind-mounted to /etc/gitlab inside the container."
}
