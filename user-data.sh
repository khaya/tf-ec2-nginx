#!/bin/bash
set -e

# Get instance ID from metadata service
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

# Copy files to temp directory
cat > /tmp/setup.sh << 'SETUP_EOF'
${setup_script}
SETUP_EOF

cat > /tmp/app-dev.service << 'DEV_SERVICE_EOF'
${app_dev_service}
DEV_SERVICE_EOF

cat > /tmp/app-prod.service << 'PROD_SERVICE_EOF'
${app_prod_service}
PROD_SERVICE_EOF

cat > /tmp/dev.env << 'DEV_ENV_EOF'
${dev_env}
DEV_ENV_EOF

cat > /tmp/prod.env << 'PROD_ENV_EOF'
${prod_env}
PROD_ENV_EOF

# Make setup script executable and run it
chmod +x /tmp/setup.sh
/tmp/setup.sh "$INSTANCE_ID"