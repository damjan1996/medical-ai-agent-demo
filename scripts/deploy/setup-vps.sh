#!/bin/bash

# =============================================================================
# VPS Setup Script for AI Pharmacy Assistant
# =============================================================================
# This script sets up a fresh Ubuntu 24.04 LTS server with all dependencies
# required to run the AI Pharmacy Assistant application.
#
# Usage: sudo bash setup-vps.sh
#
# Prerequisites:
#   - Ubuntu 24.04.3 LTS (or compatible)
#   - Root or sudo access
#   - Internet connection
# =============================================================================

set -e

# Configuration
APP_NAME="pharmacy-assistant"
APP_USER="pharmacy"
APP_DIR="/opt/${APP_NAME}"
LOG_DIR="/var/log/${APP_NAME}"
BACKUP_DIR="/var/backups/${APP_NAME}"
NODE_VERSION="20"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
check_root() {
    if [[ $EUID -ne 0 ]]; then
        log_error "This script must be run as root (use sudo)"
        exit 1
    fi
}

# Print banner
print_banner() {
    echo ""
    echo "=============================================="
    echo "  AI Pharmacy Assistant VPS Setup"
    echo "=============================================="
    echo ""
    log_info "Starting VPS setup..."
    log_info "OS: $(lsb_release -ds 2>/dev/null || cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
    log_info "Hostname: $(hostname)"
    log_info "IP Address: $(hostname -I | awk '{print $1}')"
    echo ""
}

# Update system packages
update_system() {
    log_info "Updating system packages..."
    apt-get update -y
    apt-get upgrade -y
    apt-get dist-upgrade -y
    log_success "System packages updated"
}

# Install essential packages
install_essentials() {
    log_info "Installing essential packages..."
    apt-get install -y \
        curl \
        wget \
        git \
        unzip \
        htop \
        vim \
        nano \
        ca-certificates \
        gnupg \
        lsb-release \
        software-properties-common \
        apt-transport-https \
        build-essential
    log_success "Essential packages installed"
}

# Install Docker
install_docker() {
    log_info "Installing Docker..."

    # Check if Docker is already installed
    if command -v docker &> /dev/null; then
        log_warning "Docker is already installed: $(docker --version)"
        return
    fi

    # Add Docker's official GPG key
    install -m 0755 -d /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
    chmod a+r /etc/apt/keyrings/docker.asc

    # Add Docker repository
    echo \
        "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
        $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
        tee /etc/apt/sources.list.d/docker.list > /dev/null

    # Install Docker packages
    apt-get update -y
    apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

    # Enable and start Docker
    systemctl enable docker
    systemctl start docker

    log_success "Docker installed: $(docker --version)"
}

# Install Node.js (for Prisma migrations)
install_nodejs() {
    log_info "Installing Node.js ${NODE_VERSION}..."

    # Check if Node.js is already installed
    if command -v node &> /dev/null; then
        CURRENT_VERSION=$(node --version)
        log_warning "Node.js is already installed: ${CURRENT_VERSION}"
        return
    fi

    # Install Node.js via NodeSource
    curl -fsSL https://deb.nodesource.com/setup_${NODE_VERSION}.x | bash -
    apt-get install -y nodejs

    # Install pnpm
    npm install -g pnpm

    log_success "Node.js installed: $(node --version)"
    log_success "pnpm installed: $(pnpm --version)"
}

# Install nginx
install_nginx() {
    log_info "Installing nginx..."

    # Check if nginx is already installed
    if command -v nginx &> /dev/null; then
        log_warning "nginx is already installed: $(nginx -v 2>&1)"
        return
    fi

    apt-get install -y nginx

    # Enable and start nginx
    systemctl enable nginx
    systemctl start nginx

    log_success "nginx installed: $(nginx -v 2>&1)"
}

