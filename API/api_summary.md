# REST API Interaction & JSON Analysis Summary

- **Student:** Sagar Banik (Roll No: `2601060038`)
- **Course:** Computer Fundamentals & Career Pathways (`CSE103`) — K.R. Mangalam University

---

## 1. What Is a REST API?

A **REST API** (Representational State Transfer Application Programming Interface) is a standardised way for two software applications to exchange data over HTTP using standard request methods such as `GET`, `POST`, `PUT`, and `DELETE`. Instead of scraping visual web pages, a client sends an HTTP request to a resource URL (endpoint) and receives structured, machine-readable data—typically in JSON format—along with an HTTP status code indicating whether the request succeeded.

---

## 2. HTTP Status Codes Observed

| Status Code | Meaning | Command Tested | Observation |
|-------------|---------|----------------|-------------|
| **`200 OK`** | The request succeeded and the server returned the requested JSON resource in the response body. | `curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/SagarBanik840` | Returned `200`; `github_profile.json` and `sample_posts.json` (`100` items) both fetched cleanly with `200`. |
| **`404 Not Found`** | The server is reachable, but the requested endpoint or resource does not exist on the server. | `curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/nonexistent-cse103-user-999999` | Returned `404` with a JSON error payload (`"message": "Not Found"`). |

---

## 3. `jq` Filters & Breakdown

### A. Extracting GitHub Profile Fields

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

**How each part of the filter works:**
- `cat API/github_profile.json | jq ...` — Pipes the saved GitHub user JSON response from standard output into `jq` for parsing.
- `{ ... }` — Constructs a brand-new JSON object containing only the selected fields rather than printing the entire 30+ field GitHub response.
- `name:.name` — Maps the input `.name` field directly to the output key `"name"`.
- `repos:.public_repos` — Renames the input `.public_repos` count to a cleaner `"repos"` key.
- `followers:.followers` — Extracts `.followers` into the `"followers"` key.
- `joined:.created_at` — Renames the ISO-8601 account creation timestamp `.created_at` to `"joined"`.

**Actual Output:**
```json
{
  "name": "Sagar Banik",
  "repos": 8,
  "followers": 0,
  "joined": "2020-10-18T10:08:18Z"
}
```

### B. Counting JSONPlaceholder Posts

```bash
cat API/sample_posts.json | jq length
```

- `length` returns the number of elements in the top-level JSON array stored in [`sample_posts.json`](./sample_posts.json), which evaluates to **`100`**.
