variable "gitlab_image" {
  type    = string
  default = "gitlab/gitlab-ce:latest"
}

# Serve GitLab at https://localhost:8443
variable "external_url" {
  type    = string
  default = "https://localhost:8443"
}

variable "gitlab_hostname" {
  type    = string
  default = "localhost"
}

variable "ssh_host_port" {
  type    = number
  default = 2222
}

variable "https_host_port" {
  type    = number
  default = 8443
}

# Host directories for bind mounts
variable "ssl_dir" {
  type    = string
  default = "./gitlab-ssl"
}

variable "ssl_cert_filename" {
  type    = string
  default = "localhost.crt"
}

variable "ssl_key_filename" {
  type    = string
  default = "localhost.key"
}

variable "etc_dir" {
  type    = string
  default = "./gitlab-etc"
}

# Resources
variable "memory_limit_mb" {
  type    = number
  default = 4096
}

variable "cpu_shares" {
  type    = number
  default = 1024
}

variable "shm_size_mb" {
  type    = number
  default = 256
}
