# Typhoon Dashboard - Setup Scripts

This directory contains helpful scripts to manage dependencies and setup for the Typhoon Dashboard application.

## Available Scripts

### 1. install_dependencies.sh
**Purpose**: Installs all dependencies for both backend and frontend

**Usage**:
```bash
./scripts/install_dependencies.sh
```

**What it does**:
- ✓ Installs Python packages from `/app/backend/requirements.txt`
- ✓ Installs Node.js packages from `/app/frontend/package.json` using yarn

**When to use**:
- After cloning the repository
- After updating dependencies in requirements.txt or package.json
- When setting up the project on a new machine

---

### 2. setup.sh
**Purpose**: Complete setup including dependency installation AND service restart

**Usage**:
```bash
./scripts/setup.sh
```

**What it does**:
- ✓ Installs Python packages (backend dependencies)
- ✓ Installs Node.js packages (frontend dependencies)
- ✓ Restarts all services using supervisorctl
- ✓ Shows service status after restart

**When to use**:
- Initial project setup
- After major updates
- When you need to ensure everything is running fresh

---

## Quick Start Guide

### First Time Setup
```bash
# Run from project root
cd /app
./scripts/setup.sh
```

### Just Install Dependencies
```bash
cd /app
./scripts/install_dependencies.sh
```

### Manual Service Restart
```bash
sudo supervisorctl restart all
```

---

## Troubleshooting

### Script Permission Denied
If you get a permission error, make the scripts executable:
```bash
chmod +x /app/scripts/*.sh
```

### Backend Dependencies Not Installing
- Check if you're in a Python virtual environment
- Verify `/app/backend/requirements.txt` exists
- Try: `cd /app/backend && pip install -r requirements.txt`

### Frontend Dependencies Not Installing
- Verify yarn is installed: `yarn --version`
- Verify `/app/frontend/package.json` exists
- Try: `cd /app/frontend && yarn install`

### Services Not Starting
Check service logs:
```bash
# Backend logs
tail -n 50 /var/log/supervisor/backend.*.log

# Frontend logs
tail -n 50 /var/log/supervisor/frontend.*.log

# Service status
sudo supervisorctl status
```

---

## Environment Configuration

Make sure environment files are properly configured:

**Backend** (`/app/backend/.env`):
```env
MONGO_URL="mongodb://localhost:27017"
DB_NAME="test_database"
CORS_ORIGINS="*"
```

**Frontend** (`/app/frontend/.env`):
```env
REACT_APP_BACKEND_URL=https://your-app-url.emergentagent.com
WDS_SOCKET_PORT=443
ENABLE_HEALTH_CHECK=false
```

---

## Tech Stack

- **Backend**: Python 3.11, FastAPI, MongoDB
- **Frontend**: React 19, Yarn, Node.js
- **Process Manager**: Supervisor
- **Database**: MongoDB

---

## Support

For issues or questions:
1. Check the logs in `/var/log/supervisor/`
2. Verify all environment variables are set
3. Ensure all services are running: `sudo supervisorctl status`
