# pi-agent-sandbox

## Endpoints

- `GET /healthz` — Returns `200 OK` with body `ok`.

## Running

```bash
pip install -r requirements.txt
uvicorn app.main:app --reload
```

## Testing

```bash
pytest
```
