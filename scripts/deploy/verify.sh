#!/bin/bash

# =============================================================================
# Verification Script for AI Pharmacy Assistant
# =============================================================================
# This script performs comprehensive post-deployment verification:
# - Container health checks
# - Service connectivity tests
# - Database verification
# - Application endpoint tests
# - Resource usage monitoring
# - Log analysis for errors
#
# Usage:
#   Basic verification:     ./verify.sh
#   Verbose mode:           ./verify.sh --verbose
#   Include log analysis:   ./verify.sh --logs
#   Full verification:      ./verify.sh --full
#
# Prerequisites:
#   - Application deployed via deploy.sh
#   - Docker containers running
# =============================================================================

set -e

# Configuration
APP_NAME="pharmacy-assistant"
APP_DIR="/opt/${APP_NAME}"
LOG_DIR="/var/log/${APP_NAME}"
VERIFY_LOG="${LOG_DIR}/verify.log"
APP_CONTAINER="pharmacy-assistant"
DB_CONTAINER="pharmacy-postgres"
APP_PORT=3000
HEALTH_ENDPOINT="/api/auth/session"
DB_USER="pharmacy"
DB_NAME="pharmacy_assistant"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

# Counters for verification results
CHECKS_PASSED=0
CHECKS_FAILED=0
CHECKS_WARNED=0

# Timestamp for logging
timestamp() {
    date "+%Y-%m-%d %H:%M:%S"
}

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
    echo "[$(timestamp)] [INFO] $1" >> "${VERIFY_LOG}" 2>/dev/null || true
}

log_success() {
    echo -e "${GREEN}[PASS]${NC} $1"
    echo "[$(timestamp)] [PASS] $1" >> "${VERIFY_LOG}" 2>/dev/null || true
    ((CHECKS_PASSED++))
}

log_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
    echo "[$(timestamp)] [WARN] $1" >> "${VERIFY_LOG}" 2>/dev/null || true
    ((CHECKS_WARNED++))
}

log_error() {
    echo -e "${RED}[FAIL]${NC} $1"
    echo "[$(timestamp)] [FAIL] $1" >> "${VERIFY_LOG}" 2>/dev/null || true
    ((CHECKS_FAILED++))
}

log_section() {
    echo ""
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}  $1${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

# Print banner
print_banner() {
    echo ""
    echo "=============================================="
    echo "  🔍 AI Pharmacy Assistant Verification"
    echo "=============================================="
    echo ""
    log_info "Starting verification at $(timestamp)"
    echo ""
}

# Check if Docker is available
verify_docker() {
    log_section "Docker Verification"

    # Check Docker daemon
    if docker info &>/dev/null; then
        log_success "Docker daemon is running"
    else
        log_error "Docker daemon is not running"
        return 1
    fi

    # Check Docker Compose
    if docker compose version &>/dev/null; then
        log_success "Docker Compose is available"
    else
        log_error "Docker Compose is not available"
        return 1
    fi
}

# Verify containers are running
verify_containers() {
    log_section "Container Status"

    cd "${APP_DIR}" 2>/dev/null || {
        log_error "Cannot access application directory: ${APP_DIR}"
        return 1
    }

    # Check application container
    local app_status
    app_status=$(docker compose ps --format "{{.State}}" ${APP_CONTAINER} 2>/dev/null || echo "not found")

    if [[ "${app_status}" == "running" ]]; then
        log_success "Application container is running"

        # Check container health if available
        local health
        health=$(docker inspect --format='{{.State.Health.Status}}' "${APP_CONTAINER}" 2>/dev/null || echo "none")
        if [[ "${health}" == "healthy" ]]; then
            log_success "Application container health: healthy"
        elif [[ "${health}" == "unhealthy" ]]; then
            log_error "Application container health: unhealthy"
        elif [[ "${health}" == "starting" ]]; then
            log_warning "Application container health: starting (still initializing)"
        else
            log_info "Application container has no health check configured"
        fi
    else
        log_error "Application container is not running (status: ${app_status})"
    fi

    # Check PostgreSQL container
    local db_status
    db_status=$(docker compose ps --format "{{.State}}" postgres 2>/dev/null || echo "not found")

    if [[ "${db_status}" == "running" ]]; then
        log_success "PostgreSQL container is running"

        # Check database health
        local db_health
        db_health=$(docker inspect --format='{{.State.Health.Status}}' "${DB_CONTAINER}" 2>/dev/null || echo "none")
        if [[ "${db_health}" == "healthy" ]]; then
            log_success "PostgreSQL container health: healthy"
        elif [[ "${db_health}" == "unhealthy" ]]; then
            log_error "PostgreSQL container health: unhealthy"
        fi
    else
        log_error "PostgreSQL container is not running (status: ${db_status})"
    fi

    # Show container resource usage if verbose
    if [[ "${VERBOSE}" == "true" ]]; then
        echo ""
        log_info "Container resource usage:"
        docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.NetIO}}" 2>/dev/null || true
    fi
}

