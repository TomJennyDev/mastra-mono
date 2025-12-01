# Migration Guide: Separated → Turborepo Monorepo

Hướng dẫn chuyển từ cấu trúc separated (backend/, frontend/) sang Turborepo monorepo.

## 📊 What Changed

### Before (Separated)
```
ui-dojo/
├── backend/
│   ├── src/
│   └── package.json
├── frontend/
│   ├── src/
│   └── package.json
└── docs/
```

### After (Turborepo)
```
ui-dojo/
├── apps/
│   ├── backend/        ← từ backend/
│   └── frontend/       ← từ frontend/
├── packages/
│   └── shared-types/   ← NEW! Shared types
├── turbo.json          ← NEW! Turborepo config
└── package.json        ← NEW! Root workspace
```

## 🔄 Migration Steps (Completed)

### ✅ 1. Created Turborepo structure
- [x] Created `turbo.json` with pipeline config
- [x] Created root `package.json` with workspaces
- [x] Created `tsconfig.base.json` for shared TypeScript config

### ✅ 2. Moved apps to `apps/` folder
- [x] `backend/` → `apps/backend/`
- [x] `frontend/` → `apps/frontend/`

### ✅ 3. Created shared packages
- [x] Created `packages/shared-types/`
- [x] Added TypeScript types và Zod schemas
- [x] Exported common types for both apps

### ✅ 4. Updated package.json
- [x] Renamed to `@ui-dojo/backend`
- [x] Renamed to `@ui-dojo/frontend`
- [x] Added `@ui-dojo/shared-types` dependency
- [x] Added `workspace:*` protocol
- [x] Added `clean` và `type-check` scripts

### ✅ 5. Created documentation
- [x] `README-TURBOREPO.md` - Main guide
- [x] `TURBOREPO-START.md` - Quick start
- [x] `TURBOREPO-MIGRATION.md` - This file

## 🎯 Files Created

### Configuration Files
1. `turbo.json` - Turborepo pipeline
2. `package-turborepo.json` - Root workspace (rename to package.json)
3. `tsconfig.base.json` - Base TypeScript config
4. `.editorconfig` - Editor consistency
5. `.gitignore-turborepo` - Git ignore (rename to .gitignore)

### Packages
6. `packages/shared-types/package.json`
7. `packages/shared-types/tsconfig.json`
8. `packages/shared-types/src/index.ts`
9. `packages/shared-types/README.md`

### Documentation
10. `README-TURBOREPO.md`
11. `TURBOREPO-START.md`
12. `TURBOREPO-MIGRATION.md`

## 📦 Setup Instructions

### 1. Activate Turborepo files
```bash
# Backup old files
mv package.json package-old.json
mv .gitignore .gitignore-old

# Activate new files
mv package-turborepo.json package.json
mv .gitignore-turborepo .gitignore
mv tsconfig-turborepo.json tsconfig.json
```

### 2. Install Turborepo
```bash
pnpm add -Dw turbo
```

### 3. Install all dependencies
```bash
pnpm install
```

This will install dependencies for:
- Root workspace
- `apps/backend`
- `apps/frontend`
- `packages/shared-types`

### 4. Verify structure
```bash
ls -la apps/
ls -la packages/
```

### 5. Test run
```bash
pnpm dev
```

Should start:
- Backend at http://localhost:4750
- Frontend at http://localhost:5173

## 🔧 Configuration Changes

### Root package.json
```json
{
  "name": "ui-dojo",
  "private": true,
  "workspaces": [
    "apps/*",
    "packages/*"
  ],
  "scripts": {
    "dev": "turbo run dev",
    "build": "turbo run build",
    "lint": "turbo run lint"
  }
}
```

### apps/backend/package.json
```json
{
  "name": "@ui-dojo/backend",  // Changed from ui-dojo-backend
  "dependencies": {
    "@ui-dojo/shared-types": "workspace:*"  // NEW!
  }
}
```

