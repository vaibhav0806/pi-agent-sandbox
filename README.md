# pi-agent-sandbox

## Endpoints

### `GET /version`

Returns the current Git commit SHA.

**Response**

- `200 OK`

```json
{
  "commit": "a40ab5927ea642e6dd5e3ad959bd33d51da437bc"
}
```

- `500 Internal Server Error` — returned when the commit SHA cannot be retrieved.

```json
{
  "error": "Failed to retrieve commit SHA"
}
```
