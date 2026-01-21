# Null4U API

Base URL: use the `api_base_url` output from Terraform.

## Posts

### GET /posts
List posts (newest first). Use `nextToken` as the last post UUID from the previous response.

Query params:
- `limit` (1-100, default 20)
- `nextToken` (optional UUID)

Response:
```json
{
  "ok": true,
  "items": [
    {
      "id": "uuid",
      "title": "Title",
      "createdAt": "2024-01-01T00:00:00.000Z",
      "updatedAt": "2024-01-01T00:00:00.000Z",
      "anonymousName": "Guest"
    }
  ],
  "nextToken": "uuid-or-null"
}
```

### GET /posts/{id}
Get a single post.

Response:
```json
{
  "ok": true,
  "item": {
    "id": "uuid",
    "title": "Title",
    "content": "Body",
    "createdAt": "2024-01-01T00:00:00.000Z",
    "updatedAt": "2024-01-01T00:00:00.000Z",
    "anonymousName": "Guest"
  }
}
```

### POST /posts
Create an anonymous post (password required for edit/delete later).

Request:
```json
{
  "title": "Title",
  "content": "Body",
  "anonymousName": "Guest",
  "password": "secret123"
}
```

Response:
```json
{
  "ok": true,
  "id": "uuid",
  "createdAt": "2024-01-01T00:00:00.000Z"
}
```

### PUT /posts/{id}
Update an anonymous post (password required).

Request:
```json
{
  "title": "New title",
  "content": "New body",
  "anonymousName": "Guest",
  "password": "secret123"
}
```

Response:
```json
{
  "ok": true,
  "id": "uuid",
  "updatedAt": "2024-01-01T00:00:00.000Z"
}
```

### DELETE /posts/{id}
Delete an anonymous post (password required).

Request:
```json
{
  "password": "secret123"
}
```

Response:
```json
{
  "ok": true,
  "id": "uuid"
}
```
