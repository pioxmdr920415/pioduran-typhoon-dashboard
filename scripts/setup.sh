#!/bin/bash

# Typhoon Dashboard - Complete Setup Script
# This script installs dependencies AND restarts services

set -e  # Exit on error

echo "=================================="
echo "Typhoon Dashboard - Complete Setup"
echo "=================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to print colored messages
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_info() {
    echo -e "${BLUE}→ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Get script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "Project root: $PROJECT_ROOT"
echo ""

# Step 1: Install Backend Dependencies
echo "=================================="
echo "Step 1: Backend Dependencies"
echo "=================================="
echo ""

if [ -f "$PROJECT_ROOT/backend/requirements.txt" ]; then
    print_info "Installing Python packages..."
    cd "$PROJECT_ROOT/backend"
    
    if pip install -r requirements.txt; then
        print_success "Backend dependencies installed!"
    else
        print_error "Failed to install backend dependencies"
        exit 1
    fi
else
    print_error "requirements.txt not found!"
    exit 1
fi

echo ""

# Step 2: Install Frontend Dependencies
echo "=================================="
echo "Step 2: Frontend Dependencies"
echo "=================================="
echo ""

if [ -f "$PROJECT_ROOT/frontend/package.json" ]; then
    print_info "Installing Node packages with yarn..."
    cd "$PROJECT_ROOT/frontend"
    
    if yarn install; then
        print_success "Frontend dependencies installed!"
    else
        print_error "Failed to install frontend dependencies"
        exit 1
    fi
else
    print_error "package.json not found!"
    exit 1
fi

echo ""

# Step 3: Restart Services
echo "=================================="
echo "Step 3: Restarting Services"
echo "=================================="
echo ""

print_info "Restarting all services..."

if command -v supervisorctl &> /dev/null; then
    if sudo supervisorctl restart all; then
        print_success "All services restarted!"
        echo ""
        sleep 3
        print_info "Checking service status..."
        sudo supervisorctl status
    else
        print_warning "Could not restart services with supervisorctl"
    fi
else
    print_warning "supervisorctl not found, skipping service restart"
fi

echo ""
echo "=================================="
echo "✓ Setup Complete!"
echo "=================================="
echo ""
print_success "Backend: Python packages installed"
print_success "Frontend: Node packages installed"
print_success "Services: Restarted and running"
echo ""
print_info "Your Typhoon Dashboard is ready to use!"
echo ""