# Install certbot for SSL
install_certbot() {
    log_info "Installing certbot for SSL certificates..."

    # Check if certbot is already installed
    if command -v certbot &> /dev/null; then
        log_warning "certbot is already installed: $(certbot --version)"
        return
    fi

    apt-get install -y certbot python3-certbot-nginx

    log_success "certbot installed: $(certbot --version)"
}

# Create application user
create_app_user() {
    log_info "Creating application user '${APP_USER}'..."

    # Check if user already exists
    if id "${APP_USER}" &>/dev/null; then
        log_warning "User '${APP_USER}' already exists"
    else
        useradd -r -s /bin/bash -m -d "/home/${APP_USER}" "${APP_USER}"
        log_success "User '${APP_USER}' created"
    fi

    # Add user to docker group
    usermod -aG docker "${APP_USER}"
    log_success "User '${APP_USER}' added to docker group"
}

# Create application directories
create_directories() {
    log_info "Creating application directories..."

    # Application directory
    mkdir -p "${APP_DIR}"
    mkdir -p "${APP_DIR}/data"
    mkdir -p "${APP_DIR}/backups"
    mkdir -p "${APP_DIR}/logs"
    mkdir -p "${APP_DIR}/ssl"

    # Log directory
    mkdir -p "${LOG_DIR}"

    # Backup directory
    mkdir -p "${BACKUP_DIR}"
    mkdir -p "${BACKUP_DIR}/postgres"
    mkdir -p "${BACKUP_DIR}/app"

    # Set ownership
    chown -R "${APP_USER}:${APP_USER}" "${APP_DIR}"
    chown -R "${APP_USER}:${APP_USER}" "${LOG_DIR}"
    chown -R "${APP_USER}:${APP_USER}" "${BACKUP_DIR}"

    # Set permissions
    chmod 755 "${APP_DIR}"
    chmod 755 "${LOG_DIR}"
    chmod 755 "${BACKUP_DIR}"

    log_success "Application directories created:"
    log_info "  - ${APP_DIR} (application)"
    log_info "  - ${LOG_DIR} (logs)"
    log_info "  - ${BACKUP_DIR} (backups)"
}

# Configure firewall (UFW)
configure_firewall() {
    log_info "Configuring firewall (UFW)..."

    # Install UFW if not present
    apt-get install -y ufw

    # Set default policies
    ufw default deny incoming
    ufw default allow outgoing

    # Allow SSH
    ufw allow ssh
    ufw allow 22/tcp

    # Allow HTTP and HTTPS
    ufw allow 80/tcp
    ufw allow 443/tcp

    # Allow application port (for direct access during development)
    ufw allow 3000/tcp

    # Enable UFW (non-interactive)
    echo "y" | ufw enable

    log_success "Firewall configured"
    ufw status verbose
}

