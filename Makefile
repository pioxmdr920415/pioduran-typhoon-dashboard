# Typhoon Dashboard - Makefile
# Alternative command interface using 'make'

.PHONY: help install build start restart status logs clean setup

# Default target - show help
help:
	@echo "Typhoon Dashboard - Available Make Commands"
	@echo ""
	@echo "Installation:"
	@echo "  make install          Install all dependencies (frontend + backend)"
	@echo "  make install-frontend Install only frontend dependencies"
	@echo "  make install-backend  Install only backend dependencies"
	@echo ""
	@echo "Build:"
	@echo "  make build            Build frontend for production"
	@echo ""
	@echo "Service Management:"
	@echo "  make restart          Restart all services"
	@echo "  make restart-frontend Restart frontend service"
	@echo "  make restart-backend  Restart backend service"
	@echo "  make status           Show service status"
	@echo ""
	@echo "Logs:"
	@echo "  make logs-backend     View backend logs"
	@echo "  make logs-frontend    View frontend logs"
	@echo ""
	@echo "Cleanup:"
	@echo "  make clean            Clean all build artifacts"
	@echo ""
	@echo "Setup:"
	@echo "  make setup            Run complete setup script"
	@echo ""
	@echo "Help:"
	@echo "  make help             Show this help message"

# Installation
install:
	@echo "Installing all dependencies..."
	cd frontend && yarn install
	cd backend && pip install -r requirements.txt
	@echo "✓ All dependencies installed!"

install-frontend:
	@echo "Installing frontend dependencies..."
	cd frontend && yarn install

install-backend:
	@echo "Installing backend dependencies..."
	cd backend && pip install -r requirements.txt

# Build
build:
	@echo "Building frontend for production..."
	cd frontend && yarn build

# Service Management
restart:
	@echo "Restarting all services..."
	sudo supervisorctl restart all

restart-frontend:
	@echo "Restarting frontend service..."
	sudo supervisorctl restart frontend

restart-backend:
	@echo "Restarting backend service..."
	sudo supervisorctl restart backend

status:
	@echo "Service status:"
	sudo supervisorctl status

# Logs
logs-backend:
	@echo "Backend logs (last 50 lines):"
	tail -n 50 /var/log/supervisor/backend.out.log

logs-backend-error:
	@echo "Backend error logs (last 50 lines):"
	tail -n 50 /var/log/supervisor/backend.err.log

logs-frontend:
	@echo "Frontend logs (last 50 lines):"
	tail -n 50 /var/log/supervisor/frontend.out.log

logs-frontend-error:
	@echo "Frontend error logs (last 50 lines):"
	tail -n 50 /var/log/supervisor/frontend.err.log

# Cleanup
clean:
	@echo "Cleaning build artifacts..."
	cd frontend && rm -rf node_modules build || true
	cd backend && find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	@echo "✓ Cleanup complete!"

clean-frontend:
	@echo "Cleaning frontend artifacts..."
	cd frontend && rm -rf node_modules build || true

clean-backend:
	@echo "Cleaning backend artifacts..."
	cd backend && find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true

# Setup
setup:
	@echo "Running complete setup..."
	./scripts/setup.sh

# Test
test-backend:
	@echo "Running backend tests..."
	cd backend && pytest

# Lint
lint-frontend:
	@echo "Linting frontend code..."
	cd frontend && eslint src

# Development
start-frontend:
	@echo "Starting frontend development server..."
	cd frontend && yarn start

start-backend:
	@echo "Starting backend development server..."
	cd backend && uvicorn server:app --reload --host 0.0.0.0 --port 8001
