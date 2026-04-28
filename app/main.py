"""FastAPI application with health check endpoint."""

from fastapi import FastAPI
from fastapi.responses import PlainTextResponse

app = FastAPI(title="Health Service")


@app.get("/healthz", response_class=PlainTextResponse)
async def healthz() -> str:
    """Return a 200 OK health check response."""
    return "ok"
