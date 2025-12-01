#!/bin/bash

echo "🚀 Activating Turborepo Structure..."
echo ""

# Backup old files
echo "📦 Backing up old files..."
if [ -f "package.json" ]; then
    mv package.json package-old.json
    echo "✅ Backed up package.json → package-old.json"
fi

if [ -f ".gitignore" ]; then
    mv .gitignore .gitignore-old
    echo "✅ Backed up .gitignore → .gitignore-old"
fi

if [ -f "tsconfig.json" ]; then
    mv tsconfig.json tsconfig-old.json
    echo "✅ Backed up tsconfig.json → tsconfig-old.json"
fi

echo ""

# Activate Turborepo files
echo "⚡ Activating Turborepo files..."
if [ -f "package-turborepo.json" ]; then
    mv package-turborepo.json package.json
    echo "✅ Activated package.json (Turborepo)"
fi

if [ -f ".gitignore-turborepo" ]; then
    mv .gitignore-turborepo .gitignore
    echo "✅ Activated .gitignore (Turborepo)"
fi

if [ -f "tsconfig-turborepo.json" ]; then
    mv tsconfig-turborepo.json tsconfig.json
    echo "✅ Activated tsconfig.json (Turborepo)"
fi

echo ""

# Check structure
echo "🔍 Verifying structure..."
if [ -d "apps/backend" ] && [ -d "apps/frontend" ] && [ -d "packages/shared-types" ]; then
    echo "✅ Turborepo structure verified!"
    echo "   - apps/backend ✓"
    echo "   - apps/frontend ✓"
    echo "   - packages/shared-types ✓"
else
    echo "⚠️  Warning: Some directories missing"
    [ ! -d "apps/backend" ] && echo "   - apps/backend ✗"
    [ ! -d "apps/frontend" ] && echo "   - apps/frontend ✗"
    [ ! -d "packages/shared-types" ] && echo "   - packages/shared-types ✗"
fi

echo ""
echo "📚 Next steps:"
echo "1. Install Turbo: pnpm add -Dw turbo"
echo "2. Install dependencies: pnpm install"
echo "3. Setup .env: cp apps/backend/.env.example apps/backend/.env"
echo "4. Run dev: pnpm dev"
echo ""
echo "📖 Read: README-TURBOREPO.md for full guide"
