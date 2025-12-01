# UI Dojo Backend

Mastra-powered backend server với agents, tools, và workflows.

## Setup

1. **Install dependencies:**
   ```bash
   pnpm install
   ```

2. **Setup environment variables:**
   ```bash
   cp .env.example .env
   # Edit .env và thêm OPENAI_API_KEY của bạn
   ```

3. **Start development server:**
   ```bash
   pnpm run dev
   ```

   Server sẽ chạy tại `http://localhost:4750`

## Scripts

- `pnpm run dev` - Start Mastra development server
- `pnpm run build` - Build cho production
- `pnpm run start` - Start production server

## API Endpoints

- `/chat/:agentId` - Chat với agent cụ thể
- `/workflow/:workflowId` - Thực thi workflow
- `/workflow-agent-text-stream` - Workflow với agent text streaming
- `/network` - Agent network với routing
- `/network-custom-events` - Agent network với custom events
- `/copilotkit` - CopilotKit integration

## Structure

```
backend/
├── src/
│   ├── index.ts          # Mastra server configuration
│   ├── shared.ts         # Shared utilities
│   ├── agents/          # AI agents
│   ├── tools/           # Agent tools
│   └── workflows/       # Multi-step workflows
├── package.json
└── tsconfig.json
```
