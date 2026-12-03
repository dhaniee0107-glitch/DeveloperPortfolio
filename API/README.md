# Reproduce the API exercise

Run these commands from the repository root in a Linux terminal. The committed JSON files preserve the responses used for the report. The commands below save a fresh pair in a temporary directory so you can compare them.

```bash
responses=$(mktemp -d)
curl -fsSL -w 'GitHub HTTP %{http_code}\n' \
  https://api.github.com/users/dhaniee0107-glitch -o "$responses/github_profile.json"
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' \
  "$responses/github_profile.json"

curl -fsSL -w 'Posts HTTP %{http_code}\n' \
  https://jsonplaceholder.typicode.com/posts -o "$responses/sample_posts.json"
jq length "$responses/sample_posts.json"

curl -sSL -o /dev/null -w 'Missing post HTTP %{http_code}\n' \
  https://jsonplaceholder.typicode.com/posts/999999
```

Read the [API summary](api_summary.md) for the field mapping and status codes, or compare the [observed output](observed_output.txt) with your run.
