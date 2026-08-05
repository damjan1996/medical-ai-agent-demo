#!/bin/bash

# =============================================================================
# Domain Configuration Script for AI Pharmacy Assistant
# =============================================================================
# This script handles domain and SSL configuration for the VPS deployment:
# - Checks DNS propagation for the target domain
# - Updates nginx configuration for the domain
# - Obtains SSL certificates via Let's Encrypt (certbot)
# - Verifies HTTPS access
#
# Usage:
#   Check DNS only:          ./configure-domain.sh --check
#   Configure domain:        sudo ./configure-domain.sh
#   Configure with domain:   sudo ./configure-domain.sh --domain demo-task.com
#   Force HTTP only:         sudo ./configure-domain.sh --no-ssl
#
# Prerequisites:
#   - VPS setup completed (run setup-vps.sh first)
#   - Application deployed and running
#   - DNS records pointing to this server
# =============================================================================

set -e

# Configuration
APP_NAME="pharmacy-assistant"
APP_DIR="/opt/${APP_NAME}"
DEFAULT_DOMAIN="your-domain.com"
FALLBACK_DOMAIN="demo-task.com"
VPS_IP="${VPS_IP:-203.0.113.10}"
APP_PORT=3000
NGINX_CONF="/etc/nginx/sites-available/${APP_NAME}"
NGINX_ENABLED="/etc/nginx/sites-enabled/${APP_NAME}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Timestamp
timestamp() {
    date "+%Y-%m-%d %H:%M:%S"
}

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

log_step() {
    echo -e "${CYAN}[STEP]${NC} $1"
}

# Print banner
print_banner() {
    echo ""
    echo "=============================================="
    echo "  AI Pharmacy Assistant Domain Configuration"
    echo "=============================================="
    echo ""
    log_info "Started at $(timestamp)"
    log_info "Target domain: ${DOMAIN}"
    log_info "VPS IP: ${VPS_IP}"
    echo ""
}

# Check if running as root (needed for nginx and certbot)
check_root() {
    if [[ "${CHECK_ONLY}" == "true" ]]; then
        return 0  # Don't need root for DNS check only
    fi

    if [[ $EUID -ne 0 ]]; then
        log_error "This script must be run as root (use sudo)"
        log_info "For DNS check only, use: ./configure-domain.sh --check"
        exit 1
    fi
}

# Check DNS propagation using multiple methods
check_dns() {
    log_step "Checking DNS propagation for ${DOMAIN}..."

    local dns_resolved="false"
    local resolved_ip=""

    # Method 1: Try using dig
    if command -v dig &>/dev/null; then
        resolved_ip=$(dig +short "${DOMAIN}" A 2>/dev/null | head -1)
        if [[ -n "${resolved_ip}" ]]; then
            dns_resolved="true"
        fi
    fi

    # Method 2: Try using host
    if [[ "${dns_resolved}" == "false" ]] && command -v host &>/dev/null; then
        resolved_ip=$(host "${DOMAIN}" 2>/dev/null | grep "has address" | head -1 | awk '{print $NF}')
        if [[ -n "${resolved_ip}" ]]; then
            dns_resolved="true"
        fi
    fi

    # Method 3: Try using getent
    if [[ "${dns_resolved}" == "false" ]] && command -v getent &>/dev/null; then
        resolved_ip=$(getent hosts "${DOMAIN}" 2>/dev/null | awk '{print $1}' | head -1)
        if [[ -n "${resolved_ip}" ]]; then
            dns_resolved="true"
        fi
    fi

    # Method 4: Try using curl to a DNS-over-HTTPS service
    if [[ "${dns_resolved}" == "false" ]] && command -v curl &>/dev/null; then
        local dns_response
        dns_response=$(curl -sf "https://dns.google/resolve?name=${DOMAIN}&type=A" 2>/dev/null)
        if [[ -n "${dns_response}" ]]; then
            # Check if status is 0 (NOERROR) and has Answer section
            local status
            status=$(echo "${dns_response}" | grep -o '"Status":[0-9]*' | cut -d: -f2)
            if [[ "${status}" == "0" ]]; then
                resolved_ip=$(echo "${dns_response}" | grep -o '"data":"[^"]*"' | head -1 | cut -d'"' -f4)
                if [[ -n "${resolved_ip}" ]]; then
                    dns_resolved="true"
                fi
            fi
        fi
    fi

    # Evaluate results
    if [[ "${dns_resolved}" == "true" ]]; then
        log_success "DNS resolved: ${DOMAIN} -> ${resolved_ip}"

        # Verify it points to our VPS
        if [[ "${resolved_ip}" == "${VPS_IP}" ]]; then
            log_success "DNS correctly points to VPS IP (${VPS_IP})"
            DNS_READY="true"
        else
            log_warning "DNS resolves to ${resolved_ip}, but VPS IP is ${VPS_IP}"
            log_warning "This may be intentional (CDN, load balancer) or a misconfiguration"
            DNS_READY="true"  # Still proceed, might be intentional
        fi
    else
        log_warning "DNS not propagated for ${DOMAIN}"
        log_info "Expected: ${DOMAIN} -> ${VPS_IP}"
        DNS_READY="false"
    fi

    return 0
}