# Verify database connectivity
verify_database() {
    log_section "Database Verification"

    cd "${APP_DIR}" 2>/dev/null || return 1

    # Check if PostgreSQL is accepting connections
    if docker compose exec -T postgres pg_isready -U "${DB_USER}" -d "${DB_NAME}" &>/dev/null; then
        log_success "PostgreSQL is accepting connections"
    else
        log_error "PostgreSQL is not accepting connections"
        return 1
    fi

    # Verify database exists
    local db_exists
    db_exists=$(docker compose exec -T postgres psql -U "${DB_USER}" -d "${DB_NAME}" -c "SELECT 1" 2>/dev/null | grep -c "1 row" || echo "0")

    if [[ "${db_exists}" -gt 0 ]]; then
        log_success "Database '${DB_NAME}' is accessible"
    else
        log_error "Cannot connect to database '${DB_NAME}'"
    fi

    # Check table count (indicates migrations have run)
    if [[ "${VERBOSE}" == "true" ]]; then
        local table_count
        table_count=$(docker compose exec -T postgres psql -U "${DB_USER}" -d "${DB_NAME}" -t -c "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public'" 2>/dev/null | tr -d ' ')

        if [[ -n "${table_count}" ]] && [[ "${table_count}" -gt 0 ]]; then
            log_info "Database has ${table_count} tables in public schema"
        else
            log_warning "Database appears to be empty (no tables found)"
        fi
    fi
}

# Verify application endpoints
verify_endpoints() {
    log_section "Endpoint Verification"

    local base_url="http://localhost:${APP_PORT}"

    # Test health endpoint
    local health_response
    local health_status
    health_status=$(curl -sf -o /dev/null -w "%{http_code}" "${base_url}${HEALTH_ENDPOINT}" 2>/dev/null || echo "000")

    if [[ "${health_status}" == "200" ]]; then
        log_success "Health endpoint responding (${HEALTH_ENDPOINT})"
    elif [[ "${health_status}" == "000" ]]; then
        log_error "Health endpoint not reachable (connection refused)"
    else
        log_warning "Health endpoint returned status ${health_status}"
    fi

    # Test main page
    local main_status
    main_status=$(curl -sf -o /dev/null -w "%{http_code}" "${base_url}/" 2>/dev/null || echo "000")

    if [[ "${main_status}" == "200" ]] || [[ "${main_status}" == "307" ]] || [[ "${main_status}" == "308" ]]; then
        log_success "Main page accessible (status: ${main_status})"
    elif [[ "${main_status}" == "000" ]]; then
        log_error "Main page not reachable"
    else
        log_warning "Main page returned status ${main_status}"
    fi

    # Test locale pages
    for locale in "de" "en" "he"; do
        local locale_status
        locale_status=$(curl -sf -o /dev/null -w "%{http_code}" "${base_url}/${locale}" 2>/dev/null || echo "000")

        if [[ "${locale_status}" == "200" ]]; then
            log_success "Locale page /${locale} accessible"
        elif [[ "${locale_status}" != "000" ]]; then
            log_warning "Locale page /${locale} returned status ${locale_status}"
        fi
    done

    # Test API endpoints if verbose
    if [[ "${VERBOSE}" == "true" ]]; then
        echo ""
        log_info "Testing additional API endpoints..."

        local api_endpoints=("/de/chat" "/de/voice" "/de/auth/login")
        for endpoint in "${api_endpoints[@]}"; do
            local status
            status=$(curl -sf -o /dev/null -w "%{http_code}" "${base_url}${endpoint}" 2>/dev/null || echo "000")
            if [[ "${status}" == "200" ]]; then
                log_info "  ${endpoint}: OK (${status})"
            else
                log_warning "  ${endpoint}: ${status}"
            fi
        done
    fi
}

