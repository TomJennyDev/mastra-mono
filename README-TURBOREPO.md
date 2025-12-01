# UI Dojo - Turborepo Monorepo

Mastra showcase với **Turborepo** monorepo setup - tích hợp AI frameworks (AI SDK, Assistant UI, CopilotKit).

## 📦 Monorepo Structure

```
ui-dojo/
├── apps/
│   ├── backend/          # Mastra server (Node.js)
│   └── frontend/         # React + Vite app
├── packages/
│   └── shared-types/     # Shared TypeScript types
├── turbo.json            # Turborepo configuration
└── package.json          # Root workspace config
```

## 🚀 Quick Start

### 1. Install dependencies
```bash
pnpm install
```

Lệnh này sẽ install dependencies cho tất cả workspaces (backend, frontend, shared-types).

### 2. Setup environment variables

**Backend** - `apps/backend/.env`:
```bash
cp apps/backend/.env.example apps/backend/.env
# Add your OPENAI_API_KEY
```

**Frontend** - `apps/frontend/.env`:
```bash
# Already configured
VITE_MASTRA_BASE_URL=http://localhost:4750
```

### 3. Run development servers

```bash
# Chạy cả backend và frontend cùng lúc
pnpm dev
```

Turborepo sẽ tự động chạy:
- Backend tại: http://localhost:4750
- Frontend tại: http://localhost:5173

## 🎯 Turborepo Commands

### Development
```bash
pnpm dev              # Run all apps in dev mode
pnpm dev --filter=@ui-dojo/backend   # Chỉ backend
pnpm dev --filter=@ui-dojo/frontend  # Chỉ frontend
```

### Build
```bash
pnpm build            # Build all apps
pnpm build --filter=@ui-dojo/backend   # Chỉ backend
pnpm build --filter=@ui-dojo/frontend  # Chỉ frontend
```

### Linting & Type checking
```bash
pnpm lint             # Lint all apps
pnpm type-check       # Type check all apps
pnpm format           # Format all files
```

### Clean
```bash
pnpm clean            # Clean all build outputs
```

## 📂 Workspaces

### Apps

#### `@ui-dojo/backend`
Mastra server với AI agents, tools, và workflows.

```bash
cd apps/backend
pnpm dev              # Start Mastra server
```

**Features:**
- 12 AI Agents
- 9 Tools
- 5 Workflows
- REST API endpoints

[Xem chi tiết →](./apps/backend/README.md)

#### `@ui-dojo/frontend`
React + Vite frontend với multiple AI framework demos.

```bash
cd apps/frontend
pnpm dev              # Start Vite dev server
```

**Features:**
- AI SDK demos
- Assistant UI integration
- CopilotKit integration
- Generative UIs
- Agent networks

[Xem chi tiết →](./apps/frontend/README.md)

### Packages

#### `@ui-dojo/shared-types`
Shared TypeScript types và Zod schemas.

```typescript
// Backend usage
import { ChatRequest } from "@ui-dojo/shared-types";

// Frontend usage
import type { ChatResponse } from "@ui-dojo/shared-types";
```

**Types:**
- `AgentMessage` - Chat messages
- `ChatRequest/Response` - API types
- `WorkflowExecution` - Workflow types
- `Agent`, `Tool` - Metadata types

[Xem chi tiết →](./packages/shared-types/README.md)

## 💡 Turborepo Benefits

### 1. **Intelligent Caching**
```bash
pnpm build    # First time: builds everything
pnpm build    # Second time: uses cache (instant!)
```

### 2. **Parallel Execution**
```bash
pnpm dev      # Runs backend + frontend in parallel
```

### 3. **Dependency Graph**
Turborepo tự động hiểu dependencies:
```
frontend → shared-types
backend → shared-types
```

### 4. **Selective Builds**
```bash
# Only build affected apps
pnpm build --filter=@ui-dojo/frontend...[HEAD^]
```

### 5. **Remote Caching** (Optional)
```bash
turbo login
turbo link
# Share cache với team
```

## 🔧 Configuration

### `turbo.json`
Định nghĩa pipeline tasks:

```json
{
  "tasks": {
    "build": {
      "dependsOn": ["^build"],
      "outputs": ["dist/**"]
    },
    "dev": {
      "cache": false,
      "persistent": true
    }
  }
}
```

### Root `package.json`
Workspace configuration:

```json
{
  "workspaces": [
    "apps/*",
    "packages/*"
  ]
}
```

## 🎨 Adding New Workspaces

### Add new app
```bash
mkdir apps/new-app
cd apps/new-app
pnpm init
# Set name to @ui-dojo/new-app
```

### Add new package
```bash
mkdir packages/new-package
cd packages/new-package
pnpm init
# Set name to @ui-dojo/new-package
```

### Use shared package
```json
// In apps/*/package.json
{
  "dependencies": {
    "@ui-dojo/shared-types": "workspace:*"
  }
}
```

## 📊 Monorepo vs Separated

| Aspect | Monorepo (Current) | Separated (Old) |
|--------|-------------------|-----------------|
| **Install** | Single `pnpm install` | 2 separate installs |
| **Run dev** | Single `pnpm dev` | 2 terminals |
| **Build** | `pnpm build` | 2 separate builds |
| **Types** | Shared via workspace | Duplicated |
| **Caching** | Turborepo cache | No caching |
| **Deployment** | Deploy individually | Deploy individually |

## 🚀 Deployment

### Backend (Railway example)
```bash
# Railway will auto-detect apps/backend
railway up --service backend
```

### Frontend (Vercel example)
```bash
# Vercel will auto-detect apps/frontend
vercel --prod
```

### Environment Variables

**Backend**:
- `OPENAI_API_KEY`
- `PORT=4750`
- `CORS_ORIGIN`

**Frontend**:
- `VITE_MASTRA_BASE_URL`

## 🐛 Troubleshooting

### "Workspace not found"
```bash
pnpm install    # Reinstall to link workspaces
```

### "Module not found: @ui-dojo/shared-types"
```bash
cd packages/shared-types
pnpm install
cd ../..
pnpm install
```

### Cache issues
```bash
turbo clean     # Clear Turborepo cache
pnpm clean      # Clean all build outputs
```

## 📚 Learn More

- [Turborepo Docs](https://turbo.build/repo/docs)
- [Mastra Docs](https://mastra.ai/docs)
- [PNPM Workspaces](https://pnpm.io/workspaces)
- [AI SDK](https://sdk.vercel.ai/docs)

## 🎯 Next Steps

1. ✅ Install dependencies: `pnpm install`
2. ✅ Setup environment: `cp apps/backend/.env.example apps/backend/.env`
3. ✅ Run dev: `pnpm dev`
4. 🎨 Start building!

---

**Powered by** Turborepo + Mastra + React + Vite