# Check alternative domains
check_alternative_domains() {
    log_step "Checking alternative domain configurations..."

    local domains_to_check=("your-domain.com" "www.your-domain.com")
    local available_domains=()

    for domain in "${domains_to_check[@]}"; do
        local resolved_ip=""

        # Use curl to DNS-over-HTTPS as most reliable method
        if command -v curl &>/dev/null; then
            local dns_response
            dns_response=$(curl -sf "https://dns.google/resolve?name=${domain}&type=A" 2>/dev/null)
            if [[ -n "${dns_response}" ]]; then
                local status
                status=$(echo "${dns_response}" | grep -o '"Status":[0-9]*' | cut -d: -f2)
                if [[ "${status}" == "0" ]]; then
                    resolved_ip=$(echo "${dns_response}" | grep -o '"data":"[^"]*"' | head -1 | cut -d'"' -f4)
                fi
            fi
        fi

        if [[ -n "${resolved_ip}" ]]; then
            if [[ "${resolved_ip}" == "${VPS_IP}" ]]; then
                log_success "  ${domain} -> ${resolved_ip} (correct)"
                available_domains+=("${domain}")
            else
                log_warning "  ${domain} -> ${resolved_ip} (different IP)"
            fi
        else
            log_info "  ${domain} -> NOT RESOLVED"
        fi
    done

    if [[ ${#available_domains[@]} -gt 0 ]]; then
        echo ""
        log_info "Available domains pointing to VPS:"
        for d in "${available_domains[@]}"; do
            echo "    - ${d}"
        done

        # Suggest the first available domain
        if [[ "${DOMAIN}" != "${available_domains[0]}" ]] && [[ "${DNS_READY}" != "true" ]]; then
            echo ""
            log_info "Recommended: Use '${available_domains[0]}' instead"
            log_info "Run: sudo ./configure-domain.sh --domain ${available_domains[0]}"
            SUGGESTED_DOMAIN="${available_domains[0]}"
        fi
    else
        log_warning "No domains currently point to VPS IP ${VPS_IP}"
        log_info "Please configure DNS A records to point to ${VPS_IP}"
    fi
}

# Create nginx configuration
create_nginx_config() {
    log_step "Creating nginx configuration for ${DOMAIN}..."

    # Backup existing config if present
    if [[ -f "${NGINX_CONF}" ]]; then
        cp "${NGINX_CONF}" "${NGINX_CONF}.backup.$(date +%Y%m%d_%H%M%S)"
        log_info "Backed up existing nginx config"
    fi

    # Create new nginx configuration
    cat > "${NGINX_CONF}" << EOF
# =============================================================================
# Nginx Configuration for AI Pharmacy Assistant
# Domain: ${DOMAIN}
# Generated: $(timestamp)
# =============================================================================

# Upstream configuration for Next.js application
upstream pharmacy_backend {
    server 127.0.0.1:${APP_PORT};
    keepalive 64;
}

# HTTP server - redirects to HTTPS when SSL is configured
server {
    listen 80;
    listen [::]:80;
    server_name ${DOMAIN}${INCLUDE_WWW};

    # For Let's Encrypt SSL verification
    location /.well-known/acme-challenge/ {
        root /var/www/html;
        allow all;
    }

    # Proxy all requests to the application
    location / {
        proxy_pass http://pharmacy_backend;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
        proxy_cache_bypass \$http_upgrade;
        proxy_read_timeout 86400;
        proxy_connect_timeout 60s;
        proxy_send_timeout 60s;

        # WebSocket support for hot reload (development) and real-time features
        proxy_set_header Connection \$connection_upgrade;
    }
}

# Connection upgrade map for WebSocket
map \$http_upgrade \$connection_upgrade {
    default upgrade;
    '' close;
}
EOF

    # Enable the site
    ln -sf "${NGINX_CONF}" "${NGINX_ENABLED}"

    # Remove default site if exists
    rm -f /etc/nginx/sites-enabled/default

    # Test nginx configuration
    if nginx -t 2>/dev/null; then
        log_success "Nginx configuration is valid"
    else
        log_error "Nginx configuration has errors:"
        nginx -t
        exit 1
    fi

    # Reload nginx
    systemctl reload nginx
    log_success "Nginx configuration applied and reloaded"
}

# Obtain SSL certificate using certbot
obtain_ssl_certificate() {
    log_step "Obtaining SSL certificate for ${DOMAIN}..."

    # Check if certbot is installed
    if ! command -v certbot &>/dev/null; then
        log_error "Certbot is not installed. Please run setup-vps.sh first."
        exit 1
    fi

    # Determine domains to include in certificate
    local cert_domains="-d ${DOMAIN}"

    # Add www subdomain if using apex domain
    if [[ "${DOMAIN}" == "demo-task.com" ]]; then
        cert_domains="${cert_domains} -d www.${DOMAIN}"
        log_info "Including www.${DOMAIN} in certificate"
    fi

    # Run certbot
    log_info "Running certbot..."
    certbot --nginx ${cert_domains} --non-interactive --agree-tos --email admin@${DOMAIN} --redirect

    if [[ $? -eq 0 ]]; then
        log_success "SSL certificate obtained successfully"
    else
        log_warning "Certbot encountered issues - checking certificate status..."

        # Check if certificate was obtained anyway
        if [[ -d "/etc/letsencrypt/live/${DOMAIN}" ]]; then
            log_success "Certificate files exist at /etc/letsencrypt/live/${DOMAIN}"
        else
            log_error "Failed to obtain SSL certificate"
            log_info "You can try manually: sudo certbot --nginx -d ${DOMAIN}"
            return 1
        fi
    fi
}

# Verify HTTPS access
verify_https_access() {
    log_step "Verifying HTTPS access..."

    local max_attempts=5
    local attempt=1
    local wait_time=3

    while [[ ${attempt} -le ${max_attempts} ]]; do
        # Test HTTPS connection
        local https_status
        https_status=$(curl -sf -o /dev/null -w "%{http_code}" "https://${DOMAIN}/" 2>/dev/null || echo "000")

        if [[ "${https_status}" == "200" ]] || [[ "${https_status}" == "307" ]] || [[ "${https_status}" == "308" ]]; then
            log_success "HTTPS access verified: https://${DOMAIN}/ (status: ${https_status})"

            # Test SSL certificate
            local ssl_info
            ssl_info=$(curl -vI "https://${DOMAIN}/" 2>&1 | grep -i "SSL certificate verify ok" || echo "")
            if [[ -n "${ssl_info}" ]]; then
                log_success "SSL certificate verification passed"
            fi

            return 0
        fi

        log_info "Attempt ${attempt}/${max_attempts} - HTTPS status: ${https_status}, waiting ${wait_time}s..."
        sleep ${wait_time}
        ((attempt++))
    done

    log_warning "HTTPS verification could not confirm access"
    log_info "This may be normal if DNS is still propagating globally"
    log_info "Try accessing https://${DOMAIN}/ in your browser"
}

# Print summary
print_summary() {
    echo ""
    echo "=============================================="
    echo "           Configuration Summary"
    echo "=============================================="
    echo ""

    if [[ "${CHECK_ONLY}" == "true" ]]; then
        echo "DNS Check Results:"
        echo "  Primary domain (${DEFAULT_DOMAIN}): ${DNS_READY}"
        if [[ -n "${SUGGESTED_DOMAIN}" ]]; then
            echo "  Suggested domain: ${SUGGESTED_DOMAIN}"
        fi
        echo ""
        echo "To configure with a specific domain:"
        echo "  sudo ./configure-domain.sh --domain ${SUGGESTED_DOMAIN:-demo-task.com}"
        return
    fi

    echo "Domain: ${DOMAIN}"
    echo "SSL: ${SSL_CONFIGURED:-not configured}"
    echo ""

    if [[ "${SSL_CONFIGURED}" == "true" ]]; then
        echo "Access your application at:"
        echo "  https://${DOMAIN}/"
        echo ""
        echo "SSL certificate renewal is automatic via certbot timer."
        echo "Check renewal status: sudo certbot certificates"
    else
        echo "Access your application at:"
        echo "  http://${DOMAIN}/"
        echo ""
        echo "To add SSL later, run:"
        echo "  sudo certbot --nginx -d ${DOMAIN}"
    fi

    echo ""
    log_info "Configuration completed at $(timestamp)"
}

# Parse command line arguments
parse_args() {
    DOMAIN="${DEFAULT_DOMAIN}"
    CHECK_ONLY="false"
    NO_SSL="false"
    INCLUDE_WWW=""

    while [[ $# -gt 0 ]]; do
        case $1 in
            --domain|-d)
                DOMAIN="$2"
                shift 2
                ;;
            --check|-c)
                CHECK_ONLY="true"
                shift
                ;;
            --no-ssl)
                NO_SSL="true"
                shift
                ;;
            --with-www)
                INCLUDE_WWW=" www.${DOMAIN}"
                shift
                ;;
            --help|-h)
                echo "Usage: $0 [OPTIONS]"
                echo ""
                echo "Domain and SSL configuration for AI Pharmacy Assistant"
                echo ""
                echo "Options:"
                echo "  -d, --domain DOMAIN   Specify domain to configure (default: ${DEFAULT_DOMAIN})"
                echo "  -c, --check           Only check DNS propagation, don't configure"
                echo "  --no-ssl              Configure nginx without SSL (HTTP only)"
                echo "  --with-www            Include www subdomain in configuration"
                echo "  -h, --help            Show this help message"
                echo ""
                echo "Examples:"
                echo "  $0 --check                          # Check DNS status"
                echo "  sudo $0                             # Configure default domain with SSL"
                echo "  sudo $0 --domain demo-task.com      # Configure specific domain"
                echo "  sudo $0 --no-ssl                    # HTTP only (no SSL)"
                exit 0
                ;;
            *)
                log_warning "Unknown option: $1"
                shift
                ;;
        esac
    done
}

