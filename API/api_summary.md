# API Interaction Summary

## What is a REST API?
A REST API allows client applications to communicate with a server over HTTP using standard methods like GET, POST, PUT, and DELETE. It typically sends and receives structured data in JSON format so systems can interact cleanly over the web.

## HTTP Status Codes Observed
- **200 OK:** The request succeeded and the server returned the requested data (for example, fetching a valid GitHub profile or sample posts).
- **404 Not Found:** The requested resource or endpoint does not exist on the server (for example, calling an invalid username or wrong URL).

## jq Filter Explanation
Filter used:
`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `cat API/github_profile.json` reads the saved JSON file and passes it to `jq`.
- `{...}` creates a new JSON object with only the selected keys.
- `name:.name`, `repos:.public_repos`, `followers:.followers`, and `joined:.created_at` pull those specific values from the GitHub response.
