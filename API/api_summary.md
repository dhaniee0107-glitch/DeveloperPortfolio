# API summary

A REST API exposes resources at URLs so that a client can request data or other operations through HTTP. I used GET with curl and saved the JSON responses locally, then used jq to inspect the files.

- **200 OK:** GitHub returned the profile and JSONPlaceholder returned the list of posts. The list contained 100 entries.
- **404 Not Found:** JSONPlaceholder returned 404 for the nonexistent post 999999.

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq length API/sample_posts.json
```

The braces create a new object. Each left-hand key is the output label. The expression on the right reads the original field. The GitHub name field was null in the captured response. The length filter counts the entries in the posts array.

Run `python3 API/read_api.py` to inspect the same saved files with Python.
