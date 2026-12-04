# REST API Documentation

## 1. What is a REST API?

A REST API allows applications to communicate and exchange data over HTTP. It commonly uses methods such as GET, POST, PUT, and DELETE.

## 2. HTTP Status Codes

- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## 3. GitHub API

Endpoint: https://api.github.com/users/yashsaini4407-pixel

The GitHub API was used to retrieve public profile information.

### Extracted Information

- Name: Yash
- Public Repositories: 8
- Followers: 0
- Account Created: 2026-11-06

The jq filter used:

    jq '{name, public_repos, followers, created_at}' API/github_profile.json

## 4. JSONPlaceholder API

Endpoint: https://jsonplaceholder.typicode.com/posts

The API was used to retrieve sample post data.

Total posts retrieved: 100

The jq command used:

    jq 'length' API/sample_posts.json

## 5. Conclusion

Both APIs were accessed successfully using curl. The downloaded JSON files were processed using jq.
