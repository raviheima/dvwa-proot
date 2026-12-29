#!/bin/bash
trap 'apache2ctl stop; mariadb-admin shutdown; exit' INT TERM
mkdir -p /run/mysqld
mysqld_safe --user=root &
mariadb-admin --wait=30 ping
mariadb -e "CREATE DATABASE IF NOT EXISTS dvwa;
CREATE USER IF NOT EXISTS 'dvwa'@'localhost' IDENTIFIED BY 'p@ssw0rd';
GRANT ALL ON dvwa.* TO 'dvwa'@'localhost';"
PORT=
for p in 80 8080 8000; do
  if php -r 'exit(@stream_socket_server("tcp://127.0.0.1:".$argv[1]) ? 0 : 1);' "$p"; then
    PORT=$p; break
  fi
done
[ -z "$PORT" ] && { echo "No free port found"; exit 1; }

sed -i -E "s/^Listen .*/Listen 127.0.0.1:$PORT/" /etc/apache2/ports.conf
sed -i -E "s/<VirtualHost \*:[0-9]+>/<VirtualHost *:$PORT>/" /etc/apache2/sites-available/000-default.conf

echo "DVWA: http://127.0.0.1:$PORT"
apache2ctl start
sleep infinity & wait
