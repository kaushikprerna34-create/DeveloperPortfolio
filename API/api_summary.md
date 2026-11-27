
# QUESTION 3 – API INTEGRATION

**Name:** Prerna Kaushik  
**Roll Number:** 2601730384  
**Date:** 27 November 2026  

## 1. Introduction
An API (Application Programming Interface) allows two software
applications to communicate and exchange data.

## 2. GitHub REST API
GitHub API was used to retrieve public profile information.

API Endpoint:
https://api.github.com/users/kaushikprerna34-create

Data collected:
- GitHub username
- Name
- Public repositories
- Followers
- Account creation date

The response was saved in github_profile.json.

## 3. JSONPlaceholder API
JSONPlaceholder is a free fake REST API used for testing.

API Endpoint:
https://jsonplaceholder.typicode.com/posts

The API returned sample post data in JSON format.
The response was saved in sample_posts.json.

## 4. HTTP Status Codes
- 200 OK: Request was successful.
- 404 Not Found: Requested resource was not found.
- 500 Internal Server Error: Server encountered an error.

## 5. jq Tool
jq is a command-line tool used to process JSON data.

Examples:
- jq length sample_posts.json – counts JSON array items.
- jq '.[0:5]' sample_posts.json – displays the first five posts.
- jq '{name:.name, repos:.public_repos}' github_profile.json – extracts selected profile fields.

## 6. Conclusion
Both APIs were accessed using curl. JSON responses were saved
and inspected using jq. This practical demonstrated how APIs
help applications exchange structured data.
