#!/bin/bash

# =============================================================================
# Rollback Script for AI Pharmacy Assistant
# =============================================================================
# This script handles rollback to a previous deployment version:
# - Git-based rollback to previous commits
# - Docker image rollback to previous versions
# - Database backup restoration
# - Quick recovery from failed deployments
#
# Usage:
#   Rollback to previous commit:     ./rollback.sh
#   Rollback to specific commit:     ./rollback.sh --commit abc1234
#   Rollback n commits:              ./rollback.sh --steps 3
#   List available versions:         ./rollback.sh --list
#   Restore database backup:         ./rollback.sh --restore-db
#
# Prerequisites:
#   - Application deployed via deploy.sh
#   - Git history available
# =============================================================================

set -e

# Configuration
APP_NAME="pharmacy-assistant"
APP_DIR="/opt/${APP_NAME}"
LOG_DIR="/var/log/${APP_NAME}"
BACKUP_DIR="/var/backups/${APP_NAME}"
ROLLBACK_LOG="${LOG_DIR}/rollback.log"
APP_CONTAINER="pharmacy-assistant"
DB_CONTAINER="pharmacy-postgres"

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
    echo "[$(timestamp)] [INFO] $1" >> "${ROLLBACK_LOG}" 2>/dev/null || true
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
    echo "[$(timestamp)] [SUCCESS] $1" >> "${ROLLBACK_LOG}" 2>/dev/null || true
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
    echo "[$(timestamp)] [WARNING] $1" >> "${ROLLBACK_LOG}" 2>/dev/null || true
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
    echo "[$(timestamp)] [ERROR] $1" >> "${ROLLBACK_LOG}" 2>/dev/null || true
}

log_step() {
    echo -e "${CYAN}[STEP]${NC} $1"
    echo "[$(timestamp)] [STEP] $1" >> "${ROLLBACK_LOG}" 2>/dev/null || true
}

# Print banner
print_banner() {
    echo ""
    echo "=============================================="
    echo "  ⏪ AI Pharmacy Assistant Rollback"
    echo "=============================================="
    echo ""
    log_info "Starting rollback at $(timestamp)"
    echo ""
}

# Check prerequisites
check_prerequisites() {
    log_step "Checking prerequisites..."

    # Check if Docker is installed
    if ! command -v docker &> /dev/null; then
        log_error "Docker is not installed"
        exit 1
    fi

    # Check if git is installed
    if ! command -v git &> /dev/null; then
        log_error "Git is not installed"
        exit 1
    fi

    # Check if app directory exists
    if [[ ! -d "${APP_DIR}" ]]; then
        log_error "Application directory ${APP_DIR} does not exist"
        exit 1
    fi

    # Check if it's a git repository
    if [[ ! -d "${APP_DIR}/.git" ]]; then
        log_error "Application directory is not a git repository"
        exit 1
    fi

    log_success "Prerequisites check passed"
}

