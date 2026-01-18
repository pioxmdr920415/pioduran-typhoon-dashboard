# Typhoon Dashboard - Quick Command Reference

## 🎯 Most Common Commands

```bash
# From /app root - NO need to cd into subdirectories!

# Install everything
yarn install

# Build for production
yarn build

# Check if services are running
yarn status

# Restart all services
yarn restart

# View logs
yarn logs:backend
yarn logs:frontend
```

---

## 📦 Installation

| Old Way ❌ | New Way ✅ |
|-----------|----------|
| `cd frontend && yarn install` | `yarn install` |
| `cd backend && pip install -r requirements.txt` | (included in `yarn install`) |

---

## 🏗️ Build

| Old Way ❌ | New Way ✅ |
|-----------|----------|
| `cd frontend && yarn build` | `yarn build` |

---

## 🔄 Service Control

| Old Way ❌ | New Way ✅ |
|-----------|----------|
| `sudo supervisorctl restart all` | `yarn restart` |
| `sudo supervisorctl status` | `yarn status` |

---

## 📋 View Logs

| Old Way ❌ | New Way ✅ |
|-----------|----------|
| `tail -n 50 /var/log/supervisor/backend.out.log` | `yarn logs:backend` |
| `tail -n 50 /var/log/supervisor/frontend.out.log` | `yarn logs:frontend` |

---

## 🧹 Cleanup

```bash
yarn clean              # Clean everything
yarn clean:frontend     # Clean frontend only
yarn clean:backend      # Clean backend only
```

---

## 📖 More Commands

See `/app/ROOT_COMMANDS.md` for the complete list!

---

**Location**: Always run from `/app` directory
**Tip**: All commands work with both `yarn` and `npm run`
