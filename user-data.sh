#!/bin/bash
dnf install -y httpd postgresql17 jq
systemctl enable --now httpd
aws s3 sync s3://pewma-bz-arcade /var/www/html
ZONA=$(ec2-metadata --availability-zone | cut -d " " -f 2)
export PGPASSWORD=$(aws secretsmanager get-secret-value --region us-east-1 \
  --secret-id 'arn:aws:secretsmanager:us-east-1:362740607100:secret:rds!db-87b75554-4c1f-416e-a635-06211ab955d7-0lglFo' \
  --query SecretString --output text | jq -r .password)
export PGHOST=pewma-bz-db.cdau4aosmwf3.us-east-1.rds.amazonaws.com
export PGUSER=postgres PGDATABASE=postgres
psql -c "CREATE TABLE IF NOT EXISTS servidores \
  (nombre text, zona text, arranque timestamptz DEFAULT now())"
psql -c "INSERT INTO servidores (nombre, zona) VALUES ('$(hostname)','$ZONA')"
REGISTRO=$(psql -At -c "SELECT string_agg(nombre || ' (' || zona || ')', ', ' \
  ORDER BY arranque) FROM servidores")
echo "<p>Pewma Arcade BZ Servido por: $(hostname)($ZONA) \
  Registro en la base: $REGISTRO</p>" >> /var/www/html/index.html
