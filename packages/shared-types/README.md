># @ui-dojo/shared-types

Shared TypeScript types và Zod schemas cho backend và frontend.

## Usage

### In Backend (apps/backend)
```typescript
import { ChatRequest, ChatRequestSchema } from "@ui-dojo/shared-types";

// Validate request
const request = ChatRequestSchema.parse(data);
```

### In Frontend (apps/frontend)
```typescript
import type { ChatResponse, Agent } from "@ui-dojo/shared-types";

const response: ChatResponse = await fetch(...);
```

## Types Included

- `AgentMessage` - Chat message structure
- `ChatRequest/Response` - Chat API types
- `WorkflowExecution` - Workflow status types
- `Agent` - Agent metadata
- `Tool` - Tool definition
- `ApiResponse` - Standard API response format
