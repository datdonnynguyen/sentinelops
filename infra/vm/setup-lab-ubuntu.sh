#!/usr/bin/env bash
# Module 0: dựng "cửa hàng" trên VM lab-ubuntu (192.168.56.10)
#   lễ tân  = nginx nghe 0.0.0.0:80, chuyển shop.lab vào web app
#   nhân viên = web app (python http.server) chỉ nghe 127.0.0.1:8000
set -euo pipefail

echo "== 1. Cài nginx"
sudo DEBIAN_FRONTEND=noninteractive apt-get update -q
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -q nginx

echo "== 2. Web app chạy thành dịch vụ systemd (tự bật lại khi khởi động máy)"
sudo mkdir -p /srv/web
echo "Xin chao tu web app" | sudo tee /srv/web/index.html >/dev/null
sudo tee /etc/systemd/system/webapp.service >/dev/null <<'EOF'
[Unit]
Description=SentinelOps lab web app (Module 0)
After=network.target

[Service]
ExecStart=/usr/bin/python3 -m http.server 8000 --bind 127.0.0.1 --directory /srv/web
DynamicUser=yes
Restart=on-failure

[Install]
WantedBy=multi-user.target
EOF
sudo systemctl daemon-reload
sudo systemctl enable --now webapp

echo "== 3. nginx làm reverse proxy cho shop.lab"
sudo tee /etc/nginx/sites-available/shop >/dev/null <<'EOF'
server {
  listen 80;
  server_name shop.lab;
  location / {
    proxy_pass http://127.0.0.1:8000;
    proxy_set_header Host $host;
  }
}
EOF
sudo ln -sf /etc/nginx/sites-available/shop /etc/nginx/sites-enabled/shop
sudo nginx -t
sudo systemctl reload nginx

echo "== 4. Ai đang nghe port nào"
sudo ss -lntp | grep -E 'State|:22 |:80 |:8000 '
