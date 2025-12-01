# UI Dojo Frontend

React + Vite frontend cho UI Dojo - một showcase các framework AI UI tích hợp với Mastra.

## Setup

1. **Install dependencies:**
   ```bash
   pnpm install
   ```

2. **Setup environment variables:**
   ```bash
   cp .env.example .env
   # Đảm bảo VITE_MASTRA_BASE_URL trỏ đến backend (mặc định: http://localhost:4750)
   ```

3. **Start development server:**
   ```bash
   pnpm run dev
   ```

   App sẽ chạy tại `http://localhost:5173`

## Prerequisites

Đảm bảo backend server đang chạy tại `http://localhost:4750` trước khi start frontend.

## Scripts

- `pnpm run dev` - Start Vite development server
- `pnpm run build` - Build cho production
- `pnpm run preview` - Preview production build
- `pnpm run lint` - Lint code
- `pnpm run format` - Format code với Prettier

## Features

### Framework Comparisons
- **AI SDK** - Chat với Vercel AI SDK
- **Assistant UI** - Chat với Assistant UI components
- **CopilotKit** - Chat với CopilotKit integration

### Advanced Patterns
- **Generative UIs** - Custom UI components cho tool responses
- **Workflows** - Multi-step workflows với streaming
- **Agent Networks** - Multiple agents phối hợp thông qua routing
- **Client Tools** - Client-side tools với mỗi framework

## Structure

```
frontend/
├── src/
│   ├── components/      # UI components
│   │   ├── ui/         # shadcn/ui components
│   │   ├── ai-elements/ # AI-specific components
│   │   └── assistant-ui/ # Assistant UI components
│   ├── hooks/          # React hooks
│   ├── lib/            # Utilities
│   ├── pages/          # Page components
│   ├── App.tsx         # Main app component
│   ├── main.tsx        # Entry point
│   └── constants.ts    # Constants (API URL, etc.)
├── public/             # Static assets
├── index.html
├── vite.config.ts
└── package.json
```

## Development

Frontend sử dụng Vite proxy để forward requests từ `/api/*` đến backend server. Điều này giúp tránh CORS issues trong development.

Để thay đổi backend URL, update `VITE_MASTRA_BASE_URL` trong `.env` file.
