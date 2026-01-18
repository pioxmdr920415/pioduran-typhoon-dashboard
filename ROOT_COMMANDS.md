# Typhoon Dashboard - Root-Level Commands

## Overview
You can now run all installation and build commands directly from the `/app` root folder without needing to `cd` into backend or frontend directories!

## 🚀 Quick Start Commands

### Installation
```bash
# Install all dependencies (frontend + backend)
yarn install
# or
npm install
```

This single command will:
- Install all frontend Node.js packages
- Install all backend Python packages

### Build
```bash
# Build the frontend for production
yarn build
# or
npm run build
```

---

## 📋 Available Commands

### Installation Commands

| Command | Description |
|---------|-------------|
| `yarn install` | Install all dependencies (frontend + backend) |
| `yarn install:frontend` | Install only frontend dependencies |
| `yarn install:backend` | Install only backend dependencies |

### Build Commands

| Command | Description |
|---------|-------------|
| `yarn build` | Build frontend for production |
| `yarn build:frontend` | Same as `yarn build` |

### Development Commands

| Command | Description |
|---------|-------------|
| `yarn start` | Start frontend development server |
| `yarn start:frontend` | Start frontend dev server |
| `yarn start:backend` | Start backend dev server (manual mode) |

### Service Management

| Command | Description |
|---------|-------------|
| `yarn restart` | Restart all services (supervisorctl) |
| `yarn restart:frontend` | Restart only frontend service |
| `yarn restart:backend` | Restart only backend service |
| `yarn status` | Check status of all services |

### Logs

| Command | Description |
|---------|-------------|
| `yarn logs:backend` | View backend output logs (last 50 lines) |
| `yarn logs:backend:error` | View backend error logs (last 50 lines) |
| `yarn logs:frontend` | View frontend output logs (last 50 lines) |
| `yarn logs:frontend:error` | View frontend error logs (last 50 lines) |

### Testing & Linting

| Command | Description |
|---------|-------------|
| `yarn test:backend` | Run backend tests with pytest |
| `yarn lint:frontend` | Lint frontend code with ESLint |

### Cleanup

| Command | Description |
|---------|-------------|
| `yarn clean` | Clean all build artifacts and node_modules |
| `yarn clean:frontend` | Clean only frontend build artifacts |
| `yarn clean:backend` | Clean only backend cache files |

### Setup

| Command | Description |
|---------|-------------|
| `yarn setup` | Run complete setup script (install + restart) |

---

## 🔧 Alternative: Using Make

If you prefer `make` commands, we also provide a Makefile:

```bash
make help           # Show all available commands
make install        # Install all dependencies
make build          # Build for production
make status         # Check service status
make restart        # Restart services
make logs-backend   # View backend logs
```

See the Makefile for all available commands!

---

## 💡 Usage Examples

### First Time Setup
```bash
cd /app
yarn install
# or
make install

yarn status
# or
make status
```

### After Updating Dependencies
```bash
cd /app
yarn install
yarn restart
```

### Building for Production
```bash
cd /app
yarn build
```

### Checking Logs
```bash
cd /app
yarn logs:backend
yarn logs:frontend
```

### Restarting Services
```bash
cd /app
yarn restart
```

### Viewing Service Status
```bash
cd /app
yarn status
```

---

## 🔧 Comparison: Before vs After

### Before (Old Way)
```bash
# Install dependencies
cd /app/frontend
yarn install
cd /app/backend
pip install -r requirements.txt

# Build frontend
cd /app/frontend
yarn build

# Check logs
tail -n 50 /var/log/supervisor/backend.out.log
```

### After (New Way)
```bash
# Install dependencies
cd /app
yarn install

# Build frontend
yarn build

# Check logs
yarn logs:backend
```

Much simpler! 🎉

---

## 📝 Notes

- All commands can be run from `/app` root directory
- You can use either `yarn` or `npm run` for all commands
- The root package.json orchestrates all operations
- Services are managed by supervisor in the background
- Hot reload is enabled for both frontend and backend

---

## 🛠️ Troubleshooting

### Command Not Found
Make sure you're in the `/app` directory:
```bash
cd /app
pwd  # Should show /app
```

### Permission Denied
Some commands require sudo (like restart, status):
```bash
# These are already configured with sudo
yarn restart
yarn status
```

### Build Failed
Check if dependencies are installed:
```bash
yarn install
yarn build
```

### Services Not Running
Check service status and restart:
```bash
yarn status
yarn restart
```

---

## 📦 Package.json Location

The root package.json is located at:
```
/app/package.json
```

You can view or edit it anytime to add more custom commands!

---

## ✅ Benefits

✓ **Simplified Workflow**: Run commands from root folder  
✓ **Consistent Interface**: Same commands for all operations  
✓ **Time Saving**: No need to cd into directories  
✓ **Better DX**: Improved developer experience  
✓ **Easy to Remember**: Intuitive command names  

---

For more information about the scripts folder, see `/app/scripts/README.md`
