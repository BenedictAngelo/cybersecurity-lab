# cURL Cheatsheet

A practical reference for **cURL (Client URL)**, a command-line tool used to transfer data to and from servers using various protocols.

cURL is especially useful in networking and penetration testing for interacting with web servers, inspecting HTTP responses, testing endpoints, sending custom requests, and troubleshooting web applications.

> **Use responsibly:** Only interact with systems you own or have explicit permission to test, such as authorized HTB labs.

## Table of Contents

- [1. Introduction](#1-introduction)
- [2. Installation](#2-installation)
- [3. Basic Syntax](#3-basic-syntax)
- [4. HTTP Requests](#4-http-requests)
- [5. HTTP Methods](#5-http-methods)
- [6. Request Headers](#6-request-headers)
- [7. Response Headers](#7-response-headers)
- [8. GET and POST Requests](#8-get-and-post-requests)
- [9. Sending Data](#9-sending-data)
- [10. Cookies and Sessions](#10-cookies-and-sessions)
- [11. Authentication](#11-authentication)
- [12. Redirects](#12-redirects)
- [13. Response Output and Inspection](#13-response-output-and-inspection)
- [14. File Transfers](#14-file-transfers)
- [15. HTTPS and TLS](#15-https-and-tls)
- [16. Proxies](#16-proxies)
- [17. Timing and Troubleshooting](#17-timing-and-troubleshooting)
- [18. Useful Options](#18-useful-options)
- [19. Practical Penetration Testing Workflows](#19-practical-penetration-testing-workflows)
- [20. Common Errors](#20-common-errors)
- [21. Quick Reference](#21-quick-reference)
- [22. References](#22-references)

---

## 1. Introduction

cURL is a command-line tool that allows you to communicate with remote servers using different protocols.

It is commonly used with HTTP and HTTPS, but also supports protocols such as FTP, SFTP, SCP, SMTP, and others, depending on the build.

In penetration testing, cURL is particularly useful for:

- Inspecting HTTP response headers.
- Sending custom HTTP requests.
- Testing web application endpoints.
- Interacting with REST APIs.
- Manipulating request headers.
- Working with cookies and sessions.
- Testing authentication mechanisms.
- Uploading and downloading files.
- Inspecting redirects and server responses.

### cURL vs wget

Both tools can download files, but their primary use cases differ.

| cURL                                               | wget                                         |
| -------------------------------------------------- | -------------------------------------------- |
| Designed for transferring data with many protocols | Primarily designed for downloading files     |
| Excellent for custom HTTP requests                 | Excellent for recursive downloads            |
| Supports custom headers and HTTP methods           | Supports HTTP and FTP downloads              |
| Commonly used for API interaction                  | Commonly used for website and file retrieval |
| Can display raw server responses                   | Usually saves retrieved content to files     |

---

## 2. Installation

### Debian / Ubuntu / Kali

```bash
sudo apt update
sudo apt install curl
```

### Nix

Add cURL to your Nix package configuration:

```nix
environment.systemPackages = with pkgs; [
  curl
];
```

Or use a temporary shell:

```bash
nix shell nixpkgs#curl
```

### Verify installation

```bash
curl --version
```

This displays the installed version, supported protocols, and available features.

---

## 3. Basic Syntax

General syntax:

```bash
curl [OPTIONS] URL
```

The simplest request:

```bash
curl http://example.com
```

This sends an HTTP GET request and prints the response body to standard output.

### Basic examples

```bash
# Request a website
curl http://example.com

# Request an HTTPS website
curl https://example.com

# Display response headers and body
curl -i http://example.com

# Display response headers only
curl -I http://example.com

# Display detailed request information
curl -v http://example.com

# Save response body to a file
curl -o page.html http://example.com
```

### Understanding the request-response cycle

When you execute:

```bash
curl http://example.com
```

The general process is:

1. cURL resolves the hostname through DNS.
2. It establishes a connection to the destination server.
3. It sends an HTTP request.
4. The server processes the request.
5. The server sends an HTTP response.
6. cURL displays the response body.

An HTTP response generally contains:

```text
HTTP/1.1 200 OK
Content-Type: text/html
Content-Length: 1256

<html>
    ...
</html>
```

The response consists of a status line, headers, a blank line, and an optional body.

---

## 4. HTTP Requests

### GET request

GET is the default HTTP method used by cURL.

```bash
curl http://example.com
```

Explicitly specify GET:

```bash
curl -X GET http://example.com
```

### HEAD request

A HEAD request asks the server for response headers without requesting the response body.

```bash
curl -I http://example.com
```

Equivalent explicit method:

```bash
curl -X HEAD http://example.com
```

Prefer `-I` for ordinary HEAD requests.

### POST request

```bash
curl -X POST http://example.com/login
```

This sends a POST request without any request body.

### PUT request

```bash
curl -X PUT http://example.com/api/users/1
```

### DELETE request

```bash
curl -X DELETE http://example.com/api/users/1
```

### PATCH request

```bash
curl -X PATCH http://example.com/api/users/1
```

### Common HTTP methods

| Method    | Purpose                                                |
| --------- | ------------------------------------------------------ |
| `GET`     | Retrieve a resource                                    |
| `HEAD`    | Retrieve response headers only                         |
| `POST`    | Submit data or create a resource                       |
| `PUT`     | Create or replace a resource                           |
| `PATCH`   | Partially modify a resource                            |
| `DELETE`  | Delete a resource                                      |
| `OPTIONS` | Discover communication options                         |
| `TRACE`   | Diagnostic method that echoes a request, if supported  |
| `CONNECT` | Establish a tunnel, commonly for HTTPS through a proxy |

**Important:** `-X` changes the method string cURL sends. It does not automatically configure the appropriate request body or behavior for that method.

---

## 5. Request Headers

HTTP headers provide additional information about a request.

Use `-H` or `--header` to specify custom headers.

### Basic custom header

```bash
curl -H "User-Agent: Mozilla/5.0" http://example.com
```

### Multiple headers

```bash
curl http://example.com \
  -H "User-Agent: Mozilla/5.0" \
  -H "Accept: text/html" \
  -H "Connection: close"
```

### Common HTTP headers

| Header            | Purpose                                                               |
| ----------------- | --------------------------------------------------------------------- |
| `Host`            | Identifies the requested hostname                                     |
| `User-Agent`      | Identifies the client                                                 |
| `Accept`          | Specifies acceptable response media types                             |
| `Content-Type`    | Describes the request body format                                     |
| `Content-Length`  | Specifies the body size                                               |
| `Authorization`   | Carries authentication credentials                                    |
| `Cookie`          | Sends stored cookies                                                  |
| `Referer`         | Identifies the referring page                                         |
| `Origin`          | Identifies the origin of a request                                    |
| `Accept-Language` | Specifies preferred languages                                         |
| `X-Forwarded-For` | Commonly used to communicate an originating client IP through proxies |

### Change User-Agent

```bash
curl http://example.com \
  -H "User-Agent: Mozilla/5.0"
```

Alternatively, use:

```bash
curl -A "Mozilla/5.0" http://example.com
```

### Change Host header

This is useful when investigating virtual hosts.

```bash
curl http://10.10.10.10 \
  -H "Host: dev.example.com"
```

The TCP connection goes to the specified IP, while the HTTP request identifies `dev.example.com` as the requested host.

For HTTPS, the TLS SNI hostname may also matter. Changing only the HTTP `Host` header does not necessarily change the TLS hostname used during the handshake.

### Inspect outgoing request headers

```bash
curl -v http://example.com
```

Look for lines beginning with `>`.

Example:

```text
> GET / HTTP/1.1
> Host: example.com
> User-Agent: curl/8.x
> Accept: */*
```

---

## 6. Response Headers

Response headers are sent by the server to describe the response.

### Display headers and body

```bash
curl -i http://example.com
```

### Display headers only

```bash
curl -I http://example.com
```

### Display detailed connection information

```bash
curl -v http://example.com
```

Look for lines beginning with `<` to identify incoming response headers.

Example:

```text
< HTTP/1.1 200 OK
< Server: nginx
< Content-Type: text/html
< Content-Length: 1256
```

### Common response headers

| Header                      | Purpose                                |
| --------------------------- | -------------------------------------- |
| `Server`                    | May identify the web server software   |
| `Content-Type`              | Describes the response body format     |
| `Content-Length`            | Response body size                     |
| `Set-Cookie`                | Sets a cookie in the client            |
| `Location`                  | Specifies a redirect destination       |
| `Date`                      | Response date                          |
| `Cache-Control`             | Defines caching behavior               |
| `WWW-Authenticate`          | Describes an authentication challenge  |
| `Strict-Transport-Security` | Instructs browsers to use HTTPS        |
| `X-Frame-Options`           | Controls framing behavior              |
| `Content-Security-Policy`   | Defines browser content security rules |

### Why response headers matter in pentesting

Headers can reveal useful information about an application.

For example:

```text
Server: Apache/2.4.x
X-Powered-By: PHP
Set-Cookie: PHPSESSID=...
```

This may suggest:

- The web server uses Apache.
- The application may use PHP.
- The application uses PHP session cookies.

However, headers can be removed, customized, or misleading. Treat them as clues rather than definitive proof.

---

## 7. GET and POST Requests

### Basic GET request

```bash
curl "http://example.com/search?q=admin"
```

### GET request with multiple parameters

```bash
curl "http://example.com/search?q=admin&page=2"
```

### URL encode parameters automatically

Use `--get` and `--data-urlencode`:

```bash
curl --get http://example.com/search \
  --data-urlencode "q=hello world" \
  --data-urlencode "category=web security"
```

This builds a URL with properly encoded query parameters.

### Basic POST request

```bash
curl -X POST http://example.com/login \
  -d "username=admin&password=password"
```

`-d` or `--data` sends request data and normally causes cURL to use POST if you have not explicitly selected another method.

### POST with explicit content type

```bash
curl http://example.com/login \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=admin&password=password"
```

### JSON POST request

```bash
curl http://example.com/api/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}'
```

### Pretty-print JSON responses

If `jq` is installed:

```bash
curl -s http://example.com/api/users | jq
```

Or:

```bash
curl -s http://example.com/api/users | jq '.'
```

---

## 8. Sending Data

cURL supports multiple ways of sending request data.

### `-d` — Send data

```bash
curl -d "username=admin&password=password" \
  http://example.com/login
```

### `--data-urlencode` — URL-encode data

```bash
curl --data-urlencode "username=hello world" \
  http://example.com/login
```

### `--data-raw` — Send raw data

```bash
curl --data-raw '{"name":"test"}' \
  -H "Content-Type: application/json" \
  http://example.com/api
```

Unlike `--data`, `--data-raw` does not interpret a leading `@` as a filename.

### `--data-binary` — Send binary data

```bash
curl --data-binary @payload.bin \
  http://example.com/upload
```

This sends the file contents without the usual form-data encoding.

### `--json` — Send JSON

Modern cURL versions support the `--json` convenience option:

```bash
curl --json '{"username":"admin"}' \
  http://example.com/api
```

It sets the JSON-related request headers and sends the supplied data.

Check your installed version if this option is unavailable.

---

## 9. Cookies and Sessions

Cookies are small pieces of data that a server asks a client to store and send back with future requests.

They are commonly used for authentication sessions and user preferences.

### Send a cookie manually

```bash
curl http://example.com \
  -H "Cookie: session=abc123"
```

Alternatively:

```bash
curl --cookie "session=abc123" http://example.com
```

### Save cookies to a file

```bash
curl -c cookies.txt http://example.com
```

`-c` means cookie jar output.

### Read cookies from a file

```bash
curl -b cookies.txt http://example.com/dashboard
```

`-b` means cookie input.

### Save and reuse cookies

```bash
curl -c cookies.txt http://example.com/login
```

Then:

```bash
curl -b cookies.txt http://example.com/dashboard
```

### Combine cookie input and output

```bash
curl -b cookies.txt -c cookies.txt \
  http://example.com/dashboard
```

This reads cookies from the file and updates the cookie jar with cookies received from the server.

**Pentesting note:** Session cookies can be important evidence when investigating authentication and session-management behavior. Treat them as credentials: never publish real session tokens in notes or Git repositories.

---

## 10. Authentication

### HTTP Basic Authentication

Use `-u` or `--user`:

```bash
curl -u admin:password http://example.com/admin
```

cURL constructs the appropriate Basic Authentication header.

You can also provide only the username:

```bash
curl -u admin http://example.com/admin
```

cURL will prompt for the password.

### Bearer token authentication

```bash
curl http://example.com/api/users \
  -H "Authorization: Bearer YOUR_TOKEN"
```

### Custom authorization header

```bash
curl http://example.com/api \
  -H "Authorization: Custom YOUR_TOKEN"
```

### Digest authentication

```bash
curl --digest -u admin:password \
  http://example.com/protected
```

### NTLM authentication

```bash
curl --ntlm -u 'DOMAIN\username:password' \
  http://example.com
```

Support depends on the cURL build and server configuration.

**Security note:** Avoid placing real passwords and tokens directly in shell commands. They can be exposed through shell history or process listings. Use interactive prompts or safer secret-management methods where possible.

---

## 11. Redirects

Servers often redirect clients from one URL to another.

For example:

```text
HTTP/1.1 301 Moved Permanently
Location: https://example.com/
```

### Display redirect response without following it

```bash
curl -I http://example.com
```

### Follow redirects

Use `-L` or `--location`:

```bash
curl -L http://example.com
```

### Limit the number of redirects

```bash
curl -L --max-redirs 5 http://example.com
```

### Display headers across redirects

```bash
curl -IL http://example.com
```

### Why redirects matter

Redirects can reveal:

- HTTP to HTTPS enforcement.
- Canonical hostnames.
- Login redirects.
- Application routing behavior.
- Internal or unexpected redirect destinations.

Be careful when following redirects from untrusted sources, especially if credentials or sensitive headers are involved.

---

## 12. Response Output and Inspection

### Display response body

```bash
curl http://example.com
```

### Save output to a named file

```bash
curl -o page.html http://example.com
```

### Save using the remote filename

```bash
curl -O http://example.com/file.zip
```

`-O` uses the filename from the URL path.

### Include response headers

```bash
curl -i http://example.com
```

### Display verbose information

```bash
curl -v http://example.com
```

### Display only response headers

```bash
curl -sI http://example.com
```

### Display HTTP response code

```bash
curl -s -o /dev/null -w "%{http_code}\n" http://example.com
```

Example output:

```text
200
```

### Display multiple metrics

```bash
curl -s -o /dev/null \
  -w "HTTP Code: %{http_code}\nTime: %{time_total}s\nSize: %{size_download} bytes\n" \
  http://example.com
```

### Useful `-w` variables

| Variable                | Description                       |
| ----------------------- | --------------------------------- |
| `%{http_code}`          | HTTP response status code         |
| `%{url_effective}`      | Final URL                         |
| `%{time_total}`         | Total transfer time               |
| `%{time_connect}`       | Time until connection established |
| `%{time_namelookup}`    | DNS lookup time                   |
| `%{time_starttransfer}` | Time until first response byte    |
| `%{size_download}`      | Downloaded body size              |
| `%{content_type}`       | Response content type             |
| `%{remote_ip}`          | Remote IP address                 |
| `%{remote_port}`        | Remote port                       |

### Suppress progress and error messages

```bash
curl -s http://example.com
```

`-s` means silent mode.

To retain errors while hiding progress:

```bash
curl -sS http://example.com
```

### Show only errors

```bash
curl -sS -o /dev/null http://example.com
```

---

## 13. File Transfers

cURL can download and upload files.

### Download a file

```bash
curl -O http://example.com/file.zip
```

### Download with a custom filename

```bash
curl -o downloaded.zip http://example.com/file.zip
```

### Resume a download

```bash
curl -C - -O http://example.com/large-file.zip
```

### Follow redirects while downloading

```bash
curl -L -O http://example.com/file.zip
```

### Upload a file using multipart form data

```bash
curl -F "file=@document.txt" \
  http://example.com/upload
```

This sends a multipart form request.

### Upload multiple fields

```bash
curl -F "username=admin" \
  -F "file=@document.txt" \
  http://example.com/upload
```

### Upload a file as raw request data

```bash
curl -X PUT \
  --data-binary @file.txt \
  http://example.com/files/file.txt
```

This is different from multipart form upload. The server must support the corresponding request format and method.

### Verify downloaded file integrity

```bash
sha256sum downloaded.zip
```

Compare the hash against a trusted reference when one is available.

---

## 14. HTTPS and TLS

HTTPS encrypts HTTP communication using TLS.

cURL validates the server certificate by default when connecting over HTTPS.

### Basic HTTPS request

```bash
curl https://example.com
```

### Display TLS connection information

```bash
curl -v https://example.com
```

### Skip certificate verification

```bash
curl -k https://10.10.10.10
```

`-k` or `--insecure` disables certificate verification.

This can be useful in authorized labs with self-signed certificates, but should not be used as a normal security practice.

### Specify a CA certificate

```bash
curl --cacert ca.crt https://example.com
```

### Specify a client certificate

```bash
curl --cert client.crt --key client.key \
  https://example.com
```

This is useful when the server requires mutual TLS authentication.

### Specify a TLS version

```bash
curl --tlsv1.2 https://example.com
```

The precise supported TLS versions depend on the cURL build and TLS backend.

---

## 15. Proxies

cURL can route requests through an HTTP or SOCKS proxy.

This is particularly useful when inspecting web traffic through tools such as Burp Suite.

### HTTP proxy

```bash
curl -x http://127.0.0.1:8080 \
  http://example.com
```

### HTTPS target through an HTTP proxy

```bash
curl -x http://127.0.0.1:8080 \
  https://example.com
```

For HTTPS destinations, cURL normally establishes a CONNECT tunnel through the proxy.

### SOCKS5 proxy

```bash
curl --socks5 127.0.0.1:9050 \
  http://example.com
```

### SOCKS5 with remote DNS resolution

```bash
curl --socks5-hostname 127.0.0.1:9050 \
  http://example.com
```

The difference is where the hostname is resolved:

- `--socks5`: hostname resolution is performed locally.
- `--socks5-hostname`: hostname resolution is performed through the proxy.

### Burp Suite example

With Burp Suite listening on `127.0.0.1:8080`:

```bash
curl -x http://127.0.0.1:8080 \
  http://10.10.10.10
```

For HTTPS testing through Burp, configure trust for Burp's CA certificate or use `-k` only in an appropriate lab environment.

---

## 16. Timing and Troubleshooting

### Set a maximum execution time

```bash
curl --max-time 10 http://example.com
```

The request will time out if the operation takes longer than the configured limit.

### Set connection timeout

```bash
curl --connect-timeout 5 http://example.com
```

This limits the time allowed to establish a connection.

### Limit download speed

```bash
curl --limit-rate 100K -O http://example.com/file.zip
```

### Force IPv4

```bash
curl -4 http://example.com
```

### Force IPv6

```bash
curl -6 http://example.com
```

### Resolve a hostname to a specific IP

```bash
curl --resolve example.com:80:10.10.10.10 \
  http://example.com
```

This is especially useful when testing virtual hosts without changing `/etc/hosts`.

For HTTPS:

```bash
curl --resolve example.com:443:10.10.10.10 \
  https://example.com
```

This keeps the hostname in the URL while connecting to the specified IP, allowing the hostname to be used for HTTP Host and TLS SNI.

### Connect to an IP while preserving the hostname

```bash
curl --connect-to example.com:80:10.10.10.10:80 \
  http://example.com
```

`--resolve` and `--connect-to` are useful for controlled testing of virtual-host and name-resolution behavior.

---

## 17. Useful Options

| Option              | Description                                   |
| ------------------- | --------------------------------------------- |
| `-X`                | Specify HTTP method                           |
| `-H`                | Add request header                            |
| `-A`                | Set User-Agent                                |
| `-e`                | Set Referer                                   |
| `-b`                | Send cookies                                  |
| `-c`                | Save cookies                                  |
| `-u`                | HTTP authentication                           |
| `-d`                | Send request data                             |
| `-F`                | Send multipart form data                      |
| `-G`                | Put supplied data in the URL query string     |
| `-I`                | Fetch headers only using HEAD                 |
| `-i`                | Include response headers in output            |
| `-L`                | Follow redirects                              |
| `-k`                | Skip TLS certificate verification             |
| `-o`                | Save response to a named file                 |
| `-O`                | Save using the remote filename                |
| `-s`                | Silent mode                                   |
| `-S`                | Show errors when used with silent mode        |
| `-v`                | Verbose output                                |
| `-w`                | Custom output formatting                      |
| `-x`                | Specify proxy                                 |
| `-4`                | Force IPv4                                    |
| `-6`                | Force IPv6                                    |
| `-C`                | Resume a transfer                             |
| `-m`                | Set maximum transfer time                     |
| `--connect-timeout` | Set connection timeout                        |
| `--resolve`         | Provide a custom hostname-to-IP mapping       |
| `--cacert`          | Specify CA certificate                        |
| `--data-binary`     | Send data without normal form-data processing |
| `--data-urlencode`  | URL-encode supplied data                      |
| `--json`            | Send JSON data with JSON headers              |
| `--max-redirs`      | Limit redirect count                          |

For the full list:

```bash
curl --help all
```

---

## 18. Practical Penetration Testing Workflows

These examples are intended for authorized labs and controlled environments.

### Workflow 1: Inspect a web server

Start with a basic request:

```bash
curl -i http://10.10.10.10
```

Inspect:

- HTTP status code.
- Server header.
- Content type.
- Redirect location.
- Cookies.
- Response body.

Then inspect the connection:

```bash
curl -v http://10.10.10.10
```

### Workflow 2: Identify a web server response

```bash
curl -sI http://10.10.10.10
```

You may discover information such as:

```text
HTTP/1.1 200 OK
Server: Apache
Content-Type: text/html
```

Use this as an initial clue, not definitive identification.

### Workflow 3: Investigate a virtual host

Suppose Nmap identifies a web server at `10.10.10.10`, and you suspect it hosts `dev.example.com`.

```bash
curl -i http://10.10.10.10 \
  -H "Host: dev.example.com"
```

For HTTPS, preserve the hostname and connect to the IP:

```bash
curl -i \
  --resolve dev.example.com:443:10.10.10.10 \
  https://dev.example.com/
```

### Workflow 4: Test an API endpoint

```bash
curl -i http://10.10.10.10/api/users
```

Send JSON:

```bash
curl -i http://10.10.10.10/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"test"}'
```

Inspect the response code and body to understand how the endpoint behaves.

### Workflow 5: Test authentication behavior

```bash
curl -i http://10.10.10.10/admin
```

If the server returns `401 Unauthorized`, inspect its authentication challenge:

```bash
curl -sI http://10.10.10.10/admin
```

Look for:

```text
WWW-Authenticate: Basic realm="Restricted Area"
```

This can indicate HTTP Basic Authentication.

### Workflow 6: Inspect cookies

```bash
curl -i http://10.10.10.10/login
```

Look for `Set-Cookie` headers.

Save cookies:

```bash
curl -c cookies.txt http://10.10.10.10/login
```

Reuse them:

```bash
curl -b cookies.txt http://10.10.10.10/dashboard
```

### Workflow 7: Send a request through Burp Suite

```bash
curl -x http://127.0.0.1:8080 \
  -i http://10.10.10.10
```

This allows you to inspect and modify the request using Burp's HTTP proxy.

---

## 19. Common Errors

### Connection refused

```text
curl: (7) Failed to connect
```

Possible causes:

- The service is not listening.
- The destination port is closed.
- The IP address or port is incorrect.
- A firewall is rejecting the connection.

Check the service with Nmap:

```bash
nmap -sV -p 80,443 10.10.10.10
```

### Connection timed out

```text
curl: (28) Operation timed out
```

Possible causes:

- The destination is unreachable.
- A firewall is dropping packets.
- The service is slow.
- The network connection is unstable.

### Could not resolve host

```text
curl: (6) Could not resolve host
```

Possible causes:

- DNS resolution failed.
- The hostname is incorrect.
- The hostname is not configured in `/etc/hosts`.
- The DNS server is unavailable.

Test resolution:

```bash
getent hosts example.com
```

### SSL certificate problem

```text
curl: (60) SSL certificate problem
```

Possible causes:

- The certificate is self-signed.
- The certificate is expired.
- The hostname does not match the certificate.
- The certificate authority is not trusted.

For an authorized lab only:

```bash
curl -k https://10.10.10.10
```

### HTTP 403 Forbidden

The server understood the request but refuses to authorize it.

Possible causes:

- Authentication is required.
- The account lacks permission.
- Access restrictions are configured.
- The application intentionally blocks the requested resource.

### HTTP 404 Not Found

The server could not find the requested resource.

Check the URL, path, and hostname.

### HTTP 405 Method Not Allowed

The endpoint does not support the HTTP method used.

Inspect the `Allow` response header if provided.

---

## 20. Quick Reference

| Task                    | Command                                                        |
| ----------------------- | -------------------------------------------------------------- |
| Basic GET               | `curl http://TARGET`                                           |
| GET with headers        | `curl -i http://TARGET`                                        |
| HEAD request            | `curl -I http://TARGET`                                        |
| Verbose request         | `curl -v http://TARGET`                                        |
| POST request            | `curl -X POST http://TARGET`                                   |
| POST form data          | `curl -d "user=admin" http://TARGET`                           |
| JSON request            | `curl --json '{"name":"test"}' http://TARGET`                  |
| Custom header           | `curl -H "Header: Value" http://TARGET`                        |
| Custom User-Agent       | `curl -A "Mozilla/5.0" http://TARGET`                          |
| Send cookie             | `curl -b "session=abc" http://TARGET`                          |
| Save cookies            | `curl -c cookies.txt http://TARGET`                            |
| Basic authentication    | `curl -u user:pass http://TARGET`                              |
| Follow redirects        | `curl -L http://TARGET`                                        |
| Download file           | `curl -O http://TARGET/file.zip`                               |
| Save as filename        | `curl -o file.zip http://TARGET/file.zip`                      |
| Upload form file        | `curl -F "file=@file.txt" http://TARGET/upload`                |
| Skip TLS verification   | `curl -k https://TARGET`                                       |
| Use proxy               | `curl -x http://127.0.0.1:8080 http://TARGET`                  |
| Force IPv4              | `curl -4 http://TARGET`                                        |
| Force IPv6              | `curl -6 http://TARGET`                                        |
| Set timeout             | `curl --max-time 10 http://TARGET`                             |
| Show HTTP status        | `curl -s -o /dev/null -w "%{http_code}\n" http://TARGET`       |
| Custom hostname mapping | `curl --resolve example.com:80:10.10.10.10 http://example.com` |

---

## 21. References

- [Official cURL Website](https://curl.se/)
- [cURL Documentation](https://curl.se/docs/)
- [cURL Man Page](https://curl.se/docs/manpage.html)
- [cURL Command Line Options](https://curl.se/docs/optionsall.html)
- [HTTP Semantics — RFC 9110](https://www.rfc-editor.org/rfc/rfc9110)
- [HTTP Status Codes — MDN](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status)
- [JSON — MDN](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/JSON)

---

**Remember:** cURL is more than a file downloader. It lets you interact directly with the HTTP protocol. When you understand the request method, headers, cookies, body, status code, and response headers, you can investigate how a web application behaves without needing a browser.