# Create nginx configuration for the application
create_nginx_config() {
    log_info "Creating nginx configuration..."

    # Create nginx config file - supports multiple domains
    # Uses server_name with wildcards for flexibility before SSL is configured
    cat > /etc/nginx/sites-available/${APP_NAME} << 'EOF'
# =============================================================================
# Nginx Configuration for AI Pharmacy Assistant
# =============================================================================
# This configuration handles HTTP requests before SSL is configured.
# After DNS propagates, run configure-domain.sh to set up SSL with certbot.
# =============================================================================

# Upstream configuration for Next.js application
upstream pharmacy_backend {
    server 127.0.0.1:3000;
    keepalive 64;
}

# Connection upgrade map for WebSocket support
map $http_upgrade $connection_upgrade {
    default upgrade;
    '' close;
}

# HTTP server - handles all domains before SSL configuration
server {
    listen 80;
    listen [::]:80;

    # Accept requests for multiple domain configurations:
    # - your-domain.com (primary domain)
    # - www.your-domain.com (www subdomain)
    # - IP address direct access (for testing)
    server_name your-domain.com www.your-domain.com _;

    # For Let's Encrypt SSL verification
    location /.well-known/acme-challenge/ {
        root /var/www/html;
        allow all;
    }

    # Proxy all requests to the Next.js application
    location / {
        proxy_pass http://pharmacy_backend;
        proxy_http_version 1.1;

        # WebSocket support
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection $connection_upgrade;

        # Preserve client information
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;

        # Cache bypass for dynamic content
        proxy_cache_bypass $http_upgrade;

        # Timeout settings
        proxy_read_timeout 86400;
        proxy_connect_timeout 60s;
        proxy_send_timeout 60s;

        # Buffer settings for performance
        proxy_buffering on;
        proxy_buffer_size 4k;
        proxy_buffers 8 4k;
    }

    # Health check endpoint (no caching)
    location /api/health {
        proxy_pass http://pharmacy_backend;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_cache_bypass 1;
        add_header Cache-Control "no-store, no-cache, must-revalidate";
    }
}

# =============================================================================
# SSL Configuration Notes:
# =============================================================================
# After DNS propagation is confirmed, run:
#   sudo ./scripts/deploy/configure-domain.sh --domain <your-domain>
#
# This will:
# 1. Verify DNS points to this server
# 2. Obtain SSL certificate via Let's Encrypt
# 3. Update this nginx configuration for HTTPS
# 4. Set up automatic certificate renewal
#
# For manual SSL setup:
#   sudo certbot --nginx -d your-domain.com
# =============================================================================
EOF

    # Enable the site
    ln -sf /etc/nginx/sites-available/${APP_NAME} /etc/nginx/sites-enabled/

    # Remove default nginx site if it exists
    rm -f /etc/nginx/sites-enabled/default

    # Test nginx configuration
    nginx -t

    # Reload nginx
    systemctl reload nginx

    log_success "nginx configuration created and enabled"
}

# Create environment file template
create_env_template() {
    log_info "Creating environment file template..."

    cat > "${APP_DIR}/.env.template" << 'EOF'
# =============================================================================
# AI Pharmacy Assistant - Environment Configuration
# =============================================================================
# Copy this file to .env and fill in your values
# NEVER commit the .env file to version control!
# =============================================================================

# Node Environment
NODE_ENV=production

# Database Configuration
# PostgreSQL runs in Docker, this URL connects from the app container
DATABASE_URL=postgresql://pharmacy:YOUR_POSTGRES_PASSWORD@postgres:5432/pharmacy_assistant
DIRECT_URL=postgresql://pharmacy:YOUR_POSTGRES_PASSWORD@postgres:5432/pharmacy_assistant

# PostgreSQL Password (used by docker-compose)
POSTGRES_PASSWORD=YOUR_POSTGRES_PASSWORD

# Application URL
NEXT_PUBLIC_APP_URL=https://your-domain.com

# API Keys
# Anthropic (Claude AI)
ANTHROPIC_API_KEY=your_anthropic_api_key_here

# ElevenLabs (Voice Synthesis)
ELEVENLABS_API_KEY=your_elevenlabs_api_key_here

# Deepgram (Voice Transcription)
DEEPGRAM_API_KEY=your_deepgram_api_key_here

# Brevo (Email Service)
BREVO_API_KEY=your_brevo_api_key_here
EOF

    chown "${APP_USER}:${APP_USER}" "${APP_DIR}/.env.template"
    chmod 600 "${APP_DIR}/.env.template"

    log_success "Environment template created at ${APP_DIR}/.env.template"
}