### apps/frontend/package.json
```json
{
  "name": "@ui-dojo/frontend",  // Changed from ui-dojo-frontend
  "dependencies": {
    "@ui-dojo/shared-types": "workspace:*"  // NEW!
  }
}
```

## 💡 New Features

### 1. Shared Types
```typescript
// apps/backend/src/index.ts
import { ChatRequest } from "@ui-dojo/shared-types";

// apps/frontend/src/App.tsx
import type { ChatResponse } from "@ui-dojo/shared-types";
```

### 2. Turborepo Caching
```bash
pnpm build    # First time: builds everything
pnpm build    # Second time: instant (cached)
```

### 3. Parallel Execution
```bash
pnpm dev      # Runs backend + frontend in parallel
```

### 4. Selective Builds
```bash
# Only build frontend
pnpm build --filter=@ui-dojo/frontend

# Only run backend dev
pnpm dev --filter=@ui-dojo/backend
```

### 5. Dependency Awareness
Turborepo knows `frontend` depends on `shared-types`, so it builds in correct order.

## 🎯 Command Changes

| Before (Separated) | After (Turborepo) |
|-------------------|-------------------|
| `cd backend && pnpm install` | `pnpm install` (root) |
| `cd backend && pnpm dev` | `pnpm dev --filter=@ui-dojo/backend` |
| `cd frontend && pnpm dev` | `pnpm dev --filter=@ui-dojo/frontend` |
| Two terminals | `pnpm dev` (single command) |
| `cd backend && pnpm build` | `pnpm build --filter=@ui-dojo/backend` |
| No caching | Turborepo cache ⚡ |

## 🐛 Troubleshooting

### "Cannot find module '@ui-dojo/shared-types'"

```bash
# Reinstall to link workspaces
pnpm install
```

### "Workspace not found"

Make sure your root `package.json` has:
```json
{
  "workspaces": [
    "apps/*",
    "packages/*"
  ]
}
```

### Backend or Frontend not starting

```bash
# Check they exist in apps/
ls apps/backend apps/frontend

# If not, they weren't moved
mv backend apps/
mv frontend apps/
```

### Turbo command not found

```bash
# Install turbo
pnpm add -Dw turbo

# Or use via pnpm
pnpm exec turbo dev
```

## ✅ Verification Checklist

- [ ] `apps/backend/` exists with all backend files
- [ ] `apps/frontend/` exists with all frontend files
- [ ] `packages/shared-types/` exists
- [ ] Root `package.json` has workspaces configured
- [ ] `turbo.json` exists
- [ ] `pnpm install` runs successfully
- [ ] `pnpm dev` starts both apps
- [ ] Backend accessible at http://localhost:4750
- [ ] Frontend accessible at http://localhost:5173
- [ ] No TypeScript errors
- [ ] Shared types import works

## 🎉 Benefits of Turborepo

1. **Single install**: `pnpm install` cho tất cả workspaces
2. **Parallel execution**: Dev và build nhanh hơn
3. **Smart caching**: Build một lần, reuse mãi mãi
4. **Shared packages**: Types được share giữa apps
5. **Better DX**: Commands đơn giản hơn
6. **Remote caching**: Share cache với team (optional)
7. **Dependency graph**: Tự động build theo đúng thứ tự

## 📚 Next Steps

1. ✅ Activate Turborepo files
2. ✅ Install dependencies: `pnpm install`
3. ✅ Test run: `pnpm dev`
4. 📖 Read: [README-TURBOREPO.md](./README-TURBOREPO.md)
5. 🚀 Start building!

## 🔗 Resources

- [Turborepo Docs](https://turbo.build/repo/docs)
- [PNPM Workspaces](https://pnpm.io/workspaces)
- [Monorepo Best Practices](https://monorepo.tools/)

---

**Migration Status**: ✅ Complete
**Next**: Run `pnpm install` then `pnpm dev`
