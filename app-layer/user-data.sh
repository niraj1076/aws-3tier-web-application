#!/bin/bash
apt update -y
apt install -y apache2 php php-mysql

systemctl start apache2
systemctl enable apache2

# Application configuration
cat <<EOF > /var/www/html/config.php
<?php
define('DB_HOST', 'RDS_ENDPOINT');
define('DB_USER', 'admin');
define('DB_PASS', 'password');
define('DB_NAME', 'appdb');
?>
EOF
