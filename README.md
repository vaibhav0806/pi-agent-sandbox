# version-api

A minimal Haskell web service that exposes a single `/version` endpoint.

## Building

```bash
cabal build
cabal run
```

## API

### `GET /version`

Returns the current Git commit SHA and the uptime of the running service in seconds.

#### Example Request

```bash
curl http://localhost:8080/version
```

#### Example Response

```json
{
  "commitSHA": "a40ab5927ea642e6dd5e3ad959bd33d51da437bc",
  "uptimeInSeconds": 42.123
}
```
