#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="/home/meroworth/mycode/automation"
APP_DIR="${PROJECT_DIR}"

echo "=== Nepal Apparel Automation Setup ==="
echo ""

# ---- Validate required CLI tools ----
echo "Validating required CLI tools..."

for tool in docker node npm python3 opencode; do
  if ! command -v "$tool" &>/dev/null; then
    echo "ERROR: Required tool '$tool' not found in PATH. Please install it first."
    exit 1
  fi
done

# Special check for docker-compose (v1) vs docker compose (v2)
if ! command -v docker-compose &>/dev/null && ! docker compose version &>/dev/null; then
  echo "ERROR: Required tool 'docker-compose' (v1) or 'docker compose' (v2) not found in PATH. Please install it first."
  exit 1
fi
echo "✓ Docker Compose available"

echo "All required CLI tools validated."

# ---- Bootstrap directories ----
echo "Bootstrapping project directories..."

mkdir -p "${APP_DIR}/scripts"
mkdir -p "${APP_DIR}/prompts"
mkdir -p "${APP_DIR}/data"
mkdir -p "${APP_DIR}/workflows"
mkdir -p "${APP_DIR}/local-files"
mkdir -p "${APP_DIR}/.env.d"

# ---- Create .env if missing ----
if [ ! -f "${APP_DIR}/.env" ]; then
  echo "Creating .env from .env.example..."
  if [ -f "${APP_DIR}/.env.example" ]; then
    cp "${APP_DIR}/.env.example" "${APP_DIR}/.env"
    echo "⚠️  Please edit ${APP_DIR}/.env and set N8N_ENCRYPTION_KEY and any API keys."
  else
    echo "ERROR: .env.example not found!"
    exit 1
  fi
else
  echo ".env already exists, skipping."
fi

# ---- Create required subdirectories and placeholder files ----
echo "Ensuring data and workflow templates exist..."

if [ ! -f "${APP_DIR}/data/catalog_template.csv" ]; then
  echo "Creating catalog_template.csv..."
  cat > "${APP_DIR}/data/catalog_template.csv" << 'CSVEOF'
sku,category,wholesale_price_npr,retail_price_npr,sizes,colors,stock_status,bundle_eligible
USG001,undergarments,450,950,S,M,L,XL,black,white,in_stock,false
USG002,undergarments,500,1050,S,M,L,XL,black,white,in_stock,false
TC001,thermocoat,1200,2400,M,L,XL,red,navy,in_stock,false
PJ001,pajama,800,1600,S,M,L,XL,blue,green,in_stock,false
CSVEOF
fi

if [ ! -f "${APP_DIR}/prompts/nepali_content_system.md" ]; then
  echo "ERROR: prompts/nepali_content_system.md not found! Please create it manually."
  exit 1
fi

if [ ! -f "${APP_DIR}/workflows/n8n_daily_content_pipeline.json" ]; then
  echo "ERROR: workflows/n8n_daily_content_pipeline.json not found! Please create it manually."
  exit 1
fi

echo ""
echo "=== Setup Complete ==="
echo "Project directory: ${APP_DIR}"
echo "1. Review and edit ${APP_DIR}/.env with your API keys"
echo "2. Start n8n: cd ${APP_DIR} && docker compose up -d"
echo "3. Access n8n at http://localhost:5678"
echo ""
echo "Manual steps required:"
echo "  - Set ANTHROPIC_API_KEY in ~/.config/opencode/opencode.json or environment"
echo "  - Import the n8n workflow from workflows/n8n_daily_content_pipeline.json"
echo "  - Configure Meta/TikTok API credentials in n8n UI"