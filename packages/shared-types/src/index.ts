import { z } from "zod";

// Agent related types
export const AgentMessageSchema = z.object({
  id: z.string(),
  role: z.enum(["user", "assistant", "system"]),
  content: z.string(),
  timestamp: z.date().optional(),
});

export type AgentMessage = z.infer<typeof AgentMessageSchema>;

// Chat request/response types
export const ChatRequestSchema = z.object({
  message: z.string(),
  agentId: z.string(),
  threadId: z.string().optional(),
});

export type ChatRequest = z.infer<typeof ChatRequestSchema>;

export const ChatResponseSchema = z.object({
  message: z.string(),
  threadId: z.string(),
});

export type ChatResponse = z.infer<typeof ChatResponseSchema>;

// Workflow types
export const WorkflowStatusSchema = z.enum([
  "idle",
  "running",
  "completed",
  "failed",
  "suspended",
]);

export type WorkflowStatus = z.infer<typeof WorkflowStatusSchema>;

export const WorkflowExecutionSchema = z.object({
  id: z.string(),
  workflowId: z.string(),
  status: WorkflowStatusSchema,
  startedAt: z.date(),
  completedAt: z.date().optional(),
});

export type WorkflowExecution = z.infer<typeof WorkflowExecutionSchema>;

// Agent types
export const AgentSchema = z.object({
  id: z.string(),
  name: z.string(),
  description: z.string(),
  model: z.string().optional(),
});

export type Agent = z.infer<typeof AgentSchema>;

// Tool types
export const ToolSchema = z.object({
  id: z.string(),
  name: z.string(),
  description: z.string(),
  parameters: z.record(z.string(), z.any()),
});

export type Tool = z.infer<typeof ToolSchema>;

// API Response types
export const ApiSuccessResponseSchema = z.object({
  success: z.literal(true),
  data: z.any(),
});

export const ApiErrorResponseSchema = z.object({
  success: z.literal(false),
  error: z.string(),
  code: z.string().optional(),
});

export const ApiResponseSchema = z.union([
  ApiSuccessResponseSchema,
  ApiErrorResponseSchema,
]);

export type ApiResponse = z.infer<typeof ApiResponseSchema>;

// Weather types
export type WeatherIconName =
  | "sun"
  | "cloud-sun"
  | "cloudy"
  | "cloud-fog"
  | "cloud-drizzle"
  | "cloud-rain"
  | "cloud-rain-wind"
  | "cloud-snow"
  | "snowflake"
  | "cloud-lightning"
  | "cloud-hail"
  | "cloud";

export const forecastSchema = z.object({
  date: z.string(),
  maxTemp: z.number(),
  minTemp: z.number(),
  precipitationChance: z.number(),
  temperature: z.number(),
  feelsLike: z.number(),
  humidity: z.number(),
  windSpeed: z.number(),
  windGust: z.number(),
  conditions: z.string(),
  location: z.string(),
  icon: z.string(),
});

export type Forecast = z.infer<typeof forecastSchema>;

// Client-side tool function
export function changeBgColor(color: string) {
  // @ts-expect-error - DOM APIs only available in browser
  if (typeof window !== "undefined") {
    // @ts-expect-error - DOM APIs only available in browser
    document.body.style.setProperty("--background", color);
  }
}
