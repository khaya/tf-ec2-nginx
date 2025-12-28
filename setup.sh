#!/bin/bash
set -e

# Get instance ID for interpolation
INSTANCE_ID="$1"

# Update package list and install nginx
apt update
apt install -y nginx
systemctl start nginx
systemctl enable nginx

# Create directory structure for application
mkdir -p /etc/my-app/dev
mkdir -p /etc/my-app/prod

# Copy and configure environment files
cp /tmp/dev.env /etc/my-app/dev/
cp /tmp/prod.env /etc/my-app/prod/
sed -i "s/__INSTANCE_ID__/$INSTANCE_ID/g" /etc/my-app/dev/dev.env
sed -i "s/__INSTANCE_ID__/$INSTANCE_ID/g" /etc/my-app/prod/prod.env

# Copy systemd service files
cp /tmp/app-dev.service /etc/systemd/system/
cp /tmp/app-prod.service /etc/systemd/system/

# Update service files with actual instance ID
sed -i "s/__INSTANCE_ID__/$INSTANCE_ID/g" /etc/systemd/system/app-dev.service
sed -i "s/__INSTANCE_ID__/$INSTANCE_ID/g" /etc/systemd/system/app-prod.service

# Reload systemd and enable services
systemctl daemon-reload
systemctl enable app-dev.service
systemctl enable app-prod.service

# Create a simple nginx index page
cat > /var/www/html/index.html << EOL
<h1>Hello from Ubuntu EC2 in af-south-1!</h1>
<p>Instance Type: $(curl -s http://169.254.169.254/latest/meta-data/instance-type)</p>
<p>Region: $(curl -s http://169.254.169.254/latest/meta-data/placement/region)</p>
<p>Instance ID: $INSTANCE_ID</p>
<p>Services Status:</p>
<ul>
  <li>app-dev.service: $(systemctl is-active app-dev.service)</li>
  <li>app-prod.service: $(systemctl is-active app-prod.service)</li>
</ul>
EOL

# Start the services
systemctl start app-dev.service
systemctl start app-prod.service

echo "Setup completed successfully!"