# Create PostgreSQL backup script
create_backup_script() {
    log_info "Creating database backup script..."

    cat > "${APP_DIR}/backup-postgres.sh" << 'EOF'
#!/bin/bash
# PostgreSQL Backup Script for AI Pharmacy Assistant

set -e

BACKUP_DIR="/var/backups/pharmacy-assistant/postgres"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="${BACKUP_DIR}/pharmacy_assistant_${TIMESTAMP}.sql.gz"
CONTAINER_NAME="pharmacy-postgres"
RETENTION_DAYS=7

# Create backup
echo "Creating backup: ${BACKUP_FILE}"
docker exec ${CONTAINER_NAME} pg_dump -U pharmacy pharmacy_assistant | gzip > "${BACKUP_FILE}"

# Set permissions
chmod 600 "${BACKUP_FILE}"

# Remove old backups
echo "Removing backups older than ${RETENTION_DAYS} days..."
find "${BACKUP_DIR}" -name "*.sql.gz" -mtime +${RETENTION_DAYS} -delete

echo "Backup completed: ${BACKUP_FILE}"
EOF

    chmod +x "${APP_DIR}/backup-postgres.sh"
    chown "${APP_USER}:${APP_USER}" "${APP_DIR}/backup-postgres.sh"

    # Add cron job for daily backups (runs at 2 AM)
    (crontab -l 2>/dev/null | grep -v "backup-postgres.sh"; echo "0 2 * * * ${APP_DIR}/backup-postgres.sh >> ${LOG_DIR}/backup.log 2>&1") | crontab -

    log_success "Backup script created with daily cron job"
}

# Create systemd service for health monitoring
create_health_monitor() {
    log_info "Creating health monitoring service..."

    cat > /etc/systemd/system/${APP_NAME}-health.service << EOF
[Unit]
Description=AI Pharmacy Assistant Health Monitor
After=docker.service
Requires=docker.service

[Service]
Type=simple
User=${APP_USER}
WorkingDirectory=${APP_DIR}
ExecStart=/bin/bash -c 'while true; do \
    HEALTH=\$(docker inspect --format="{{.State.Health.Status}}" pharmacy-assistant 2>/dev/null || echo "unknown"); \
    if [ "\$HEALTH" != "healthy" ]; then \
        echo "[WARNING] App health: \$HEALTH"; \
    fi; \
    sleep 60; \
done'
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

    systemctl daemon-reload

    log_success "Health monitoring service created (not enabled by default)"
    log_info "To enable: systemctl enable --now ${APP_NAME}-health.service"
}

# Print post-setup instructions
print_instructions() {
    echo ""
    echo "=============================================="
    echo "           Setup Complete!"
    echo "=============================================="
    echo ""
    log_success "VPS is ready for deployment!"
    echo ""
    echo "Next steps:"
    echo ""
    echo "1. Clone the repository:"
    echo "   cd ${APP_DIR}"
    echo "   git clone https://github.com/your-org/pharmacy-assistant.git ."
    echo ""
    echo "2. Configure environment:"
    echo "   cp .env.template .env"
    echo "   nano .env  # Edit with your API keys"
    echo ""
    echo "3. Generate a secure PostgreSQL password:"
    echo "   openssl rand -base64 32"
    echo ""
    echo "4. Deploy the application:"
    echo "   docker compose up -d --build"
    echo ""
    echo "5. Run database migrations:"
    echo "   docker compose exec pharmacy-app npx prisma migrate deploy"
    echo ""
    echo "6. Configure SSL (after DNS propagation):"
    echo "   certbot --nginx -d your-domain.com"
    echo ""
    echo "Important paths:"
    echo "  - Application: ${APP_DIR}"
    echo "  - Logs: ${LOG_DIR}"
    echo "  - Backups: ${BACKUP_DIR}"
    echo "  - nginx config: /etc/nginx/sites-available/${APP_NAME}"
    echo ""
    echo "Useful commands:"
    echo "  - View app logs: docker compose logs -f"
    echo "  - Restart app: docker compose restart"
    echo "  - Check status: docker compose ps"
    echo "  - Manual backup: ${APP_DIR}/backup-postgres.sh"
    echo ""
    log_warning "Remember to configure your .env file with actual API keys!"
    log_warning "DNS propagation is required before SSL configuration!"
    echo ""
}

# Main execution
main() {
    check_root
    print_banner

    update_system
    install_essentials
    install_docker
    install_nodejs
    install_nginx
    install_certbot

    create_app_user
    create_directories
    configure_firewall
    create_nginx_config
    create_env_template
    create_backup_script
    create_health_monitor

    print_instructions
}

# Run main function
main "$@"
