# gitlab-tf

Provision **GitLab Community Edition** on **Docker** using **Terraform**—with
- ✅ HTTPS on `https://localhost:8443` (self-signed or your certs)
- ✅ Persistent data (`/var/opt/gitlab`) & logs
- ✅ File-managed `/etc/gitlab/gitlab.rb` (bind-mount) so config is versioned
- ✅ Auto-fix SSL key permissions + `gitlab-ctl reconfigure` on changes
- ✅ SSH access on `localhost:2222`

> Ideal for local dev, demos, and CI sandboxes where you want a reproducible, code-as-config GitLab.

## Quick start
```bash
# 1) Generate a localhost cert, the path for certs below is for illustrative purposes. 
mkdir -p ./gitlab-ssl
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout ./gitlab-ssl/localhost.key \
  -out  ./gitlab-ssl/localhost.crt \
  -subj "/CN=localhost" \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"
chmod 600 ./gitlab-ssl/localhost.key
chmod 644 ./gitlab-ssl/localhost.crt

# 2) Create config dir (Terraform writes gitlab.rb here)
mkdir -p ./gitlab-etc

# 3) Init & apply
terraform init
terraform apply -auto-approve

# 4) Get the password for Gitlab:
docker exec -it gitlab grep 'Password:' /etc/gitlab/initial_root_password
# user: root

# 5) Remove the browser warning (Optional, but recommended)
I used this in my Kali box and here is what I used:
sudo cp ./gitlab-ssl/localhost.crt /usr/local/share/ca-certificates/localhost.crt
sudo update-ca-certificates
