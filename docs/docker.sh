#!/bin/bash
set -euxo pipefail

export DEBIAN_FRONTEND=noninteractive

# Wait for outbound internet (common first-boot failure at ~60s)
echo "Waiting for network..."
for i in $(seq 1 36); do
  if curl -fsS --max-time 5 https://download.docker.com >/dev/null 2>&1; then
    echo "Network ready after attempt $i"
    break
  fi
  echo "Attempt $i: no outbound internet yet, sleeping 10s..."
  sleep 10
done

# Wait for cloud-init apt jobs
while fuser /var/lib/dpkg/lock-frontend >/dev/null 2>&1 \
   || fuser /var/lib/apt/lists/lock >/dev/null 2>&1 \
   || fuser /var/lib/dpkg/lock >/dev/null 2>&1; do
  echo "Waiting for apt lock..."
  sleep 5
done

apt-get update
apt-get install -y ca-certificates curl

install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

systemctl enable --now docker
usermod -aG docker ubuntu

docker run -dt --name nginx --restart unless-stopped -p 80:80 nginx:1.23.4-alpine

echo "Docker install complete" > /tmp/docker-install.ok
