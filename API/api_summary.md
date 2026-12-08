# API Interaction Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet. It uses HTTP methods to request and exchange data between a client and a server.

## 2. HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. jq Filter Used

Command:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- `jq` is used to process and extract data from JSON files.
- `.name` extracts the GitHub user's name.
- `.public_repos` extracts the number of public repositories.
- `.followers` extracts the follower count.
- `.created_at` extracts the account creation date.

## 4. API Data Collected

- `github_profile.json` contains my GitHub profile information.
- `sample_posts.json` contains 100 sample posts fetched from JSONPlaceholder.
