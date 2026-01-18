# Typhoon Dashboard - Command Workflow

```
┌─────────────────────────────────────────────────────────────┐
│                    /app (Root Directory)                     │
│                 All Commands Run From Here!                  │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
        ┌─────────────────────────────────────────┐
        │       yarn install (from /app)          │
        │   Single command installs everything!   │
        └─────────────────────────────────────────┘
                              │
                ┌─────────────┴─────────────┐
                │                           │
                ▼                           ▼
    ┌───────────────────┐       ┌───────────────────┐
    │  Frontend Deps    │       │   Backend Deps    │
    │  (yarn install)   │       │  (pip install)    │
    │                   │       │                   │
    │  ✓ React          │       │  ✓ FastAPI        │
    │  ✓ Radix UI       │       │  ✓ MongoDB        │
    │  ✓ Leaflet Maps   │       │  ✓ Google APIs    │
    │  ✓ Tailwind CSS   │       │  ✓ 125+ packages  │
    └───────────────────┘       └───────────────────┘


┌─────────────────────────────────────────────────────────────┐
│                     Build Workflow                           │
└─────────────────────────────────────────────────────────────┘

                  yarn build (from /app)
                          │
                          ▼
              ┌───────────────────┐
              │  Frontend Build   │
              │  (Production)     │
              │                   │
              │  Output:          │
              │  frontend/build/  │
              └───────────────────┘


┌─────────────────────────────────────────────────────────────┐
│                   Service Management                         │
└─────────────────────────────────────────────────────────────┘

    yarn status          yarn restart         yarn logs:backend
        │                    │                       │
        ▼                    ▼                       ▼
    Show status         Restart all            View backend logs
    of all services     services               (last 50 lines)


┌─────────────────────────────────────────────────────────────┐
│                      File Structure                          │
└─────────────────────────────────────────────────────────────┘

/app/
├── package.json ⭐ (NEW! Root-level commands)
├── yarn.lock
├── README.md (Updated with new commands)
├── ROOT_COMMANDS.md ⭐ (Complete command reference)
├── QUICK_REFERENCE.md ⭐ (Cheat sheet)
│
├── backend/
│   ├── requirements.txt
│   ├── server.py
│   └── .env
│
├── frontend/
│   ├── package.json
│   ├── src/
│   └── .env
│
└── scripts/
    ├── install_dependencies.sh
    ├── setup.sh
    └── README.md


┌─────────────────────────────────────────────────────────────┐
│                   Benefits Summary                           │
└─────────────────────────────────────────────────────────────┘

Before:                          After:
─────────────────────────────────────────────────────────────
cd frontend                      cd /app
yarn install                     yarn install
cd ../backend
pip install -r requirements.txt  (Done! Both installed)
─────────────────────────────────────────────────────────────
cd frontend                      cd /app
yarn build                       yarn build
─────────────────────────────────────────────────────────────
tail -n 50 /var/log/...         yarn logs:backend
─────────────────────────────────────────────────────────────
sudo supervisorctl status        yarn status
─────────────────────────────────────────────────────────────


┌─────────────────────────────────────────────────────────────┐
│                    Quick Start Guide                         │
└─────────────────────────────────────────────────────────────┘

1. cd /app
2. yarn install        # Install everything
3. yarn status         # Check services
4. yarn build          # Build for production (optional)
5. yarn logs:backend   # View logs if needed

That's it! 🎉


┌─────────────────────────────────────────────────────────────┐
│                Available Documentation                       │
└─────────────────────────────────────────────────────────────┘

📖 /app/README.md              - Main project documentation
📖 /app/ROOT_COMMANDS.md       - Complete command reference
📖 /app/QUICK_REFERENCE.md     - Command cheat sheet
📖 /app/WORKFLOW.md            - This file (visual guide)
📖 /app/scripts/README.md      - Setup scripts documentation
📖 /app/CSV_FORMAT_GUIDE.md    - CSV data format guide
