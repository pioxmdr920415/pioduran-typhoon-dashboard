#!/bin/bash

# Typhoon Dashboard - Dependency Installation Script
# This script installs all required dependencies for both backend and frontend

set -e  # Exit on error

echo "=================================="
echo "Typhoon Dashboard Setup"
echo "Installing Dependencies"
echo "=================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to print colored messages
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_info() {
    echo -e "${BLUE}→ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Get script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "Project root: $PROJECT_ROOT"
echo ""

# Install Backend Dependencies
echo "=================================="
echo "1. Installing Backend Dependencies"
echo "=================================="
echo ""

if [ -f "$PROJECT_ROOT/backend/requirements.txt" ]; then
    print_info "Found requirements.txt, installing Python packages..."
    cd "$PROJECT_ROOT/backend"
    
    if pip install -r requirements.txt; then
        print_success "Backend dependencies installed successfully!"
    else
        print_error "Failed to install backend dependencies"
        exit 1
    fi
else
    print_error "requirements.txt not found in $PROJECT_ROOT/backend/"
    exit 1
fi

echo ""

# Install Frontend Dependencies
echo "=================================="
echo "2. Installing Frontend Dependencies"
echo "=================================="
echo ""

if [ -f "$PROJECT_ROOT/frontend/package.json" ]; then
    print_info "Found package.json, installing Node packages with yarn..."
    cd "$PROJECT_ROOT/frontend"
    
    if yarn install; then
        print_success "Frontend dependencies installed successfully!"
    else
        print_error "Failed to install frontend dependencies"
        exit 1
    fi
else
    print_error "package.json not found in $PROJECT_ROOT/frontend/"
    exit 1
fi

echo ""
echo "=================================="
echo "✓ All Dependencies Installed!"
echo "=================================="
echo ""
print_info "Backend: Python packages installed"
print_info "Frontend: Node packages installed with yarn"
echo ""
print_success "Setup complete! You can now start the application."
echo ""
