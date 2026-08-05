#!/bin/bash

# =============================================================================
# Deployment Script for AI Pharmacy Assistant
# =============================================================================
# This script handles full deployment of the application:
# - Clone or update repository
# - Build Docker containers
# - Run database migrations
# - Start the application
#
# Usage:
#   First deployment:  ./deploy.sh
#   Update deployment: ./deploy.sh --update
#   Force rebuild:     ./deploy.sh --rebuild
#
# Prerequisites:
#   - VPS setup completed (run setup-vps.sh first)
#   - .env file configured with API keys
#   - Git credentials configured (for private repos)
# =============================================================================

set -e

# Configuration
APP_NAME="pharmacy-assistant"
APP_DIR="/opt/${APP_NAME}"
LOG_DIR="/var/log/${APP_NAME}"
REPO_URL="https://github.com/your-org/pharmacy-assistant.git"
BRANCH="master"
DEPLOY_LOG="${LOG_DIR}/deploy.log"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Timestamp for logging
timestamp() {
    date "+%Y-%m-%d %H:%M:%S"
}

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
    echo "[$(timestamp)] [INFO] $1" >> "${DEPLOY_LOG}" 2>/dev/null || true
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
    echo "[$(timestamp)] [SUCCESS] $1" >> "${DEPLOY_LOG}" 2>/dev/null || true
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
    echo "[$(timestamp)] [WARNING] $1" >> "${DEPLOY_LOG}" 2>/dev/null || true
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
    echo "[$(timestamp)] [ERROR] $1" >> "${DEPLOY_LOG}" 2>/dev/null || true
}

log_step() {
    echo -e "${CYAN}[STEP]${NC} $1"
    echo "[$(timestamp)] [STEP] $1" >> "${DEPLOY_LOG}" 2>/dev/null || true
}

# Print banner
print_banner() {
    echo ""
    echo "=============================================="
    echo "  🚀 AI Pharmacy Assistant Deployer"
    echo "=============================================="
    echo ""
    log_info "Starting deployment at $(timestamp)"
    log_info "Application directory: ${APP_DIR}"
    echo ""
}

# Check prerequisites
check_prerequisites() {
    log_step "Checking prerequisites..."

    # Check if Docker is installed
    if ! command -v docker &> /dev/null; then
        log_error "Docker is not installed. Run setup-vps.sh first."
        exit 1
    fi

    # Check if docker compose is available
    if ! docker compose version &> /dev/null; then
        log_error "Docker Compose is not installed. Run setup-vps.sh first."
        exit 1
    fi

    # Check if git is installed
    if ! command -v git &> /dev/null; then
        log_error "Git is not installed. Run setup-vps.sh first."
        exit 1
    fi

    # Check if app directory exists
    if [[ ! -d "${APP_DIR}" ]]; then
        log_error "Application directory ${APP_DIR} does not exist. Run setup-vps.sh first."
        exit 1
    fi

    log_success "All prerequisites met"
}

# Check if this is a first deployment or update
check_deployment_type() {
    if [[ -d "${APP_DIR}/.git" ]]; then
        DEPLOYMENT_TYPE="update"
        log_info "Detected existing deployment - will update"
    else
        DEPLOYMENT_TYPE="fresh"
        log_info "No existing deployment found - will do fresh install"
    fi
}

# Clone repository for fresh deployment
clone_repository() {
    log_step "📥 Cloning repository..."

    cd "${APP_DIR}"

    # Check if directory is empty or contains only hidden files
    if [[ -n "$(ls -A 2>/dev/null)" ]]; then
        log_warning "Directory is not empty, checking for git repo..."
        if [[ -d ".git" ]]; then
            log_info "Git repository already exists, will pull instead"
            return 0
        else
            log_error "Directory contains files but is not a git repository"
            log_error "Please clean ${APP_DIR} manually or run with --force"
            exit 1
        fi
    fi

    # Clone the repository
    git clone --depth 1 --branch "${BRANCH}" "${REPO_URL}" .

    log_success "Repository cloned successfully"
}

