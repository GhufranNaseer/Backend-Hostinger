#!/bin/bash
set -e

echo "Starting DB setup..."
sudo -u postgres psql -c "ALTER USER postgres WITH PASSWORD 'postgres';"

# Kill active connections to boq_db to allow dropping it
sudo -u postgres psql -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'boq_db' AND pid <> pg_backend_pid();" || true

sudo -u postgres psql -c "DROP DATABASE IF EXISTS boq_db;"
sudo -u postgres psql -c "CREATE DATABASE boq_db;"

if [ -f /root/backup.sql ]; then
    echo "Restoring from /root/backup.sql..."
    export PGPASSWORD='postgres'
    psql -h localhost -U postgres -d boq_db -f /root/backup.sql
else
    echo "ERROR: /root/backup.sql not found!"
    exit 1
fi

echo "Backend installation..."
cd /var/www/backend
npm install

# Check if src exists (it wasn't in list_dir)
if [ -d "src" ]; then
    echo "Source folder found, building..."
    npm run build
fi

# Generate prisma client
npx prisma generate

echo "Starting app with PM2..."
pm2 delete boq-backend || true

if [ -f "dist/src/main.js" ]; then
    pm2 start dist/src/main.js --name boq-backend
elif [ -f "dist/main.js" ]; then
    pm2 start dist/main.js --name boq-backend
elif [ -f "src/main.ts" ]; then
    # Maybe it's a dev repo and needs nest start
    pm2 start "npm run start:dev" --name boq-backend
else
    pm2 start "npm run start" --name boq-backend
fi
pm2 save
pm2 startup | tail -n 1 | bash || true

echo "Configuring Nginx..."
NGINX_CONF="/etc/nginx/sites-available/api.testing-production.com"
cat <<EOF > $NGINX_CONF
server {
    listen 80;
    server_name api.testing-production.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_cache_bypass \$http_upgrade;
    }
}
EOF

ln -sf $NGINX_CONF /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default || true
nginx -t
systemctl restart nginx

echo "Attempting SSL..."
certbot --nginx -d api.testing-production.com --non-interactive --agree-tos -m admin@testing-production.com --redirect || echo "Certbot failed, DNS likely not ready."

echo "Deployment finished!"
