# API Summary – Himanshu Sahu

## 1. What is a REST API?

A REST API is a way for applications to communicate with each other over HTTP.
It allows clients to request and exchange data with servers using standard HTTP methods.

## 2. HTTP Status Codes

- 200 OK: The request was successful and the server returned the requested data.
- 404 Not Found: The requested resource could not be found on the server.

## 3. GitHub API

API URL:
https://api.github.com/users/himaanshusahu3232-cpu

The GitHub API returns profile information in JSON format.

Fields extracted using jq:
- name
- public_repos
- followers
- created_at

## 4. JSONPlaceholder API

API URL:
https://jsonplaceholder.typicode.com/posts

The API returned 100 sample posts.

Command used:
curl -s https://jsonplaceholder.typicode.com/posts > API/sample_posts.json

Command to count posts:
jq length API/sample_posts.json

## 5. jq Explanation

The jq command is used to process and extract data from JSON files.

Example:
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json

- name extracts the GitHub profile name.
- public_repos extracts the public repository count.
- followers extracts the follower count.
- created_at extracts the account creation date.
