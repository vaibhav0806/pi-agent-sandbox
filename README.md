# Simple Model Abstraction Server

A lightweight Go HTTP server that abstracts chat completions across **OpenAI** and **Anthropic** models.

## Endpoints

### `GET /health`
Health check.

### `POST /chat`
Send a chat query to the specified provider and model.

**Request Body:**
```json
{
  "provider": "openai",
  "model": "gpt-4o",
  "query": "Hello, how are you?"
}
```

**Response:**
```json
{
  "content": "I'm doing well, thank you!"
}
```

## Supported Providers

- `openai` — uses `https://api.openai.com/v1/chat/completions`
- `anthropic` — uses `https://api.anthropic.com/v1/messages`

## Setup

1. Copy `.env.example` to `.env` and add your API keys:
   ```bash
   cp .env.example .env
   ```

2. Run the server:
   ```bash
   go run main.go
   ```

3. Send a request:
   ```bash
   curl -X POST http://localhost:8080/chat \
     -H "Content-Type: application/json" \
     -d '{"provider":"openai","model":"gpt-4o","query":"Say hello"}'
   ```

## Environment Variables

| Variable            | Description                        |
|---------------------|------------------------------------|
| `OPENAI_API_KEY`    | API key for OpenAI                 |
| `ANTHROPIC_API_KEY` | API key for Anthropic              |
| `PORT`              | Server port (default: `8080`)      |