# Main function
main() {
    parse_args "$@"
    print_banner
    check_root

    # Check DNS
    check_dns
    check_alternative_domains

    # If check only, stop here
    if [[ "${CHECK_ONLY}" == "true" ]]; then
        print_summary
        exit 0
    fi

    # Warn if DNS not ready
    if [[ "${DNS_READY}" != "true" ]]; then
        echo ""
        log_warning "DNS is not propagated for ${DOMAIN}"
        log_info "SSL certificate will fail if DNS is not configured."
        echo ""
        read -p "Do you want to continue anyway? (y/N) " -n 1 -r
        echo ""
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            log_info "Aborted. Please configure DNS first."
            exit 0
        fi
    fi

    # Configure nginx
    create_nginx_config

    # Obtain SSL certificate (unless --no-ssl)
    if [[ "${NO_SSL}" != "true" ]]; then
        if obtain_ssl_certificate; then
            SSL_CONFIGURED="true"
        else
            SSL_CONFIGURED="false"
            log_warning "Continuing without SSL"
        fi
    else
        SSL_CONFIGURED="false"
        log_info "Skipping SSL configuration (--no-ssl specified)"
    fi

    # Verify access
    if [[ "${SSL_CONFIGURED}" == "true" ]]; then
        verify_https_access
    else
        # Verify HTTP access
        local http_status
        http_status=$(curl -sf -o /dev/null -w "%{http_code}" "http://${DOMAIN}/" 2>/dev/null || echo "000")
        if [[ "${http_status}" == "200" ]] || [[ "${http_status}" == "307" ]]; then
            log_success "HTTP access verified: http://${DOMAIN}/"
        else
            log_warning "HTTP access check returned status: ${http_status}"
        fi
    fi

    print_summary
}

# Run main function
main "$@"