# List available versions for rollback
list_versions() {
    log_step "Available versions for rollback:"
    echo ""

    cd "${APP_DIR}"

    echo "Recent commits (last 10):"
    echo "─────────────────────────────────────────────────────────────────"
    git log --oneline -10 --pretty=format:"%h | %ad | %s" --date=short
    echo ""
    echo "─────────────────────────────────────────────────────────────────"
    echo ""

    # Show current version
    log_info "Current HEAD:"
    git log -1 --pretty=format:"  %h - %s (%cr)"
    echo ""
    echo ""

    # Show available git tags if any
    local tags
    tags=$(git tag -l --sort=-v:refname | head -5)
    if [[ -n "${tags}" ]]; then
        echo "Available tags:"
        echo "${tags}" | while read -r tag; do
            echo "  ${tag}"
        done
        echo ""
    fi

    # Show available database backups
    if [[ -d "${BACKUP_DIR}/postgres" ]]; then
        local backups
        backups=$(ls -t "${BACKUP_DIR}/postgres"/*.sql.gz 2>/dev/null | head -5)
        if [[ -n "${backups}" ]]; then
            echo "Available database backups:"
            echo "${backups}" | while read -r backup; do
                local size
                size=$(du -h "${backup}" | cut -f1)
                echo "  $(basename "${backup}") (${size})"
            done
            echo ""
        fi
    fi
}

# Create backup before rollback
create_backup() {
    log_step "Creating backup before rollback..."

    cd "${APP_DIR}"

    # Save current commit hash
    local current_commit
    current_commit=$(git rev-parse HEAD)
    echo "${current_commit}" > "${APP_DIR}/.rollback_from"

    log_info "Current commit saved: ${current_commit}"

    # Create database backup if containers are running
    if docker compose ps | grep -q "postgres.*Up" 2>/dev/null; then
        log_info "Creating database backup..."

        local backup_file="${BACKUP_DIR}/postgres/pre_rollback_$(date +%Y%m%d_%H%M%S).sql.gz"
        mkdir -p "${BACKUP_DIR}/postgres"

        if docker compose exec -T postgres pg_dump -U pharmacy pharmacy_assistant | gzip > "${backup_file}"; then
            log_success "Database backup created: $(basename "${backup_file}")"
        else
            log_warning "Could not create database backup (non-fatal)"
        fi
    else
        log_warning "Database container not running - skipping backup"
    fi

    log_success "Pre-rollback backup completed"
}

# Stop containers
stop_containers() {
    log_step "Stopping containers..."

    cd "${APP_DIR}"

    if docker compose ps -q 2>/dev/null | grep -q .; then
        docker compose down --remove-orphans
        log_success "Containers stopped"
    else
        log_info "No running containers found"
    fi
}

# Rollback to specific commit
rollback_to_commit() {
    local target_commit="$1"

    log_step "Rolling back to commit: ${target_commit}"

    cd "${APP_DIR}"

    # Verify commit exists
    if ! git cat-file -e "${target_commit}^{commit}" 2>/dev/null; then
        log_error "Commit ${target_commit} does not exist"
        exit 1
    fi

    # Get commit info
    local commit_info
    commit_info=$(git log -1 --pretty=format:"%h - %s (%cr)" "${target_commit}")
    log_info "Target: ${commit_info}"

    # Stash any local changes
    if [[ -n "$(git status --porcelain)" ]]; then
        log_info "Stashing local changes..."
        git stash push -m "Pre-rollback stash $(timestamp)"
    fi

    # Perform the rollback
    git checkout "${target_commit}"

    log_success "Code rolled back to ${target_commit}"
}

# Rollback by number of commits
rollback_steps() {
    local steps="$1"

    log_step "Rolling back ${steps} commit(s)..."

    cd "${APP_DIR}"

    # Get the target commit
    local target_commit
    target_commit=$(git rev-parse "HEAD~${steps}")

    if [[ -z "${target_commit}" ]]; then
        log_error "Could not determine target commit for ${steps} steps back"
        exit 1
    fi

    rollback_to_commit "${target_commit}"
}

# Rebuild and start containers
rebuild_containers() {
    log_step "Rebuilding containers..."

    cd "${APP_DIR}"

    # Build images
    docker compose build --no-cache

    log_success "Containers rebuilt"
}

# Start containers
start_containers() {
    log_step "Starting containers..."

    cd "${APP_DIR}"

    docker compose up -d

    log_success "Containers started"
}

# Wait for services to be ready
wait_for_services() {
    log_step "Waiting for services to be ready..."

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
            log_error "PostgreSQL failed to start"
            return 1
        fi

        log_info "Attempt ${attempt}/${max_attempts}..."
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
            log_error "Application failed to start"
            return 1
        fi

        log_info "Attempt ${attempt}/${max_attempts}..."
        sleep ${wait_time}
        ((attempt++))
    done
}

# Run database migrations
run_migrations() {
    log_step "Running database migrations..."

    cd "${APP_DIR}"

    if [[ -d "prisma/migrations" ]]; then
        docker compose exec -T pharmacy-assistant npx prisma migrate deploy
        log_success "Migrations completed"
    else
        log_info "No migrations to run"
    fi
}

# Restore database from backup
restore_database() {
    local backup_file="$1"

    log_step "Restoring database from backup..."

    cd "${APP_DIR}"

    # If no backup file specified, use the most recent one
    if [[ -z "${backup_file}" ]]; then
        backup_file=$(ls -t "${BACKUP_DIR}/postgres"/*.sql.gz 2>/dev/null | head -1)
        if [[ -z "${backup_file}" ]]; then
            log_error "No database backups found in ${BACKUP_DIR}/postgres"
            exit 1
        fi
    fi

    # Verify backup exists
    if [[ ! -f "${backup_file}" ]]; then
        log_error "Backup file not found: ${backup_file}"
        exit 1
    fi

    log_info "Restoring from: $(basename "${backup_file}")"

    # Ensure PostgreSQL is running
    if ! docker compose ps | grep -q "postgres.*Up"; then
        log_info "Starting PostgreSQL container..."
        docker compose up -d postgres
        sleep 10
    fi

    # Wait for PostgreSQL to be ready
    local max_attempts=30
    local attempt=1
    while [[ ${attempt} -le ${max_attempts} ]]; do
        if docker compose exec -T postgres pg_isready -U pharmacy -d pharmacy_assistant &>/dev/null; then
            break
        fi
        sleep 2
        ((attempt++))
    done

    # Drop and recreate database
    log_info "Recreating database..."
    docker compose exec -T postgres psql -U pharmacy -d postgres -c "DROP DATABASE IF EXISTS pharmacy_assistant;" 2>/dev/null || true
    docker compose exec -T postgres psql -U pharmacy -d postgres -c "CREATE DATABASE pharmacy_assistant;" 2>/dev/null

    # Restore the backup
    log_info "Importing backup data..."
    gunzip -c "${backup_file}" | docker compose exec -T postgres psql -U pharmacy -d pharmacy_assistant

    log_success "Database restored from backup"
}

# Verify rollback
verify_rollback() {
    log_step "Verifying rollback..."

    cd "${APP_DIR}"
    local errors=0

    # Check containers
    if docker compose ps | grep -q "Up"; then
        log_success "Containers are running"
    else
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

    # Check database
    if docker compose exec -T postgres pg_isready -U pharmacy -d pharmacy_assistant &>/dev/null; then
        log_success "Database connection verified"
    else
        log_error "Database connection failed"
        ((errors++))
    fi

    # Show current version
    local current_version
    current_version=$(git log -1 --pretty=format:"%h - %s (%cr)")
    log_info "Current version: ${current_version}"

    if [[ ${errors} -gt 0 ]]; then
        log_error "Rollback verification failed"
        return 1
    fi

    log_success "Rollback verification passed"
}

# Print summary
print_summary() {
    local success="$1"

    echo ""
    echo "=============================================="
    if [[ "${success}" == "true" ]]; then
        echo "        ✅ Rollback Complete!"
    else
        echo "        ❌ Rollback Failed"
    fi
    echo "=============================================="
    echo ""

    cd "${APP_DIR}"

    if [[ "${success}" == "true" ]]; then
        log_info "Current version:"
        git log -1 --pretty=format:"  %h - %s (%cr)"
        echo ""
        echo ""
        echo "Access your application:"
        echo "  🌐 http://localhost:3000"
        echo ""
        echo "Verify the rollback:"
        echo "  ./verify.sh --full"
        echo ""
        echo "If issues persist:"
        echo "  - Check logs: docker compose logs -f"
        echo "  - Restore database: ./rollback.sh --restore-db"
        echo ""

        # Show how to undo rollback
        if [[ -f "${APP_DIR}/.rollback_from" ]]; then
            local rollback_from
            rollback_from=$(cat "${APP_DIR}/.rollback_from")
            echo "To undo this rollback:"
            echo "  ./rollback.sh --commit ${rollback_from}"
            echo ""
        fi
    else
        log_error "Rollback did not complete successfully"
        echo ""
        echo "Troubleshooting:"
        echo "  - Check logs: docker compose logs"
        echo "  - Manual recovery: git checkout <commit>"
        echo "  - Database restore: ./rollback.sh --restore-db <backup-file>"
    fi

    log_info "Rollback finished at $(timestamp)"
    log_info "Full log available at: ${ROLLBACK_LOG}"
    echo ""
}

# Cancel rollback on error
cancel_rollback() {
    log_error "Rollback interrupted!"
    log_info "Containers may be in an inconsistent state"
    log_info "Run: docker compose up -d to restart containers"
    exit 1
}

# Parse command line arguments
parse_args() {
    TARGET_COMMIT=""
    ROLLBACK_STEPS=""
    RESTORE_DB=""
    LIST_ONLY="false"
    QUICK_MODE="false"

    while [[ $# -gt 0 ]]; do
        case $1 in
            --commit|-c)
                TARGET_COMMIT="$2"
                shift 2
                ;;
            --steps|-s)
                ROLLBACK_STEPS="$2"
                shift 2
                ;;
            --restore-db)
                if [[ -n "$2" ]] && [[ ! "$2" =~ ^-- ]]; then
                    RESTORE_DB="$2"
                    shift 2
                else
                    RESTORE_DB="latest"
                    shift
                fi
                ;;
            --list|-l)
                LIST_ONLY="true"
                shift
                ;;
            --quick|-q)
                QUICK_MODE="true"
                shift
                ;;
            --help|-h)
                echo "Usage: $0 [OPTIONS]"
                echo ""
                echo "Rollback deployment of AI Pharmacy Assistant"
                echo ""
                echo "Options:"
                echo "  -c, --commit <hash>     Rollback to specific commit"
                echo "  -s, --steps <n>         Rollback n commits from HEAD"
                echo "  --restore-db [file]     Restore database from backup"
                echo "  -l, --list              List available versions and backups"
                echo "  -q, --quick             Skip rebuild (faster, use existing images)"
                echo "  -h, --help              Show this help message"
                echo ""
                echo "Examples:"
                echo "  $0                      # Rollback to previous commit (HEAD~1)"
                echo "  $0 --commit abc1234    # Rollback to specific commit"
                echo "  $0 --steps 3           # Rollback 3 commits"
                echo "  $0 --restore-db        # Restore latest database backup"
                echo "  $0 --list              # List available rollback options"
                exit 0
                ;;
            *)
                log_warning "Unknown option: $1"
                shift
                ;;
        esac
    done

    # Default to rolling back 1 commit if no options specified
    if [[ -z "${TARGET_COMMIT}" ]] && [[ -z "${ROLLBACK_STEPS}" ]] && [[ -z "${RESTORE_DB}" ]] && [[ "${LIST_ONLY}" == "false" ]]; then
        ROLLBACK_STEPS="1"
    fi
}

# Main rollback function
main() {
    parse_args "$@"
    print_banner

    # Create log directory if needed
    mkdir -p "$(dirname "${ROLLBACK_LOG}")" 2>/dev/null || true

    check_prerequisites

    # Just list versions if requested
    if [[ "${LIST_ONLY}" == "true" ]]; then
        list_versions
        exit 0
    fi

    # Set up error handling
    trap cancel_rollback INT TERM

    # Confirm rollback
    echo ""
    log_warning "This will rollback the deployment!"
    read -p "Are you sure you want to continue? (y/N) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        log_info "Rollback cancelled"
        exit 0
    fi
    echo ""

    # Create backup before proceeding
    create_backup

    # Perform rollback
    if [[ -n "${RESTORE_DB}" ]]; then
        # Database restore mode
        if [[ "${RESTORE_DB}" == "latest" ]]; then
            restore_database ""
        else
            restore_database "${RESTORE_DB}"
        fi
    else
        # Code rollback mode
        stop_containers

        if [[ -n "${TARGET_COMMIT}" ]]; then
            rollback_to_commit "${TARGET_COMMIT}"
        elif [[ -n "${ROLLBACK_STEPS}" ]]; then
            rollback_steps "${ROLLBACK_STEPS}"
        fi

        # Rebuild unless quick mode
        if [[ "${QUICK_MODE}" != "true" ]]; then
            rebuild_containers
        fi

        start_containers
        wait_for_services
        run_migrations
    fi

    # Verify rollback
    if verify_rollback; then
        print_summary "true"
    else
        print_summary "false"
        exit 1
    fi

    # Remove error trap on success
    trap - INT TERM
}

# Run main function
main "$@"