# Verify nginx (if configured)
verify_nginx() {
    log_section "Nginx Verification"

    # Check if nginx is installed
    if ! command -v nginx &>/dev/null; then
        log_info "Nginx is not installed (direct access mode)"
        return 0
    fi

    # Check nginx status
    if systemctl is-active --quiet nginx; then
        log_success "Nginx service is running"
    else
        log_warning "Nginx service is not running"
        return 0
    fi

    # Check nginx configuration
    if nginx -t &>/dev/null; then
        log_success "Nginx configuration is valid"
    else
        log_error "Nginx configuration has errors"
        nginx -t 2>&1 | head -5
    fi

    # Check if site is enabled
    if [[ -L "/etc/nginx/sites-enabled/${APP_NAME}" ]]; then
        log_success "Application site is enabled in nginx"
    else
        log_warning "Application site config not found in nginx"
    fi
}

# Verify SSL certificates
verify_ssl() {
    log_section "SSL Verification"

    local domain="your-domain.com"

    # Check for Let's Encrypt certificates
    if [[ -d "/etc/letsencrypt/live/${domain}" ]]; then
        log_success "SSL certificates found for ${domain}"

        # Check certificate expiry
        local expiry
        expiry=$(openssl x509 -enddate -noout -in "/etc/letsencrypt/live/${domain}/cert.pem" 2>/dev/null | cut -d= -f2)

        if [[ -n "${expiry}" ]]; then
            log_info "Certificate expires: ${expiry}"

            # Check if expiring soon (within 30 days)
            local expiry_epoch
            expiry_epoch=$(date -d "${expiry}" +%s 2>/dev/null || echo "0")
            local now_epoch
            now_epoch=$(date +%s)
            local days_until_expiry=$(( (expiry_epoch - now_epoch) / 86400 ))

            if [[ ${days_until_expiry} -lt 30 ]]; then
                log_warning "Certificate expires in ${days_until_expiry} days - consider renewal"
            else
                log_success "Certificate valid for ${days_until_expiry} more days"
            fi
        fi
    else
        log_info "No SSL certificates found (HTTP mode or DNS not configured)"
    fi
}

# Check resource usage
verify_resources() {
    log_section "Resource Usage"

    # Check disk usage
    local disk_usage
    disk_usage=$(df -h "${APP_DIR}" 2>/dev/null | awk 'NR==2 {print $5}' | tr -d '%')

    if [[ -n "${disk_usage}" ]]; then
        if [[ ${disk_usage} -lt 80 ]]; then
            log_success "Disk usage: ${disk_usage}%"
        elif [[ ${disk_usage} -lt 90 ]]; then
            log_warning "Disk usage: ${disk_usage}% (consider cleanup)"
        else
            log_error "Disk usage: ${disk_usage}% (critical - immediate cleanup needed)"
        fi
    fi

    # Check memory usage
    local mem_usage
    mem_usage=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

    if [[ -n "${mem_usage}" ]]; then
        if [[ ${mem_usage} -lt 80 ]]; then
            log_success "Memory usage: ${mem_usage}%"
        elif [[ ${mem_usage} -lt 90 ]]; then
            log_warning "Memory usage: ${mem_usage}% (monitor closely)"
        else
            log_error "Memory usage: ${mem_usage}% (critical)"
        fi
    fi

    # Check Docker disk usage if verbose
    if [[ "${VERBOSE}" == "true" ]]; then
        echo ""
        log_info "Docker disk usage:"
        docker system df 2>/dev/null || true
    fi
}

