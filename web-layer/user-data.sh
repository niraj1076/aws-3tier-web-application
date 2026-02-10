#!/bin/bash
apt update -y
apt install nginx -y

systemctl start nginx
systemctl enable nginx

# Replace with App ALB DNS
cat <<EOF > /etc/nginx/sites-available/default ## need to chnage this path
server {
    listen 80;

    location / {
        proxy_pass http://APP_INTERNAL_ALB_DNS;
    }
}
EOF

systemctl restart nginx
