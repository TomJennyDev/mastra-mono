@echo off
echo 🚀 Activating Turborepo Structure...
echo.

REM Backup old files
echo 📦 Backing up old files...
if exist package.json (
    move package.json package-old.json >nul
    echo ✅ Backed up package.json -^> package-old.json
)

if exist .gitignore (
    move .gitignore .gitignore-old >nul
    echo ✅ Backed up .gitignore -^> .gitignore-old
)

if exist tsconfig.json (
    move tsconfig.json tsconfig-old.json >nul
    echo ✅ Backed up tsconfig.json -^> tsconfig-old.json
)

echo.

REM Activate Turborepo files
echo ⚡ Activating Turborepo files...
if exist package-turborepo.json (
    move package-turborepo.json package.json >nul
    echo ✅ Activated package.json (Turborepo)
)

if exist .gitignore-turborepo (
    move .gitignore-turborepo .gitignore >nul
    echo ✅ Activated .gitignore (Turborepo)
)

if exist tsconfig-turborepo.json (
    move tsconfig-turborepo.json tsconfig.json >nul
    echo ✅ Activated tsconfig.json (Turborepo)
)

echo.

REM Check structure
echo 🔍 Verifying structure...
if exist apps\backend if exist apps\frontend if exist packages\shared-types (
    echo ✅ Turborepo structure verified!
    echo    - apps/backend ✓
    echo    - apps/frontend ✓
    echo    - packages/shared-types ✓
) else (
    echo ⚠️  Warning: Some directories missing
    if not exist apps\backend echo    - apps/backend ✗
    if not exist apps\frontend echo    - apps/frontend ✗
    if not exist packages\shared-types echo    - packages/shared-types ✗
)

echo.
echo 📚 Next steps:
echo 1. Install Turbo: pnpm add -Dw turbo
echo 2. Install dependencies: pnpm install
echo 3. Setup .env: copy apps\backend\.env.example apps\backend\.env
echo 4. Run dev: pnpm dev
echo.
echo 📖 Read: README-TURBOREPO.md for full guide
echo.
pause