# Update existing repository
update_repository() {
    log_step "📥 Pulling latest changes..."

    cd "${APP_DIR}"

    # Fetch all branches
    git fetch origin

    # Check for local changes
    if [[ -n "$(git status --porcelain)" ]]; then
        log_warning "Local changes detected"
        log_info "Stashing local changes..."
        git stash push -m "Auto-stash before deployment $(timestamp)"
    fi

    # Pull latest changes
    git checkout "${BRANCH}"
    git pull origin "${BRANCH}"

    log_success "Repository updated to latest version"
    git log -1 --pretty=format:"  Commit: %h - %s (%cr)" --abbrev-commit
    echo ""
}

# Check environment configuration
check_environment() {
    log_step "🔧 Checking environment configuration..."

    cd "${APP_DIR}"

    if [[ ! -f ".env" ]]; then
        if [[ -f ".env.template" ]]; then
            log_error ".env file not found!"
            log_info "Please create it from the template:"
            log_info "  cp .env.template .env"
            log_info "  nano .env  # Configure your API keys"
            exit 1
        elif [[ -f ".env.production.example" ]]; then
            log_error ".env file not found!"
            log_info "Please create it from the example:"
            log_info "  cp .env.production.example .env"
            log_info "  nano .env  # Configure your API keys"
            exit 1
        else
            log_error ".env file not found and no template available!"
            exit 1
        fi
    fi

    # Check for required environment variables
    local required_vars=("DATABASE_URL" "ANTHROPIC_API_KEY")
    local missing_vars=()

    for var in "${required_vars[@]}"; do
        if ! grep -q "^${var}=" ".env" || grep -q "^${var}=your_" ".env" || grep -q "^${var}=YOUR_" ".env"; then
            missing_vars+=("${var}")
        fi
    done

    if [[ ${#missing_vars[@]} -gt 0 ]]; then
        log_warning "Some environment variables may not be configured:"
        for var in "${missing_vars[@]}"; do
            log_warning "  - ${var}"
        done
        log_info "Continuing anyway... (may fail if required vars are missing)"
    fi

    log_success "Environment configuration checked"
}

# Stop existing containers
stop_containers() {
    log_step "⏹️  Stopping existing containers..."

    cd "${APP_DIR}"

    if docker compose ps -q 2>/dev/null | grep -q .; then
        docker compose down --remove-orphans
        log_success "Containers stopped"
    else
        log_info "No running containers found"
    fi
}

# Build Docker images
build_images() {
    log_step "🐳 Building Docker images..."

    cd "${APP_DIR}"

    local build_args=""

    # Check for rebuild flag
    if [[ "${FORCE_REBUILD}" == "true" ]]; then
        build_args="--no-cache"
        log_info "Force rebuild enabled - building without cache"
    fi

    # Build images
    docker compose build ${build_args}

    log_success "Docker images built successfully"
}

# Start containers
start_containers() {
    log_step "🚀 Starting containers..."

    cd "${APP_DIR}"

    # Start containers in detached mode
    docker compose up -d

    log_success "Containers started"
}

# Wait for services to be healthy
wait_for_services() {
    log_step "⏳ Waiting for services to be healthy..."

    local max_attempts=30
    local attempt=1
    local wait_time=5

    # Wait for PostgreSQL
    log_info "Waiting for PostgreSQL..."
    while [[ ${attempt} -le ${max_attempts} ]]; do
        if docker compose exec -T postgres pg_isready -U pharmacy -d pharmacy_assistant &>/dev/null; then
            log_success "PostgreSQL is ready"
            break
        fi

        if [[ ${attempt} -eq ${max_attempts} ]]; then
            log_error "PostgreSQL failed to start after ${max_attempts} attempts"
            docker compose logs postgres
            exit 1
        fi

        log_info "Attempt ${attempt}/${max_attempts} - waiting ${wait_time}s..."
        sleep ${wait_time}
        ((attempt++))
    done

    # Wait for application
    log_info "Waiting for application..."
    attempt=1
    while [[ ${attempt} -le ${max_attempts} ]]; do
        if curl -sf http://localhost:3000/api/auth/session &>/dev/null; then
            log_success "Application is ready"
            break
        fi

        if [[ ${attempt} -eq ${max_attempts} ]]; then
            log_error "Application failed to start after ${max_attempts} attempts"
            docker compose logs pharmacy-assistant
            exit 1
        fi

        log_info "Attempt ${attempt}/${max_attempts} - waiting ${wait_time}s..."
        sleep ${wait_time}
        ((attempt++))
    done
}

# Run database migrations
run_migrations() {
    log_step "🗄️  Running database migrations..."

    cd "${APP_DIR}"

    # Check if prisma migrations exist
    if [[ -d "prisma/migrations" ]]; then
        # Run migrations inside the container
        docker compose exec -T pharmacy-assistant npx prisma migrate deploy

        log_success "Database migrations completed"
    else
        log_warning "No Prisma migrations found - skipping"
    fi
}

# Verify deployment
verify_deployment() {
    log_step "✅ Verifying deployment..."

    cd "${APP_DIR}"

    local errors=0

    # Check if containers are running
    if ! docker compose ps | grep -q "Up"; then
        log_error "Containers are not running"
        ((errors++))
    fi

    # Check application health
    if curl -sf http://localhost:3000/api/auth/session &>/dev/null; then
        log_success "Application health check passed"
    else
        log_error "Application health check failed"
        ((errors++))
    fi

    # Check database connection
    if docker compose exec -T postgres pg_isready -U pharmacy -d pharmacy_assistant &>/dev/null; then
        log_success "Database connection verified"
    else
        log_error "Database connection failed"
        ((errors++))
    fi

    if [[ ${errors} -gt 0 ]]; then
        log_error "Deployment verification failed with ${errors} error(s)"
        log_info "Check logs with: docker compose logs"
        exit 1
    fi

    log_success "Deployment verification passed"
}

# Print deployment summary
print_summary() {
    local public_ip
    public_ip=$(hostname -I | awk '{print $1}')

    echo ""
    echo "=============================================="
    echo "           ✅ Deployment Complete!"
    echo "=============================================="
    echo ""
    log_success "Application deployed successfully!"
    echo ""
    echo "Access your application:"
    echo "  🌐 Local:  http://localhost:3000"
    echo "  🌐 Public: http://${public_ip}:3000"
    echo ""
    echo "Container status:"
    docker compose ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"
    echo ""
    echo "Useful commands:"
    echo "  - View logs:     docker compose logs -f"
    echo "  - Restart:       docker compose restart"
    echo "  - Stop:          docker compose down"
    echo "  - Rebuild:       ./deploy.sh --rebuild"
    echo ""
    log_info "Deployment completed at $(timestamp)"
    echo ""
}

# Rollback on failure
rollback_on_failure() {
    log_error "Deployment failed!"
    log_info "To rollback, run: ./rollback.sh"
    exit 1
}

# Parse command line arguments
parse_args() {
    FORCE_REBUILD="false"
    FORCE_CLONE="false"

    while [[ $# -gt 0 ]]; do
        case $1 in
            --rebuild)
                FORCE_REBUILD="true"
                shift
                ;;
            --force)
                FORCE_CLONE="true"
                shift
                ;;
            --update)
                # Explicit update mode (will be detected automatically)
                shift
                ;;
            --help)
                echo "Usage: $0 [OPTIONS]"
                echo ""
                echo "Options:"
                echo "  --rebuild    Force rebuild of Docker images (no cache)"
                echo "  --force      Force fresh clone (removes existing files)"
                echo "  --update     Explicitly update existing deployment"
                echo "  --help       Show this help message"
                exit 0
                ;;
            *)
                log_warning "Unknown option: $1"
                shift
                ;;
        esac
    done
}

# Main deployment function
main() {
    parse_args "$@"
    print_banner

    # Set up error handling
    trap rollback_on_failure ERR

    check_prerequisites
    check_deployment_type

    # Clone or update repository
    if [[ "${DEPLOYMENT_TYPE}" == "fresh" ]] || [[ "${FORCE_CLONE}" == "true" ]]; then
        clone_repository
    else
        update_repository
    fi

    check_environment
    stop_containers
    build_images
    start_containers
    wait_for_services
    run_migrations
    verify_deployment
    print_summary

    # Remove error trap on success
    trap - ERR
}

# Run main function
main "$@"