# Analyze logs for errors
verify_logs() {
    log_section "Log Analysis"

    cd "${APP_DIR}" 2>/dev/null || return 1

    # Get recent application logs
    local app_errors
    app_errors=$(docker compose logs --tail=100 ${APP_CONTAINER} 2>/dev/null | grep -ic "error\|exception\|fatal" || echo "0")

    if [[ "${app_errors}" -eq 0 ]]; then
        log_success "No errors found in recent application logs"
    elif [[ "${app_errors}" -lt 5 ]]; then
        log_warning "Found ${app_errors} error(s) in recent application logs"
    else
        log_error "Found ${app_errors} error(s) in recent application logs"
    fi

    # Get recent database logs
    local db_errors
    db_errors=$(docker compose logs --tail=100 postgres 2>/dev/null | grep -ic "error\|fatal\|panic" || echo "0")

    if [[ "${db_errors}" -eq 0 ]]; then
        log_success "No errors found in recent database logs"
    else
        log_warning "Found ${db_errors} error(s) in recent database logs"
    fi

    # Show recent errors if requested
    if [[ "${SHOW_LOGS}" == "true" ]] && [[ "${app_errors}" -gt 0 ]]; then
        echo ""
        log_info "Recent application errors:"
        docker compose logs --tail=100 ${APP_CONTAINER} 2>/dev/null | grep -i "error\|exception" | tail -10
    fi
}

# Print verification summary
print_summary() {
    local total_checks=$((CHECKS_PASSED + CHECKS_FAILED + CHECKS_WARNED))

    echo ""
    echo "=============================================="
    echo "           Verification Summary"
    echo "=============================================="
    echo ""
    echo -e "  ${GREEN}Passed:${NC}   ${CHECKS_PASSED}"
    echo -e "  ${YELLOW}Warnings:${NC} ${CHECKS_WARNED}"
    echo -e "  ${RED}Failed:${NC}   ${CHECKS_FAILED}"
    echo "  ────────────────────"
    echo "  Total:    ${total_checks}"
    echo ""

    if [[ ${CHECKS_FAILED} -eq 0 ]]; then
        if [[ ${CHECKS_WARNED} -eq 0 ]]; then
            echo -e "${GREEN}✅ All verification checks passed!${NC}"
        else
            echo -e "${YELLOW}⚠️  Verification completed with warnings${NC}"
        fi
    else
        echo -e "${RED}❌ Verification failed with ${CHECKS_FAILED} error(s)${NC}"
        echo ""
        log_info "Troubleshooting tips:"
        echo "  - Check container logs: docker compose logs -f"
        echo "  - Restart containers:   docker compose restart"
        echo "  - Check environment:    cat ${APP_DIR}/.env"
        echo "  - Run rollback:         ./rollback.sh"
    fi

    echo ""
    log_info "Verification completed at $(timestamp)"
    log_info "Full log available at: ${VERIFY_LOG}"
    echo ""

    # Return exit code based on failures
    [[ ${CHECKS_FAILED} -eq 0 ]]
}

# Parse command line arguments
parse_args() {
    VERBOSE="false"
    SHOW_LOGS="false"

    while [[ $# -gt 0 ]]; do
        case $1 in
            --verbose|-v)
                VERBOSE="true"
                shift
                ;;
            --logs|-l)
                SHOW_LOGS="true"
                shift
                ;;
            --full|-f)
                VERBOSE="true"
                SHOW_LOGS="true"
                shift
                ;;
            --help|-h)
                echo "Usage: $0 [OPTIONS]"
                echo ""
                echo "Post-deployment verification for AI Pharmacy Assistant"
                echo ""
                echo "Options:"
                echo "  -v, --verbose    Show detailed information"
                echo "  -l, --logs       Include log analysis with error output"
                echo "  -f, --full       Full verification (verbose + logs)"
                echo "  -h, --help       Show this help message"
                echo ""
                echo "Examples:"
                echo "  $0                 # Quick verification"
                echo "  $0 --verbose       # Detailed verification"
                echo "  $0 --full          # Complete verification with logs"
                exit 0
                ;;
            *)
                log_warning "Unknown option: $1"
                shift
                ;;
        esac
    done
}

# Main verification function
main() {
    parse_args "$@"
    print_banner

    # Create log directory if needed
    mkdir -p "$(dirname "${VERIFY_LOG}")" 2>/dev/null || true

    # Run verifications (continue even if individual checks fail)
    set +e

    verify_docker
    verify_containers
    verify_database
    verify_endpoints
    verify_nginx
    verify_ssl
    verify_resources

    if [[ "${SHOW_LOGS}" == "true" ]] || [[ "${VERBOSE}" == "true" ]]; then
        verify_logs
    fi

    set -e

    # Print summary and exit with appropriate code
    print_summary
}

# Run main function
main "$@"
