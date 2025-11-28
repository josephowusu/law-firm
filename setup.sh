#!/bin/bash

echo "===================================="
echo " Law Firm ERP v2 - Environment Setup"
echo "===================================="
echo

if [ -f ".env" ]; then
  echo ".env file already exists!"
  read -p "Do you want to overwrite it? (y/n): " choice
  if [[ "$choice" != "y" && "$choice" != "Y" ]]; then
    exit 0
  fi
fi

echo "Creating .env file..."
cat > .env <<EOF
NODE_ENV=development
PORT=8080
HOST=localhost

DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=
DB_NAME=lawfirmV2_db

SESSION_SECRET=$(openssl rand -hex 32)
SESSION_MAX_AGE=86400000

RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100

CORS_ORIGIN=http://localhost:5173

LOG_LEVEL=info
EOF

echo
echo "✓ .env file created successfully!"
echo
echo "IMPORTANT: Please edit .env and:"
echo "  1. Check SESSION_SECRET (auto-generated)"
echo "  2. Update DB_PASSWORD if your MySQL has a password"
echo
