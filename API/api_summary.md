# REST API Interaction Summary — Q3 (CO3)

- **Endpoints Tested:**
  - `https://api.github.com/users/ParthTheG` (HTTP `200 OK` — retrieved account metadata, repository count, and timestamps)
  - `https://api.github.com/users/this_user_does_not_exist_123456` (HTTP `404 Not Found` — verified error status handling)
  - `https://jsonplaceholder.typicode.com/posts` (HTTP `200 OK` — retrieved 100 sample JSON post objects)
- **Tools Used:** `curl` for HTTP requests and status code inspection (`-w "%{http_code}"`), `jq` for pretty-printing and filtering JSON fields, and Python (`script.py`) for local data processing.
