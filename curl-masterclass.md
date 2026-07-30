# 🌐 The curl Masterclass — From Zero to Production Engineer

### The Complete, Beginner-to-Advanced, Interview-Ready Guide to `curl` for Linux Administrators, DevOps, SRE, and Cloud Engineers

![curl](https://img.shields.io/badge/tool-curl-073551?style=for-the-badge&logo=curl&logoColor=white)
![Level](https://img.shields.io/badge/level-beginner%20to%20advanced-success?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-blue?style=for-the-badge)
![DevOps](https://img.shields.io/badge/focus-DevOps%20%7C%20SRE%20%7C%20Cloud-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/status-production--ready-brightgreen?style=for-the-badge)
![Repo](https://img.shields.io/badge/repo-linux--for--devops-blueviolet?style=for-the-badge&logo=github)

---

## 📖 About This Handbook

`curl` is the single most-used command-line tool for talking to the internet. Every DevOps engineer, SRE, Linux admin, and API developer uses it dozens of times a day — to test an API, debug a broken TLS certificate, check if a Kubernetes pod is healthy, download a release artifact, or verify that a load balancer is routing traffic correctly.

Yet most engineers only know 5–6 curl flags. This handbook takes you from **"what is a URL?"** all the way to **debugging a production mTLS failure between two microservices at 2 AM**.

This is not a man-page rewrite. Every concept is taught the way a senior engineer would explain it to a junior teammate on their first day: **why it exists, what problem it solves, how it works, when to use it, and what mistakes to avoid.**

> 💡 **Who wrote this?** This handbook is written from the perspective of a working systems/DevOps engineer, structured the way real production incidents are actually debugged — starting from first principles and ending at real command lines you can paste into a terminal today.

---

## 🎯 Learning Objectives

By the end of this handbook, you will be able to:

- [ ] Explain what happens, byte-by-byte, when you run `curl https://example.com`
- [ ] Confidently use every major curl flag used in real production systems
- [ ] Debug HTTP, DNS, TCP, and TLS problems using only curl
- [ ] Authenticate against APIs using Basic Auth, Bearer tokens, API keys, JWT, OAuth2, and mutual TLS
- [ ] Use curl to operate and troubleshoot Kubernetes, Docker, GitHub, Jenkins, Prometheus, Grafana, NGINX, AWS, Terraform, Vault, ArgoCD, SonarQube, and Nexus
- [ ] Write production-grade automation and monitoring scripts around curl
- [ ] Diagnose and resolve every major HTTP error code in a live incident
- [ ] Walk into a DevOps/SRE interview and answer any curl-related question with confidence

---

## 🗺️ How to Use This Guide

| If you are... | Start at... |
|---|---|
| A complete beginner to networking/APIs | [Part 1](#part-1-foundations) |
| Comfortable with Linux but new to HTTP/APIs | [Part 2](#part-2-web-fundamentals) |
| Already using curl daily, want to go deeper | [Part 5](#part-5-curl-options-masterclass) |
| Preparing for a DevOps/SRE interview | [Part 13](#part-13-interview-preparation) |
| Looking for hands-on labs | [Part 9](#part-9-devops-production-labs) |
| Debugging a live production issue right now | [Part 10](#part-10-production-troubleshooting-playbook) |
| Just want the cheat sheet | [Part 11](#part-11-cheat-sheets) |

Throughout this guide you'll see these callouts:

> 💡 **TIP** — A shortcut or trick that saves time.

> 📝 **NOTE** — Extra context worth remembering.

> ⚠️ **WARNING** — A production risk or common source of outages.

> 🎯 **BEST PRACTICE** — What senior engineers actually do.

> ❌ **COMMON MISTAKE** — What juniors (and sometimes seniors) get wrong.

> 🧠 **INTERVIEW ANGLE** — How this topic gets asked in interviews.

---

## 📚 Table of Contents

1. [Part 1: Foundations](#part-1-foundations)
2. [Part 2: Web Fundamentals](#part-2-web-fundamentals)
3. [Part 3: HTTP Methods Deep Dive](#part-3-http-methods-deep-dive)
4. [Part 4: Status Codes, Redirects, Compression, Proxies, Timeouts, Retries](#part-4-status-codes-redirects-compression-proxies-timeouts-retries)
5. [Part 5: curl Options Masterclass](#part-5-curl-options-masterclass)
6. [Part 6: Authentication Deep Dive](#part-6-authentication-deep-dive)
7. [Part 7: Security](#part-7-security)
8. [Part 8: Downloads, Uploads, Forms, Performance, Debugging](#part-8-downloads-uploads-forms-performance-debugging)
9. [Part 9: DevOps Production Labs (30 Labs)](#part-9-devops-production-labs)
10. [Part 10: Production Troubleshooting Playbook](#part-10-production-troubleshooting-playbook)
11. [Part 11: Cheat Sheets](#part-11-cheat-sheets)
12. [Part 12: Mini Projects (10 Projects)](#part-12-mini-projects)
13. [Part 13: Interview Preparation](#part-13-interview-preparation)
14. [Part 14: Quick Revision Notes](#part-14-quick-revision-notes)
15. [Part 15: References & Further Reading](#part-15-references--further-reading)

---

# Part 1: Foundations

## 1.1 What Is curl? (Explain Like I'm New)

**WHY does curl exist?**

Imagine you want to order food. You have two options:
1. Open a restaurant's app, tap buttons, wait for a nice visual menu (this is like using a **web browser**).
2. Call the restaurant directly and say exactly what you want in plain words (this is like using **curl**).

Computers "order" data from other computers over the internet all day long — a weather app asking a weather server for today's forecast, a mobile app asking a server for your bank balance, a Kubernetes node asking another node "are you alive?". All of this happens using a common language: **HTTP** (HyperText Transfer Protocol).

A web browser is a *client* that speaks HTTP, but it hides all the details behind buttons and pages. **curl is also a client that speaks HTTP (and many other protocols)** — except it shows you everything, gives you full control, and can be automated, scripted, and scheduled. That's why every server, container, and CI/CD pipeline on Earth has curl installed.

**WHAT is curl, technically?**

> **curl** = "**C**lient for **URL**s" (originally "**c**opy **URL**", later backronymed). It is a command-line tool and library for transferring data using URLs, supporting dozens of protocols (HTTP, HTTPS, FTP, SFTP, SCP, LDAP, SMTP, IMAP, and more).

**HOW do engineers use it?**

- Checking if a website or API is alive
- Testing REST APIs before writing application code
- Downloading files, container images, Kubernetes manifests, Terraform providers
- Automating health checks in monitoring scripts
- Debugging broken TLS certificates and DNS resolution
- Uploading files/artifacts to registries and repositories

**WHEN do you reach for curl instead of a browser or Postman?**

| Situation | Best Tool |
|---|---|
| Quick manual exploration of an API with a nice GUI | Postman/Insomnia |
| Scripting a check into a cron job, CI/CD pipeline, or shell script | **curl** |
| Debugging inside a minimal Docker container (no GUI) | **curl** |
| Need to see exact bytes sent/received for troubleshooting | **curl** |
| Automating anything | **curl** |

**WHERE is curl actually used in the industry?**

- Docker's `HEALTHCHECK` instructions
- Kubernetes liveness/readiness probes
- CI/CD pipelines (Jenkins, GitLab CI, GitHub Actions) to hit APIs, trigger builds, download artifacts
- Cloud-init / user-data scripts on EC2 instances to fetch bootstrap configs
- Nearly every Linux distro, container base image, and even routers/IoT devices

> 💡 **TIP** — If you can SSH into a Linux box, curl is almost certainly already there. It is one of the most universally installed binaries in existence — smaller and more portable than a browser, with zero GUI dependencies.

---

## 1.2 A Short History of curl

curl was created by **Daniel Stenberg** in **1998**, originally to fetch currency exchange rates for an IRC bot. It grew out of an earlier tool called `httpget`. Over 25+ years it has grown into a project with **thousands of contributors**, supporting over **25 protocols**, and shipping on **billions of devices** — from Windows 10/11 (built-in since 2018) to macOS, Linux, routers, game consoles, and cars.

Daniel Stenberg still leads the project today and has become one of the most well-known maintainers in the security research community, largely due to his transparent handling of curl's CVEs.

> 📝 **NOTE** — curl is dual-licensed (an MIT/X derivative license) and completely free and open source. It is *the* definition of "boring, reliable, foundational infrastructure" — the kind of project that quietly runs the internet without anyone noticing.

---

## 1.3 curl vs wget — Choosing the Right Tool

Both are command-line tools for transferring data over HTTP/FTP, and both come pre-installed on most Linux systems. Beginners often confuse them, so let's settle this clearly.

| Feature | curl | wget |
|---|---|---|
| Primary purpose | General-purpose data transfer client (library-based) | Primarily a **file/website downloader** |
| Protocols supported | HTTP, HTTPS, FTP, SFTP, SCP, LDAP, SMTP, IMAP, TELNET, TFTP, and more (25+) | Mainly HTTP, HTTPS, FTP |
| Can send data (POST/PUT) easily? | ✅ Yes — first-class citizen | ⚠️ Limited, awkward |
| Recursive website download (mirroring a whole site) | ❌ Not built-in | ✅ Excellent (`wget -r`) |
| Resume interrupted downloads | ✅ `-C -` | ✅ `-c` |
| Has a programming library (bindings for other languages)? | ✅ **libcurl** — used by PHP, Python, Node, etc. | ❌ No |
| Scriptability for APIs | ✅ Excellent — designed for it | ⚠️ Weak |
| Default output | Prints to **stdout** | Saves to a **file** |
| Best for | APIs, scripting, automation, DevOps, debugging | Downloading/mirroring whole websites |

**Simple rule of thumb:**

> 🎯 **BEST PRACTICE** — If you're talking to an **API**, testing **REST endpoints**, sending **JSON**, or need fine control over headers/auth → use **curl**. If you're **downloading/mirroring a website or a big file recursively** → use **wget**.

```bash
# curl: talks to an API, shows response on screen
curl https://api.github.com/users/octocat

# wget: downloads a file, saves it to disk by default
wget https://example.com/linux-distro.iso
```

---

## 1.4 Architecture: How curl Actually Works

Think of curl as having two parts:

1. **libcurl** — the underlying engine/library that does all the real networking work (DNS lookups, opening TCP sockets, doing the TLS handshake, formatting HTTP requests, parsing responses).
2. **curl (the CLI tool)** — a thin command-line wrapper around libcurl that takes your flags (`-X`, `-H`, `-d`, etc.) and translates them into libcurl function calls.

This is why **any programming language can "do what curl does"** — Python's `requests`, PHP's `curl_exec()`, Node's `axios` (indirectly), and countless other libraries either use libcurl directly or reimplement the same ideas.

### ASCII Architecture Diagram

```
 ┌──────────────────────────────────────────────────────────────┐
 │                        YOUR TERMINAL                          │
 │   $ curl -X POST -H "Content-Type: application/json" \        │
 │          -d '{"user":"ashu"}' https://api.example.com/login   │
 └───────────────────────────┬────────────────────────────────────┘
                              │  (parses flags)
                              ▼
                    ┌───────────────────┐
                    │   curl (CLI)      │   <- thin wrapper
                    └─────────┬─────────┘
                              │  (calls into)
                              ▼
                    ┌───────────────────┐
                    │     libcurl       │   <- the real engine
                    │  (C library)      │
                    └─────────┬─────────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        ▼                     ▼                     ▼
   DNS Resolver          TCP Socket             TLS/SSL Engine
   (resolve host)        (connect)              (OpenSSL/LibreSSL/
                                                  BoringSSL/GnuTLS)
        │                     │                     │
        └─────────────────────┼─────────────────────┘
                              ▼
                    ┌───────────────────┐
                    │  Remote Server     │
                    └───────────────────┘
```

### Mermaid Sequence Diagram — Request Lifecycle

```mermaid
sequenceDiagram
    participant U as You (Terminal)
    participant C as curl CLI
    participant L as libcurl
    participant D as DNS Server
    participant S as Remote Server

    U->>C: curl https://api.example.com/data
    C->>L: Parse flags, build request
    L->>D: Resolve api.example.com -> IP
    D-->>L: Return IP address
    L->>S: TCP handshake (SYN/SYN-ACK/ACK)
    L->>S: TLS handshake (if HTTPS)
    L->>S: Send HTTP Request (headers + body)
    S-->>L: Send HTTP Response (status + headers + body)
    L-->>C: Parsed response data
    C-->>U: Print response to terminal
```

> 🧠 **INTERVIEW ANGLE** — "What is the relationship between curl and libcurl?" is a very common question. Correct answer: curl (CLI) is a consumer of libcurl (the library). libcurl does the actual protocol work; curl just exposes it via command-line flags. Many other tools/languages embed libcurl directly.

---

## 1.5 libcurl — The Engine Under the Hood

**WHY does libcurl matter to you, even if you never write C code?**

Because when your Python `requests.get()` call, your PHP `curl_exec()`, or your Ruby HTTP client behaves in a certain way, it's very often libcurl underneath doing the actual TLS/DNS/TCP work. Understanding libcurl's behavior helps you understand *why* things behave the way they do across many tools, not just the CLI.

- libcurl is written in **portable C**, which is why it runs on almost every OS and CPU architecture in existence.
- It exposes an API that other languages "bind" to (`pycurl` for Python, `PHP's ext/curl`, etc.).
- It supports both a simple "easy" interface (one request at a time, blocking) and a "multi" interface (many concurrent transfers, non-blocking — used for high-performance tools).

> 📝 **NOTE** — When you see a really obscure curl error like `SSL: CA certificate set, but certificate verification is disabled`, that message often comes straight out of the underlying TLS library that libcurl is linked against (OpenSSL, in most Linux distros).

---

## 1.6 Protocol Support

curl is often mistaken for "just an HTTP tool" — it actually supports far more:

| Protocol | Purpose | Common Use Case |
|---|---|---|
| HTTP / HTTPS | Web/API traffic | REST APIs, web pages, webhooks |
| FTP / FTPS | File transfer | Legacy file servers |
| SFTP / SCP | Secure file transfer over SSH | Secure file copy |
| LDAP / LDAPS | Directory services | Corporate identity/auth lookups |
| SMTP / SMTPS | Sending email | Automated email alerts |
| IMAP / IMAPS | Reading email | Mailbox automation |
| POP3 / POP3S | Reading email (older) | Legacy mail retrieval |
| TFTP | Trivial file transfer | Network booting, routers |
| TELNET | Remote terminal (insecure) | Legacy device access |
| DICT | Dictionary protocol | Rare, niche |
| GOPHER | Pre-web protocol | Historical curiosity |
| MQTT | IoT messaging | IoT device communication |

> 💡 **TIP** — In modern DevOps work, you'll use HTTP/HTTPS **95% of the time**. But knowing curl can also do SFTP or SMTP means you rarely need a second tool for quick scripting tasks.


---

# Part 2: Web Fundamentals

Before touching another curl flag, you must deeply understand what actually happens when data moves across a network. Skipping this is why most engineers can *use* curl but can't *debug* it.

## 2.1 URL, URI, Endpoint, Resource — Stop Confusing These

**Analogy:** Think of the internet like a giant city of buildings (servers). Every building has an address. Inside each building are many rooms (resources) you can visit.

| Term | Meaning | Example |
|---|---|---|
| **URI** (Uniform Resource **Identifier**) | The umbrella term — *any* string that identifies a resource | `/users/42` |
| **URL** (Uniform Resource **Locator**) | A URI that also tells you *where* and *how* to fetch it (protocol + host) | `https://api.example.com/users/42` |
| **Endpoint** | A specific URL exposed by an API that performs one function | `https://api.example.com/v1/login` |
| **Resource** | The actual "thing" being represented (a user, an order, a file) | The user object with id 42 |

> 📝 **NOTE** — In casual DevOps conversation, "URL" and "URI" are used interchangeably, and nobody will correct you. But in an interview, know the technical distinction: **every URL is a URI, but not every URI is a URL** (a URI could just be a name/ID without location info).

### Anatomy of a URL

```
   https://   user:pass@   api.example.com : 8443   /v1/users/42   ?active=true&sort=name   #section2
   ────┬────  ─────┬─────  ───────┬───────   ──┬──   ──────┬──────  ──────────┬───────────   ────┬────
   scheme      userinfo        host        port      path              query                 fragment
```

| Part | Meaning |
|---|---|
| `scheme` | Protocol to use (`http`, `https`, `ftp`, `sftp`...) |
| `userinfo` | Optional embedded credentials (avoid in production — visible in logs/history) |
| `host` | Domain name or IP address of the server |
| `port` | TCP port (defaults: 80 for HTTP, 443 for HTTPS) |
| `path` | Which resource on the server |
| `query` | Extra parameters, key=value pairs after `?` |
| `fragment` | Client-side only reference (browsers use it; servers never see it) |

> ⚠️ **WARNING** — The `#fragment` is **never sent to the server**. If you're debugging "why doesn't my server see this parameter," check if it's after a `#` by mistake.

---

## 2.2 Client and Server — The Basic Relationship

- **Client**: The one who *asks* for something (your laptop, curl, a mobile app, a browser).
- **Server**: The one who *responds* (a web server, an API backend, a Kubernetes service).

This is called the **client-server model**. curl always plays the role of the **client**.

```mermaid
graph LR
    A[Client: curl] -- "1. Request" --> B[Server: api.example.com]
    B -- "2. Response" --> A
```

---

## 2.3 DNS — How Names Become Addresses

**WHY does DNS exist?** Computers route traffic using numeric IP addresses (like `142.250.190.14`), but humans remember names (`google.com`). DNS (**Domain Name System**) is the internet's phonebook, translating names to IPs.

**HOW it works (simplified):**

```mermaid
sequenceDiagram
    participant You
    participant Resolver as DNS Resolver (e.g. 8.8.8.8)
    participant Root as Root DNS Server
    participant TLD as .com TLD Server
    participant Auth as Authoritative Server (example.com)

    You->>Resolver: Where is api.example.com?
    Resolver->>Root: Who handles .com?
    Root-->>Resolver: Ask TLD server X
    Resolver->>TLD: Who handles example.com?
    TLD-->>Resolver: Ask Auth server Y
    Resolver->>Auth: What is the IP for api.example.com?
    Auth-->>Resolver: 93.184.216.34
    Resolver-->>You: 93.184.216.34
```

**How curl uses DNS:**

```bash
# See the DNS resolution step explicitly with verbose mode
curl -v https://example.com 2>&1 | grep -i "trying\|connected"
```

> 💡 **TIP** — Use `--resolve` to bypass DNS entirely and force curl to use a specific IP for a hostname. This is a lifesaver for testing a new server before its DNS record is live (very common before a production cutover).

```bash
curl --resolve api.example.com:443:10.0.0.55 https://api.example.com/health
```

> 🧠 **INTERVIEW ANGLE** — "How would you test a website is working on a new server *before* changing DNS?" → Answer: `curl --resolve`.

---

## 2.4 TCP — The Reliable Delivery Layer

**WHY does TCP exist?** Networks are unreliable — packets get lost, arrive out of order, or get corrupted. **TCP (Transmission Control Protocol)** guarantees ordered, reliable, error-checked delivery of data between two machines. HTTP rides on top of TCP (or, in HTTP/3's case, on top of QUIC/UDP).

**The Three-Way Handshake** (how every TCP connection begins):

```
Client                          Server
  │                                │
  │──────────── SYN ─────────────▶│   "I want to talk"
  │                                │
  │◀────────── SYN-ACK ───────────│   "OK, I'm listening"
  │                                │
  │──────────── ACK ─────────────▶│   "Great, let's go"
  │                                │
  │◀════ Connection Established ══▶│
```

You can see this happening in curl's verbose output:

```bash
curl -v https://example.com
# Look for:
# *   Trying 93.184.216.34:443...
# * Connected to example.com (93.184.216.34) port 443
```

> ⚠️ **WARNING** — If curl hangs at `* Trying <IP>...` forever, it means the TCP handshake never completed — usually a firewall silently dropping packets, a security group blocking the port, or the server being down. This is different from "connection refused," which comes back immediately.

---

## 2.5 TLS/SSL and Certificates

**WHY do TLS/SSL exist?** Plain HTTP sends data in **cleartext** — anyone on the network path (a coffee shop Wi-Fi, an ISP, a malicious router) can read or modify it. **TLS (Transport Layer Security)**, the modern successor to **SSL (Secure Sockets Layer)**, encrypts the connection so only the client and server can read the data, and verifies the server is really who it claims to be.

> 📝 **NOTE** — "SSL" is the term everyone still uses colloquially, but modern software actually uses **TLS 1.2 or TLS 1.3**. SSL 2.0/3.0 are considered broken and disabled everywhere.

### The TLS Handshake (Simplified, TLS 1.2 style)

```mermaid
sequenceDiagram
    participant C as Client (curl)
    participant S as Server

    C->>S: ClientHello (supported TLS versions, cipher suites)
    S-->>C: ServerHello (chosen cipher, TLS version)
    S-->>C: Server's Certificate (public key + identity)
    C->>C: Verify certificate against trusted CA list
    C->>S: Key exchange material (encrypted with server's public key)
    Note over C,S: Both sides derive a shared symmetric session key
    C->>S: [Encrypted] HTTP Request
    S-->>C: [Encrypted] HTTP Response
```

### Certificates Explained Simply

A **certificate** is like a passport for a server. It says: "I am `api.example.com`, and this claim is vouched for by a trusted authority (a Certificate Authority / CA), and here's my public key to prove it."

| Term | Meaning |
|---|---|
| **CA (Certificate Authority)** | A trusted organization (e.g., Let's Encrypt, DigiCert) that signs certificates, vouching for their authenticity |
| **Self-signed certificate** | A certificate the server signed for itself — nobody vouches for it, so clients don't trust it by default |
| **Certificate chain** | Server cert → Intermediate CA cert → Root CA cert (a chain of trust) |
| **Expired certificate** | A certificate past its validity date — clients will reject it |
| **CN / SAN** | Common Name / Subject Alternative Name — the hostname(s) the cert is valid for |

```bash
# View a server's certificate details
curl -v https://example.com 2>&1 | grep -A5 "Server certificate"

# Test with a self-signed cert (dev/test only!)
curl -k https://self-signed.example.com

# Verify against a custom CA bundle (common in enterprises with internal CAs)
curl --cacert /path/to/internal-ca.pem https://internal.example.com
```

> ⚠️ **WARNING** — `-k` / `--insecure` disables certificate verification entirely, meaning curl will happily talk to an attacker impersonating your server (a Man-in-the-Middle attack). **Never use `-k` in production automation.** It's fine for local dev/test against known self-signed certs.

> 🎯 **BEST PRACTICE** — In production and CI/CD, always fix the actual certificate/CA trust problem instead of reaching for `-k`. If you must, use `--cacert` with the correct internal CA bundle.

---

## 2.6 Request and Response Anatomy

Every HTTP interaction is one **request** followed by one **response**.

### Anatomy of an HTTP Request

```
POST /v1/login HTTP/1.1                  <- Request line: METHOD /path HTTP-version
Host: api.example.com                     <- Headers...
Content-Type: application/json
Authorization: Bearer eyJhbGciOi...
Content-Length: 41

{"username":"ashu","password":"secret"}   <- Body (optional)
```

### Anatomy of an HTTP Response

```
HTTP/1.1 200 OK                           <- Status line: HTTP-version STATUS-CODE reason
Content-Type: application/json            <- Headers...
Content-Length: 58
Set-Cookie: session=abc123; HttpOnly

{"token":"eyJhbGciOi...", "expires":3600} <- Body
```

**See the full request AND response in curl:**

```bash
# -v shows request headers (>), response headers (<), and connection info (*)
curl -v https://api.example.com/v1/login
```

---

## 2.7 Headers — The Metadata of HTTP

Headers are **key-value pairs of metadata** sent alongside a request or response. Think of them as the "envelope information" on a letter — they don't contain the actual message, but tell the recipient how to handle it.

| Header | Direction | Meaning |
|---|---|---|
| `Content-Type` | Both | Format of the body (`application/json`, `text/html`, `multipart/form-data`) |
| `Content-Length` | Both | Size of the body in bytes |
| `Authorization` | Request | Credentials (Bearer token, Basic auth, etc.) |
| `User-Agent` | Request | Identifies the client software making the request |
| `Accept` | Request | What response formats the client can handle |
| `Host` | Request | Which hostname/virtual host to route to (critical for shared hosting) |
| `Set-Cookie` | Response | Server telling client to store a cookie |
| `Cache-Control` | Both | Caching rules |
| `Location` | Response | Where to redirect to (used with 3xx codes) |
| `ETag` | Response | A version fingerprint of the resource for caching/concurrency |
| `X-Request-Id` | Both | Correlation ID for tracing a request across microservices |

```bash
# Add a custom header
curl -H "Authorization: Bearer mytoken123" https://api.example.com/data

# Add multiple headers
curl -H "Content-Type: application/json" -H "X-Request-Id: abc-123" https://api.example.com/data

# See only response headers
curl -I https://api.example.com/data
```

> 🧠 **INTERVIEW ANGLE** — "How does a single web server serving multiple websites know which site you want?" → Answer: **the `Host` header**. This is called **virtual hosting**, and it's also why `curl --resolve` and `curl --connect-to` still let you set the correct `Host` header even while connecting to a different IP.

---

## 2.8 Cookies and Sessions

**WHY do cookies exist?** HTTP is **stateless** — by default, the server doesn't remember you between requests. Cookies exist to give HTTP "memory."

**HOW it works:**

1. You log in. Server responds with `Set-Cookie: session=abc123`.
2. Your browser (or curl, if told to) stores this cookie.
3. On every subsequent request, the client sends `Cookie: session=abc123` back.
4. The server looks up `abc123` in its session store and knows who you are.

```bash
# Save cookies received from the server to a file
curl -c cookies.txt https://example.com/login -d "user=ashu&pass=secret"

# Send cookies from a file on subsequent requests
curl -b cookies.txt https://example.com/dashboard

# Combine: read AND write cookies in the same session (great for multi-step login flows)
curl -b cookies.txt -c cookies.txt https://example.com/next-step
```

> 📝 **NOTE** — A **session** is server-side state (often in Redis, a DB, or in-memory) identified by a **session ID**, which is usually delivered to the client via a cookie. The cookie itself is just a labeled storage box on the client; the session is the actual data on the server.

> 🎯 **BEST PRACTICE** — Session cookies should be marked `HttpOnly` (JavaScript can't read them, preventing XSS token theft), `Secure` (only sent over HTTPS), and `SameSite` (limits cross-site sending, preventing CSRF).


---

# Part 3: HTTP Methods Deep Dive

**WHY do HTTP methods exist?** A URL tells you *what resource*, but not *what action* to take on it. The **HTTP method** (also called a "verb") tells the server your intent — read it, create it, replace it, partially update it, or delete it. This mirrors basic database operations (**CRUD** — Create, Read, Update, Delete) and is the backbone of REST API design.

## 3.1 Overview Table

| Method | Purpose | Idempotent? | Safe? | Has Body? |
|---|---|---|---|---|
| `GET` | Retrieve a resource | ✅ Yes | ✅ Yes | Normally no |
| `POST` | Create a new resource / trigger an action | ❌ No | ❌ No | ✅ Yes |
| `PUT` | Replace a resource entirely | ✅ Yes | ❌ No | ✅ Yes |
| `PATCH` | Partially update a resource | ❌ No (usually) | ❌ No | ✅ Yes |
| `DELETE` | Remove a resource | ✅ Yes | ❌ No | Usually no |
| `HEAD` | Like GET, but headers only, no body | ✅ Yes | ✅ Yes | No |
| `OPTIONS` | Ask what methods/capabilities are allowed | ✅ Yes | ✅ Yes | No |

> 📝 **NOTE** — **Idempotent** means "doing it multiple times has the same effect as doing it once." Deleting user #42 twice still results in user #42 being gone (idempotent). Creating a new order via POST twice creates *two* orders (not idempotent) — this matters enormously for retry logic in distributed systems!

> 📝 **NOTE** — **Safe** means the operation doesn't change server state at all — it's a pure read.

---

## 3.2 GET

**Purpose:** Retrieve data without modifying anything on the server.

```bash
# Basic GET (this is curl's default method — no -X needed)
curl https://api.example.com/users/42

# GET with query parameters
curl "https://api.example.com/users?active=true&sort=name"

# GET with custom headers (e.g., requesting JSON explicitly)
curl -H "Accept: application/json" https://api.example.com/users/42
```

**Production example:** Checking a service's health before routing traffic to it in a deployment pipeline.

```bash
curl -s -o /dev/null -w "%{http_code}" https://service.internal/healthz
```

> 🎯 **BEST PRACTICE** — GET requests should never have side effects. If a "GET" endpoint deletes data, that's a serious API design bug (and a well-known security disaster class — bots/crawlers following GET links have accidentally deleted production data in the past).

> 🧠 **INTERVIEW ANGLE** — "Why shouldn't GET have a body?" → Technically HTTP allows it, but it's non-standard, many servers/proxies/caches ignore or strip it, and it violates the "safe" semantic. Never design an API that requires a GET body.

---

## 3.3 POST

**Purpose:** Create a new resource, or trigger a non-idempotent action (login, file upload, triggering a build).

```bash
# POST JSON data
curl -X POST https://api.example.com/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Ashu Rai","role":"devops-engineer"}'

# POST form-encoded data (classic HTML form style)
curl -X POST https://api.example.com/login \
  -d "username=ashu&password=secret123"
```

**Typical payload:** JSON object for APIs, or `application/x-www-form-urlencoded` key=value pairs for classic web forms.

**Production example:** Triggering a Jenkins build remotely.

```bash
curl -X POST "https://jenkins.example.com/job/deploy-app/build" \
  --user "ashu:$JENKINS_API_TOKEN"
```

> ❌ **COMMON MISTAKE** — Forgetting `Content-Type: application/json` when sending JSON with `-d`. Without it, many servers will try to parse the body as form-encoded and fail or silently misinterpret it.

> 🧠 **INTERVIEW ANGLE** — "Why is retrying a failed POST dangerous?" → Because POST is not idempotent — if the server actually processed the request but the response was lost (e.g., network blip), blindly retrying can create a duplicate resource (e.g., charging a customer twice). Production systems use **idempotency keys** (a unique client-generated ID sent in a header) to make POST retries safe.

---

## 3.4 PUT

**Purpose:** Replace a resource **entirely** with the data you send. If a field is missing from your payload, PUT semantics say it should be removed/reset.

```bash
curl -X PUT https://api.example.com/users/42 \
  -H "Content-Type: application/json" \
  -d '{"name":"Ashu Rai","role":"senior-devops-engineer","active":true}'
```

**Production example:** Uploading a full configuration file to replace an existing one in a config-management API.

> 🎯 **BEST PRACTICE** — Because PUT is idempotent, it's the safer choice for automated retry logic and infrastructure-as-code style operations ("make the resource look exactly like this").

> ❌ **COMMON MISTAKE** — Using PUT when you only want to change one field. This can accidentally wipe out other fields the client didn't know about. Use PATCH instead.

---

## 3.5 PATCH

**Purpose:** Apply a **partial** update — only the fields you send are changed; everything else stays as-is.

```bash
curl -X PATCH https://api.example.com/users/42 \
  -H "Content-Type: application/json" \
  -d '{"role":"lead-devops-engineer"}'
```

**Production example:** Updating just the replica count on a Kubernetes Deployment via the API server, without touching the rest of the spec.

> 🧠 **INTERVIEW ANGLE** — "PUT vs PATCH?" → PUT replaces the whole resource; PATCH changes only specified fields. PUT is idempotent by definition; PATCH's idempotency depends on implementation (a PATCH that says "increment counter by 1" is *not* idempotent, but one that says "set field X to Y" *is*).

---

## 3.6 DELETE

**Purpose:** Remove a resource.

```bash
curl -X DELETE https://api.example.com/users/42 \
  -H "Authorization: Bearer $TOKEN"
```

**Production example:** Cleaning up a stale feature-branch environment via API at the end of a CI/CD pipeline.

> 🎯 **BEST PRACTICE** — DELETE endpoints should require strong authentication/authorization and ideally support **soft deletes** (marking as deleted rather than permanently erasing) for recoverability.

> ❌ **COMMON MISTAKE** — Scripting DELETE calls in a loop without a dry-run/confirmation step. This is a classic cause of "we accidentally deleted every record in production" incidents.

---

## 3.7 HEAD

**Purpose:** Same as GET, but the server sends back **only headers, no body**. Used to check "does this exist / how big is it / has it changed" cheaply, without downloading the whole thing.

```bash
curl -I https://example.com/big-file.iso
```

**Production example:** Checking if a large file exists and its size before deciding whether to download it, or checking `Last-Modified`/`ETag` to see if a cached copy is still fresh.

> 💡 **TIP** — `curl -I` is one of the fastest ways to check "is this URL even reachable" without wasting bandwidth on the body.

---

## 3.8 OPTIONS

**Purpose:** Ask the server "what HTTP methods and capabilities are supported at this endpoint?" Heavily used by browsers for **CORS preflight** requests before making cross-origin API calls.

```bash
curl -X OPTIONS -i https://api.example.com/users/42
# Look for the "Allow:" header in the response, e.g.:
# Allow: GET, PUT, PATCH, DELETE, OPTIONS
```

**Production example:** Debugging a CORS issue where a frontend app on `app.example.com` can't call an API on `api.example.com` — checking whether the API's OPTIONS response includes the correct `Access-Control-Allow-Origin` header.

```bash
curl -X OPTIONS -i https://api.example.com/data \
  -H "Origin: https://app.example.com" \
  -H "Access-Control-Request-Method: POST"
```

> 🧠 **INTERVIEW ANGLE** — "What is a CORS preflight request and how would you debug it with curl?" → It's an automatic `OPTIONS` request browsers send before certain cross-origin requests, to check permission. Debug it by manually sending the same OPTIONS request with curl and inspecting the `Access-Control-Allow-*` response headers.

---

## 3.9 HTTP Methods — Interview Rapid-Fire

| Question | Answer |
|---|---|
| Which methods are idempotent? | GET, PUT, DELETE, HEAD, OPTIONS (and, semantically, TRACE) |
| Which methods are "safe" (no side effects)? | GET, HEAD, OPTIONS |
| Which method has a request body almost always? | POST, PUT, PATCH |
| Which method would you use to check if a resource exists without downloading it? | HEAD |
| Which method is used for CORS preflight? | OPTIONS |


---

# Part 4: Status Codes, Redirects, Compression, Proxies, Timeouts, Retries

## 4.1 HTTP Status Codes

**WHY do status codes exist?** A three-digit number that instantly tells the client (and any human reading logs) "how did this request go?" without parsing the body.

| Range | Category | Meaning |
|---|---|---|
| **1xx** | Informational | Request received, still processing |
| **2xx** | Success | Request worked |
| **3xx** | Redirection | You need to go somewhere else |
| **4xx** | Client Error | You (the client) did something wrong |
| **5xx** | Server Error | The server did something wrong |

### Most Important Codes for DevOps Engineers

| Code | Name | Meaning | Typical Cause |
|---|---|---|---|
| 200 | OK | Success | — |
| 201 | Created | Resource created (typical POST success) | — |
| 204 | No Content | Success, nothing to return | Successful DELETE |
| 301 | Moved Permanently | Resource permanently at new URL | Domain migration |
| 302 | Found (temporary redirect) | Resource temporarily at new URL | Login redirects |
| 304 | Not Modified | Cached version is still valid | Conditional GET with ETag |
| 400 | Bad Request | Malformed request syntax/payload | Broken JSON, missing fields |
| 401 | Unauthorized | Missing/invalid authentication | No/expired token |
| 403 | Forbidden | Authenticated but not allowed | Insufficient permissions |
| 404 | Not Found | Resource doesn't exist | Typo in URL, deleted resource |
| 405 | Method Not Allowed | Wrong HTTP verb for this endpoint | Using POST on a GET-only route |
| 408 | Request Timeout | Server gave up waiting for the request | Slow client, network issue |
| 409 | Conflict | Request conflicts with current state | Duplicate resource, version mismatch |
| 429 | Too Many Requests | Rate limit exceeded | Hitting an API too fast |
| 500 | Internal Server Error | Generic server-side crash | Unhandled exception |
| 502 | Bad Gateway | Upstream server sent an invalid response | Backend crashed, proxy misconfig |
| 503 | Service Unavailable | Server temporarily can't handle requests | Overload, maintenance, no healthy pods |
| 504 | Gateway Timeout | Upstream took too long to respond | Slow backend, DB query hanging |

```bash
# Get ONLY the status code (extremely common in monitoring scripts)
curl -s -o /dev/null -w "%{http_code}\n" https://api.example.com/health

# Fail loudly on 4xx/5xx instead of printing the error body silently
curl --fail https://api.example.com/health
```

> 🧠 **INTERVIEW ANGLE** — "Difference between 401 and 403?" → **401** = "I don't know who you are" (authentication problem — no/invalid credentials). **403** = "I know who you are, but you're not allowed" (authorization problem). This is one of the most common interview questions about curl/HTTP.

---

## 4.2 Redirects

A **redirect** tells the client "the resource you want is actually somewhere else — go there instead," using a 3xx status code plus a `Location` header.

```bash
# By default, curl does NOT follow redirects — you'll just see the 3xx response
curl -i https://short.example.com/abc

# -L makes curl follow redirects automatically
curl -L https://short.example.com/abc

# Limit how many redirects curl will follow (protects against redirect loops)
curl -L --max-redirs 5 https://short.example.com/abc
```

> ⚠️ **WARNING** — A **redirect loop** (A redirects to B, B redirects to A) will hang your script or automation forever unless you cap it with `--max-redirs`. This is a real production incident category (e.g., misconfigured HTTPS-redirect rules that loop).

> 🎯 **BEST PRACTICE** — When following redirects while sending credentials, be careful: by default curl will **re-send your `Authorization` header to the new host** on redirect, which can leak credentials to an unintended third-party domain. Use `--location-trusted` deliberately, and otherwise be cautious.

---

## 4.3 Compression

**WHY does compression exist?** Sending less data over the network = faster responses and lower bandwidth costs.

```bash
# Ask the server for a compressed response and have curl decompress automatically
curl --compressed https://api.example.com/large-dataset
```

`--compressed` adds `Accept-Encoding: gzip, deflate, br` to the request and automatically decodes whatever the server sends back. Without it, if the server sends gzip anyway, curl would print garbled binary data.

> 💡 **TIP** — Always use `--compressed` when downloading large JSON API responses — this alone can cut transfer time significantly with zero downside.

---

## 4.4 Proxies

A **proxy** sits between the client and the destination server — common in corporate networks, for caching, or for routing traffic through a specific egress point.

```bash
# Route a request through an HTTP proxy
curl -x http://proxy.corp.com:8080 https://api.example.com/data

# Proxy with authentication
curl -x http://user:pass@proxy.corp.com:8080 https://api.example.com/data

# Bypass the proxy for specific hosts (via environment variable, curl respects it)
export NO_PROXY="internal.example.com,localhost"
```

> 📝 **NOTE** — curl automatically respects the standard `http_proxy`, `https_proxy`, and `no_proxy` environment variables — very useful in CI/CD systems and corporate environments where a proxy is set globally.

---

## 4.5 Timeouts

**WHY do timeouts matter?** Without them, a hung connection can block your script/pipeline forever — a single unreachable server can stall an entire CI/CD job until it hits an external timeout (or never).

```bash
# Maximum time allowed just to establish the connection (DNS + TCP + TLS)
curl --connect-timeout 5 https://api.example.com

# Maximum time for the ENTIRE operation (connect + transfer)
curl --max-time 30 https://api.example.com

# Combine both — good production practice
curl --connect-timeout 5 --max-time 30 https://api.example.com/health
```

> 🎯 **BEST PRACTICE** — **Always** set both `--connect-timeout` and `--max-time` in any script or automation that calls curl. An unbounded curl call in a monitoring script is a classic cause of "why did our health-check cron job silently stop running an hour ago."

---

## 4.6 Retries

**WHY retries matter?** Networks are flaky — a transient blip shouldn't fail your whole deployment pipeline.

```bash
# Retry up to 3 times on transient errors (timeouts, 5xx-ish transport errors)
curl --retry 3 https://api.example.com/health

# Also retry on ALL errors, including HTTP error codes like 500
curl --retry 3 --retry-all-errors https://api.example.com/health

# Wait N seconds between retries (avoid hammering a struggling server)
curl --retry 3 --retry-delay 5 https://api.example.com/health
```

> ⚠️ **WARNING** — By default, `--retry` only retries on specific transient transport-level problems — **not** on HTTP-level errors like a 500 response. If you want curl to also retry on HTTP error status codes, you need `--retry-all-errors` (curl 7.71.0+).

> ❌ **COMMON MISTAKE** — Retrying non-idempotent POST requests blindly in scripts without considering duplicate-creation risk (see Part 3.3). Combine retries with idempotency keys where possible.


---

# Part 5: curl Options Masterclass

Every option below follows the same format: **Syntax → Meaning → Default → Example → Expected Output → Mistakes → Best Practice → Security**.

## 5.1 `-v` / `--verbose`

**Meaning:** Shows the full conversation — connection details, request headers (`>`), response headers (`<`), and protocol info (`*`).

```bash
curl -v https://api.example.com/health
```

**Expected output (abbreviated):**
```
*   Trying 93.184.216.34:443...
* Connected to api.example.com (93.184.216.34) port 443
* TLSv1.3 handshake completed
> GET /health HTTP/1.1
> Host: api.example.com
> User-Agent: curl/8.4.0
>
< HTTP/1.1 200 OK
< Content-Type: application/json
<
{"status":"ok"}
```

> 🎯 **BEST PRACTICE** — `-v` is your **first move** in almost every debugging session. It instantly tells you: did DNS resolve? Did TCP connect? Did TLS succeed? What did you actually send? What did the server actually say?

## 5.2 `-vv` (extra verbosity via repeated flags / `--trace`)

> 📝 **NOTE** — Plain curl CLI doesn't have a literal `-vv` flag that doubles verbosity like some tools (e.g. ssh); repeating `-v` has no additional effect in curl. For deeper visibility than `-v`, reach for `--trace` or `--trace-ascii` below, which show **raw bytes on the wire**, including binary/TLS record data.

## 5.3 `--trace` / `--trace-ascii`

**Meaning:** Dumps the full raw network conversation — every byte sent and received — to a file. `--trace` includes hex+ASCII; `--trace-ascii` is ASCII-only (easier to read for text protocols like HTTP).

```bash
curl --trace-ascii trace.log https://api.example.com/health
cat trace.log
```

**Expected output:** A timestamped, byte-level log of the entire session, including TLS handshake bytes.

> 🎯 **BEST PRACTICE** — Use `--trace-ascii` when you need to send a support ticket to a vendor/API provider proving *exactly* what was sent over the wire, or when debugging a subtle protocol-level issue `-v` doesn't fully reveal.

> ⚠️ **SECURITY** — Trace files can contain **plaintext credentials, tokens, and cookies**. Never attach a raw trace file to a public bug report or ticket without redacting secrets first.

## 5.4 `-I` / `--head`

**Meaning:** Sends a HEAD request — headers only, no body.

```bash
curl -I https://example.com
```
**Default behavior:** Without `-I`, curl performs a GET and downloads the full body.

> ❌ **COMMON MISTAKE** — Using `-I` on an endpoint that doesn't support HEAD (some APIs return 405). If that happens, use `curl -s -o /dev/null -D - https://url` instead, which does a full GET but only prints headers.

## 5.5 `-L` / `--location`

**Meaning:** Follow redirects (3xx responses with a `Location` header).

```bash
curl -L https://short.ly/abc123
```
**Default behavior:** Without `-L`, curl stops at the first redirect and shows the 3xx response as-is.

> ⚠️ **SECURITY** — Combined with `-u`/`Authorization` headers, following redirects across domains can leak credentials to an unintended host. See Part 4.2.

## 5.6 `-k` / `--insecure`

**Meaning:** Skips TLS certificate verification entirely.

```bash
curl -k https://self-signed.internal.example.com
```
**Default behavior:** Without `-k`, curl rejects any connection where the certificate isn't trusted, expired, or hostname-mismatched.

> ⚠️ **SECURITY** — This is the single most misused curl flag in production. It defeats the entire purpose of TLS (protection against man-in-the-middle attacks). Reserve it strictly for local dev/test against known systems. In production, fix the cert or add the correct CA with `--cacert`.

## 5.7 `-H` / `--header`

**Meaning:** Adds a custom header to the request. Can be repeated for multiple headers.

```bash
curl -H "Authorization: Bearer $TOKEN" -H "Accept: application/json" https://api.example.com/data
```

> ❌ **COMMON MISTAKE** — Putting a colon inside the value without proper quoting, or forgetting to quote a header value containing spaces — the shell will split it incorrectly.

## 5.8 `-d` / `--data`

**Meaning:** Sends data in the request body, and implicitly switches the method to POST if none is specified.

```bash
curl -d '{"name":"ashu"}' -H "Content-Type: application/json" https://api.example.com/users

# Send data from a file
curl -d @payload.json -H "Content-Type: application/json" https://api.example.com/users

# --data-raw (does not interpret leading @ as "read from file")
curl --data-raw '@notafile' https://api.example.com/echo
```

> 📝 **NOTE** — `-d` URL-encodes nothing by default for JSON — it sends exactly what you give it. For form fields needing URL-encoding, use `--data-urlencode` instead.

## 5.9 `-X` / `--request`

**Meaning:** Explicitly sets the HTTP method.

```bash
curl -X DELETE https://api.example.com/users/42
```

> ❌ **COMMON MISTAKE** — Adding `-X POST` when you already used `-d` (which implies POST) — harmless but redundant. The real danger: adding `-X GET` alongside `-d`, which some server frameworks handle inconsistently (GET with a body is non-standard).

## 5.10 `-u` / `--user`

**Meaning:** Sends HTTP Basic Authentication credentials.

```bash
curl -u "ashu:mypassword" https://api.example.com/secure
# If you omit the password, curl prompts for it interactively (safer — avoids shell history)
curl -u "ashu" https://api.example.com/secure
```

> ⚠️ **SECURITY** — Never hardcode passwords directly in scripts or shell history. Use `-u "user:"` and let curl prompt, or better, pull credentials from an environment variable or secrets manager. See Part 7.

## 5.11 `-O` / `--remote-name`

**Meaning:** Saves the downloaded file using the **same filename as in the URL**.

```bash
curl -O https://example.com/files/report-2026.pdf
# Saves as: report-2026.pdf
```

## 5.12 `-o` / `--output`

**Meaning:** Saves the downloaded content to a filename **you specify**.

```bash
curl -o my-report.pdf https://example.com/files/report-2026.pdf
```

> 💡 **TIP** — `-o /dev/null` is a very common production pattern to discard the body and only inspect headers/status/timing (used constantly in health-check scripts, see `-w` below).

## 5.13 `-C -` / `--continue-at -`

**Meaning:** Resumes a previously interrupted download from where it left off, auto-detecting the offset.

```bash
curl -C - -O https://example.com/big-linux-distro.iso
```

> 🎯 **BEST PRACTICE** — Essential for downloading large ISOs, container base layers, or ML model files over unreliable connections. Combine with `--retry` for fully automated resumable downloads.

## 5.14 `-F` / `--form`

**Meaning:** Sends a `multipart/form-data` request — the format used for **file uploads** and mixed form fields.

```bash
curl -F "file=@report.pdf" -F "description=Monthly report" https://api.example.com/upload
```
**Default behavior:** Without `-F`, curl uses `-d` style encoding, which cannot represent binary file uploads correctly.

> ❌ **COMMON MISTAKE** — Using `-d` instead of `-F` to upload a file. `-d @file` sends the *literal bytes of the file as the whole body* (fine for raw uploads, e.g., to S3 pre-signed URLs) but is **not** the same as an HTML multipart form field — mixing these up is one of the most common curl upload bugs.

## 5.15 `-b` / `--cookie`

**Meaning:** Sends cookies with the request — either a literal string or a file to read from.

```bash
curl -b "session=abc123" https://api.example.com/dashboard
curl -b cookies.txt https://api.example.com/dashboard
```

## 5.16 `-c` / `--cookie-jar`

**Meaning:** Saves cookies the server sends back into a file (a "cookie jar"), for reuse in later requests.

```bash
curl -c cookies.txt https://api.example.com/login -d "user=ashu&pass=secret"
```

## 5.17 `-w` / `--write-out`

**Meaning:** Prints custom formatted output about the request after it completes — status code, timing breakdown, sizes, etc. **Extremely powerful for monitoring scripts.**

```bash
curl -s -o /dev/null -w "Status: %{http_code}\nTotal Time: %{time_total}s\nDNS Time: %{time_namelookup}s\n" https://api.example.com/health
```

**Expected output:**
```
Status: 200
Total Time: 0.184s
DNS Time: 0.021s
```

| Variable | Meaning |
|---|---|
| `%{http_code}` | HTTP status code |
| `%{time_total}` | Total request time |
| `%{time_namelookup}` | DNS resolution time |
| `%{time_connect}` | TCP connect time |
| `%{time_appconnect}` | TLS handshake time |
| `%{size_download}` | Bytes downloaded |
| `%{speed_download}` | Download speed |

> 🎯 **BEST PRACTICE** — `-w` combined with `-s -o /dev/null` is THE standard pattern for building lightweight monitoring/health-check scripts without needing Prometheus exporters for simple checks.

## 5.18 `-s` / `--silent`

**Meaning:** Suppresses the progress meter and error messages — only the response body (or `-w` output) is printed.

```bash
curl -s https://api.example.com/data
```

## 5.19 `-S` / `--show-error`

**Meaning:** When combined with `-s`, still shows error messages (just hides the progress bar/meter). This is the standard pairing for scripts: `-sS`.

```bash
curl -sS https://api.example.com/data
```

> 🎯 **BEST PRACTICE** — Always use `-sS` together in scripts — silent enough to keep logs clean, but you still find out if something actually failed.

## 5.20 `--connect-timeout`

Covered in depth in Part 4.5. Limits time for connection establishment only.

## 5.21 `--max-time`

Covered in depth in Part 4.5. Limits total time for connect + transfer.

## 5.22 `--retry`

Covered in depth in Part 4.6.

## 5.23 `--retry-all-errors`

Covered in depth in Part 4.6. (Requires curl 7.71.0+.)

## 5.24 `--retry-delay`

**Meaning:** Fixed number of seconds to wait between retries (overrides curl's default exponential backoff).

```bash
curl --retry 5 --retry-delay 2 https://api.example.com/health
```

## 5.25 `--resolve`

Covered in depth in Part 2.3. Force-maps a hostname to a specific IP, bypassing DNS.

## 5.26 `--compressed`

Covered in depth in Part 4.3.

## 5.27 `--user-agent` / `-A`

**Meaning:** Sets the `User-Agent` header, identifying the client to the server.

```bash
curl --user-agent "MyMonitoringBot/1.0" https://api.example.com/health
```

> 📝 **NOTE** — Some servers/CDNs block requests with curl's default User-Agent (`curl/8.x.x`) as a crude anti-bot measure. Setting a custom, honest User-Agent can resolve unexpected 403s.

## 5.28 `--proxy` / `-x`

Covered in depth in Part 4.4.

## 5.29 `--fail` / `-f`

**Meaning:** Makes curl return a non-zero exit code (and suppress the error body) on HTTP error responses (4xx/5xx), instead of printing the error page as if it succeeded.

```bash
curl --fail https://api.example.com/health || echo "Health check failed!"
```
**Default behavior:** Without `--fail`, curl exits with code `0` even on a 404 or 500 — because from a *transport* perspective, the request "succeeded" (a response was received). This surprises almost everyone the first time.

> 🎯 **BEST PRACTICE** — **Always use `--fail` (or `-f`) in scripts** that check `$?` (the exit code) to decide success/failure. This is one of the most important production lessons in this entire handbook.

## 5.30 `--http2` and HTTP/3

**Meaning:** Forces curl to use HTTP/2 (or HTTP/3 via `--http3`, where compiled with QUIC support) instead of negotiating automatically.

```bash
curl --http2 -v https://api.example.com/data
curl --http3 https://api.example.com/data   # requires curl built with HTTP/3 support
```

> 📝 **NOTE** — HTTP/2 introduced multiplexing (many requests over one connection) and header compression. HTTP/3 replaces TCP with QUIC (over UDP), reducing connection setup latency and eliminating head-of-line blocking at the transport layer.

## 5.31 `--limit-rate`

**Meaning:** Caps the transfer speed — useful to avoid saturating a shared network link during large downloads/uploads.

```bash
curl --limit-rate 1M -O https://example.com/large-file.iso
```

## 5.32 `--interface`

**Meaning:** Binds the outgoing request to a specific network interface (useful on multi-homed servers, e.g., choosing between a public and private NIC).

```bash
curl --interface eth1 https://api.example.com/data
```

## 5.33 `--cacert`

Covered in Part 2.5. Points curl to a specific CA certificate bundle for verification instead of the system default.

```bash
curl --cacert /etc/pki/internal-ca.pem https://internal-api.example.com
```

## 5.34 `--cert` and `--key`

**Meaning:** Provides curl's **own** client certificate and private key for **mutual TLS (mTLS)** — where the *server* also verifies *who the client is*, not just the reverse.

```bash
curl --cert client.pem --key client-key.pem https://secure-internal-api.example.com/data
```

> 🎯 **BEST PRACTICE** — mTLS is standard in zero-trust service-to-service communication (e.g., inside a service mesh like Istio/Linkerd). Covered in full depth in Part 6.9.

---

## 5.35 Options Quick Reference Table

| Option | Long Form | Purpose |
|---|---|---|
| `-v` | `--verbose` | Show full request/response conversation |
| — | `--trace-ascii` | Raw byte-level trace to a file |
| `-I` | `--head` | HEAD request (headers only) |
| `-L` | `--location` | Follow redirects |
| `-k` | `--insecure` | Skip TLS verification (danger!) |
| `-H` | `--header` | Add a custom header |
| `-d` | `--data` | Send request body (implies POST) |
| `-X` | `--request` | Set HTTP method explicitly |
| `-u` | `--user` | Basic auth credentials |
| `-O` | `--remote-name` | Save file using URL's filename |
| `-o` | `--output` | Save file with custom name |
| `-C -` | `--continue-at -` | Resume interrupted download |
| `-F` | `--form` | multipart/form-data (file uploads) |
| `-b` | `--cookie` | Send cookies |
| `-c` | `--cookie-jar` | Save cookies to file |
| `-w` | `--write-out` | Custom formatted output (status, timing) |
| `-s` | `--silent` | Suppress progress/errors |
| `-S` | `--show-error` | Show errors even with `-s` |
| — | `--connect-timeout` | Max time to connect |
| — | `--max-time` | Max time for whole operation |
| — | `--retry` | Retry on transient failure |
| — | `--retry-all-errors` | Retry on HTTP errors too |
| — | `--retry-delay` | Fixed delay between retries |
| — | `--resolve` | Force hostname → IP mapping |
| — | `--compressed` | Request/decode compressed responses |
| `-A` | `--user-agent` | Set User-Agent header |
| `-x` | `--proxy` | Route through a proxy |
| `-f` | `--fail` | Exit non-zero on HTTP errors |
| — | `--http2` / `--http3` | Force HTTP version |
| — | `--limit-rate` | Cap transfer speed |
| — | `--interface` | Bind to specific network interface |
| — | `--cacert` | Custom CA bundle for verification |
| — | `--cert` / `--key` | Client cert/key for mTLS |


---

# Part 6: Authentication Deep Dive

**WHY does authentication matter so much in DevOps?** Nearly every API you'll touch professionally — GitHub, Kubernetes, Jenkins, Vault, cloud providers — requires proving who you are before it lets you do anything. Understanding these mechanisms deeply is what separates "I copy-pasted a curl command" from "I understand what's actually happening."

## 6.1 Basic Authentication

**WHAT it is:** The username and password are combined as `username:password`, Base64-encoded (**not encrypted!**), and sent in the `Authorization` header.

```bash
curl -u "ashu:mypassword" https://api.example.com/secure
# Equivalent to manually sending:
curl -H "Authorization: Basic $(echo -n 'ashu:mypassword' | base64)" https://api.example.com/secure
```

> ⚠️ **SECURITY** — Base64 is **encoding, not encryption** — anyone who intercepts it can decode it instantly. Basic Auth is only safe over **HTTPS**, where TLS provides the actual encryption. Never use Basic Auth over plain HTTP.

## 6.2 Bearer Token Authentication

**WHAT it is:** A single opaque or structured token proves identity, sent in the `Authorization` header as `Bearer <token>`. "Bearer" means: whoever *holds* (bears) this token is trusted — like a subway ticket, not a photo ID.

```bash
curl -H "Authorization: Bearer $TOKEN" https://api.example.com/data
```

> 🎯 **BEST PRACTICE** — Bearer tokens should always be short-lived and transmitted only over HTTPS, since anyone who steals the token can impersonate the user until it expires or is revoked.

## 6.3 API Keys

**WHAT it is:** A simpler credential, usually a long random string tied to an account/application, often sent as a custom header or query parameter.

```bash
curl -H "X-API-Key: abcd1234efgh5678" https://api.example.com/data
# Or, less securely, as a query param (avoid — ends up in logs/history):
curl "https://api.example.com/data?api_key=abcd1234efgh5678"
```

> ⚠️ **SECURITY** — API keys in **query strings** get logged by web servers, proxies, and browser history. Prefer headers.

## 6.4 JWT (JSON Web Tokens)

**WHAT it is:** A **structured, self-contained** Bearer token, made of three Base64URL-encoded parts separated by dots: `header.payload.signature`. The payload contains claims (user ID, roles, expiry) that the server can verify **without a database lookup**, because the signature proves it hasn't been tampered with.

```bash
curl -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIn0.dGhpc2lzZmFrZQ" \
     https://api.example.com/data
```

> 📝 **NOTE** — Decoding a JWT's header/payload requires **no secret** (they're just Base64, not encrypted) — you can inspect them with `echo $TOKEN | cut -d. -f2 | base64 -d`. But you cannot **forge a valid one** without the server's signing secret/private key. Never store sensitive data unencrypted in a JWT payload, since anyone holding the token can read it.

## 6.5 OAuth 2.0

**WHY it exists:** Lets a user grant a third-party application **limited access** to their data on another service, without ever sharing their actual password with that third party (e.g., "Sign in with Google").

**Simplified flow (Authorization Code grant, the most common):**

```mermaid
sequenceDiagram
    participant U as User
    participant App as Your App
    participant Auth as OAuth Provider (e.g. GitHub)
    participant API as Resource API

    U->>App: Clicks "Login with GitHub"
    App->>Auth: Redirect user to authorize
    U->>Auth: Approves access
    Auth-->>App: Redirects back with an Authorization Code
    App->>Auth: Exchanges Code + Client Secret for an Access Token
    Auth-->>App: Access Token (+ Refresh Token)
    App->>API: Calls API with Bearer Access Token
```

```bash
# Step: exchange an authorization code for an access token
curl -X POST https://oauth.example.com/token \
  -d "grant_type=authorization_code" \
  -d "code=$AUTH_CODE" \
  -d "client_id=$CLIENT_ID" \
  -d "client_secret=$CLIENT_SECRET" \
  -d "redirect_uri=https://myapp.example.com/callback"

# Step: use the resulting access token
curl -H "Authorization: Bearer $ACCESS_TOKEN" https://api.example.com/profile
```

> 🧠 **INTERVIEW ANGLE** — "Difference between OAuth and a plain Bearer token?" → A Bearer token is just *how* the credential is transmitted. OAuth 2.0 is the whole *protocol/flow* for how that token gets issued, scoped, and refreshed, typically involving three parties (user, app, provider) instead of two.

## 6.6 Cookies and Sessions for Auth

Covered in depth in Part 2.8 — used heavily for traditional web-app authentication (as opposed to API-to-API auth, which favors tokens).

## 6.7 Client Certificates

**WHAT it is:** Instead of (or in addition to) a password/token, the *client* itself presents a certificate proving its identity — commonly used for machine-to-machine authentication where there's no human to type a password.

```bash
curl --cert client.crt --key client.key https://secure-api.example.com/data
# If the private key is passphrase-protected:
curl --cert client.crt --key client.key:mypassphrase https://secure-api.example.com/data
```

## 6.8 Mutual TLS (mTLS)

**WHY it exists:** In a zero-trust architecture (very common in Kubernetes service meshes), **both sides must prove identity** — the server proves it to the client (normal TLS), AND the client proves it to the server (mTLS), using certificates on both ends, often issued by an internal Certificate Authority.

```mermaid
sequenceDiagram
    participant C as Client (curl, with cert+key)
    participant S as Server (requires client certs)

    C->>S: ClientHello
    S-->>C: ServerHello + Server Certificate + "CertificateRequest"
    C->>S: Client Certificate
    C->>S: Proof of possessing the matching private key
    S->>S: Verify client cert against trusted internal CA
    Note over C,S: Mutual trust established — encrypted session begins
```

```bash
curl --cert client.pem --key client-key.pem --cacert internal-ca.pem \
     https://internal-service.svc.cluster.local/api/data
```

> 🎯 **BEST PRACTICE** — mTLS is the standard for service-to-service auth inside Kubernetes clusters via service meshes (Istio, Linkerd), and for highly sensitive B2B API integrations (banking, healthcare).

---

## 6.9 Authentication Comparison Table

| Method | Where sent | Best for | Weakness |
|---|---|---|---|
| Basic Auth | `Authorization: Basic <base64>` | Simple internal tools, legacy systems | Only Base64-encoded, needs HTTPS |
| Bearer Token | `Authorization: Bearer <token>` | Modern REST APIs | Anyone holding it can impersonate |
| API Key | Header (preferred) or query param | Simple service-to-service auth | Long-lived, needs careful rotation |
| JWT | Usually as a Bearer token | Stateless auth without DB lookups | Can't be revoked early without extra infra (blocklists) |
| OAuth 2.0 | Flow issues Bearer tokens | Third-party delegated access | Complex to implement correctly |
| Cookies/Sessions | `Cookie` header | Traditional web apps | CSRF risk if not configured carefully |
| Client Certificates / mTLS | TLS layer, not HTTP headers | Machine-to-machine, zero-trust networks | Certificate lifecycle management overhead |


---

# Part 7: Security

## 7.1 TLS Handshake Recap and Deep Notes

Already covered structurally in Part 2.5. Key security-focused additions:

- **TLS 1.3** (modern standard) reduces the handshake to one round trip and removes support for known-weak ciphers by design.
- curl tells you the negotiated TLS version and cipher in verbose mode:

```bash
curl -v https://api.example.com 2>&1 | grep -i "ssl connection\|tls"
```

> 🎯 **BEST PRACTICE** — In production monitoring/security scanning, explicitly test that weak/old protocols are rejected:
```bash
# This SHOULD fail if the server is properly hardened (TLS 1.0 disabled)
curl --tlsv1.0 --tls-max 1.0 https://api.example.com
```

## 7.2 Certificate Validation

curl validates three things by default: (1) the cert is signed by a CA in curl's trust store, (2) the cert hasn't expired, (3) the hostname you connected to matches the cert's CN/SAN.

```bash
# Check expiry date of a remote cert directly (using openssl alongside curl)
echo | openssl s_client -connect api.example.com:443 2>/dev/null | openssl x509 -noout -dates
```

## 7.3 Self-Signed Certificates (Handled Correctly)

Rather than blanket-disabling verification with `-k`, the secure approach is to **trust that specific certificate/CA**:

```bash
# WRONG (disables ALL verification, dangerous):
curl -k https://internal-dev.example.com

# RIGHT (trusts only this specific CA):
curl --cacert internal-dev-ca.pem https://internal-dev.example.com
```

## 7.4 Certificate Pinning

**WHAT it is:** Hard-coding (pinning) the expected certificate's public key fingerprint in the client, so even a certificate signed by a *compromised or coerced* CA is rejected if it doesn't match the pinned fingerprint. This defends against CA-level compromise, not just "no CA at all."

```bash
curl --pinnedpubkey "sha256//AAAAB3NzaC1yc2EAAAADAQABAAAB..." https://api.example.com
```

> 📝 **NOTE** — Pinning is powerful but operationally risky: if you rotate your certificate and forget to update the pin, you lock yourself out. Common in high-security mobile apps and financial APIs; less common for general internal tooling.

## 7.5 Secure Headers

When *you* run a server, and when auditing one with curl, check for these security headers in responses:

```bash
curl -sI https://example.com | grep -iE "strict-transport-security|x-content-type-options|x-frame-options|content-security-policy"
```

| Header | Purpose |
|---|---|
| `Strict-Transport-Security` | Forces browsers to only use HTTPS for this domain (HSTS) |
| `X-Content-Type-Options: nosniff` | Prevents browsers from guessing content types (mitigates some attacks) |
| `X-Frame-Options` | Prevents clickjacking via iframe embedding |
| `Content-Security-Policy` | Restricts what scripts/resources a page can load |

## 7.6 Secret Management — Never Do This

> ❌ **COMMON MISTAKE** — Hardcoding secrets directly in commands:
```bash
# BAD — visible in shell history, process list (ps aux), and shoulder-surfing
curl -H "Authorization: Bearer sk_live_abc123..." https://api.example.com
```

> 🎯 **BEST PRACTICE** — Pull secrets from environment variables (populated from a secrets manager), never literal strings:
```bash
# GOOD
export API_TOKEN=$(vault kv get -field=token secret/myapp/api)
curl -H "Authorization: Bearer $API_TOKEN" https://api.example.com
unset API_TOKEN
```

Other good practices:
- Use `--netrc` / `~/.netrc` (permissions `600`) to avoid credentials appearing in `ps aux` at all.
- Use `-u user:` (trailing colon) to force an interactive password prompt instead of a literal password in the command.
- In CI/CD, use the platform's native secret store (GitHub Actions secrets, Jenkins Credentials Binding) — never echo secrets into logs.

```bash
# .netrc-based auth avoids credentials appearing in the command line at all
# ~/.netrc content:
# machine api.example.com login ashu password s3cr3t
curl --netrc https://api.example.com/secure
```

## 7.7 Token Handling Best Practices

- Treat tokens like passwords: never log them, never commit them to Git, never paste them into chat tools.
- Set the shortest viable expiry (TTL) for tokens used in automation.
- Rotate tokens regularly and immediately upon any suspected leak.
- Use `.gitignore` for any file containing tokens (`cookies.txt`, `.env`, `*.pem` private keys).

## 7.8 Secure Scripting and Automation

```bash
#!/usr/bin/env bash
set -euo pipefail   # fail fast on errors, undefined vars, and pipe failures

TOKEN="${API_TOKEN:?Error: API_TOKEN environment variable not set}"

response=$(curl -sS --fail \
  --connect-timeout 5 --max-time 30 \
  -H "Authorization: Bearer ${TOKEN}" \
  -w "\n%{http_code}" \
  "https://api.example.com/health")

status_code=$(echo "$response" | tail -n1)
body=$(echo "$response" | sed '$d')

if [[ "$status_code" -ne 200 ]]; then
  echo "Health check failed with status $status_code" >&2
  exit 1
fi

echo "Health check passed: $body"
```

> 🎯 **BEST PRACTICE — Secure Automation Checklist**
> - [ ] `set -euo pipefail` at the top of every script
> - [ ] Secrets from env vars / secrets manager, never literals
> - [ ] Always `--fail`, `--connect-timeout`, `--max-time`
> - [ ] Never `-k` in production
> - [ ] Redact secrets before logging curl output
> - [ ] Use `-sS` (silent but show errors) to keep CI/CD logs clean but informative


---

# Part 8: Downloads, Uploads, Forms, Performance, Debugging

## 8.1 Downloads

```bash
# Basic download, keep original filename
curl -O https://example.com/ubuntu-24.04-server.iso

# Download with a custom name
curl -o my-linux.iso https://example.com/ubuntu-24.04-server.iso

# Download quietly (good for scripts), show only errors
curl -sS -O https://example.com/ubuntu-24.04-server.iso

# Download multiple files in one command
curl -O https://example.com/file1.txt -O https://example.com/file2.txt

# Follow redirects while downloading (many CDN download links redirect)
curl -L -O https://example.com/latest-release.tar.gz
```

## 8.2 Resuming Interrupted Downloads

```bash
# First attempt gets interrupted (Ctrl+C, network drop, etc.)
curl -O https://example.com/big-file.iso

# Resume from where it left off
curl -C - -O https://example.com/big-file.iso
```

> 🎯 **BEST PRACTICE** — For long-running download automation (e.g., pulling large ML models or ISOs in a pipeline), always combine resume + retry:
```bash
curl -C - --retry 5 --retry-delay 10 -O https://example.com/big-file.iso
```

## 8.3 Verifying Downloads (Checksums)

```bash
curl -O https://example.com/ubuntu-24.04-server.iso
curl -O https://example.com/SHA256SUMS
sha256sum -c SHA256SUMS --ignore-missing
```

> ⚠️ **WARNING** — Never skip checksum verification for security-critical downloads (ISOs, binaries, installer scripts). This is your defense against corrupted transfers and, in some cases, compromised mirrors.

## 8.4 Uploads

```bash
# Upload raw file content as the entire body (common for S3 pre-signed URLs, Nexus, artifact repos)
curl -X PUT --upload-file build-artifact.tar.gz "https://storage.example.com/artifacts/build-artifact.tar.gz"

# Upload via multipart form (mimics an HTML form file input)
curl -F "file=@build-artifact.tar.gz" https://api.example.com/upload

# Upload with additional form fields alongside the file
curl -F "file=@report.pdf" -F "author=ashu" -F "category=monthly" https://api.example.com/upload
```

> 📝 **NOTE** — `--upload-file` (`-T`) uses PUT semantics and streams the raw file as the request body — ideal for object storage APIs (S3, MinIO, Nexus raw repos) that expect the literal file bytes. `-F` builds a proper `multipart/form-data` body — ideal for traditional web-app file upload endpoints.

## 8.5 Multipart Forms in Detail

```bash
curl -F "name=Ashu Rai" \
     -F "resume=@resume.pdf;type=application/pdf" \
     -F "portfolio_url=https://github.com/ashurai/linux-for-devops" \
     https://jobs.example.com/api/apply
```

> 💡 **TIP** — The `;type=` suffix explicitly sets the MIME type of an uploaded file part, useful when the server is strict about `Content-Type` per field.

## 8.6 Performance Measurement

```bash
curl -s -o /dev/null -w "\
DNS Lookup:     %{time_namelookup}s\n\
TCP Connect:    %{time_connect}s\n\
TLS Handshake:  %{time_appconnect}s\n\
Pre-transfer:   %{time_pretransfer}s\n\
Start Transfer: %{time_starttransfer}s\n\
Total Time:     %{time_total}s\n" \
https://api.example.com/data
```

This single command is one of the most valuable diagnostic patterns in this entire handbook — it tells you **exactly which phase of the request is slow**: DNS? TCP? TLS? Or the server itself thinking (time to first byte = `time_starttransfer` minus `time_pretransfer`)?

> 🧠 **INTERVIEW ANGLE** — "How would you determine if slowness is due to DNS, network, or the application itself?" → This exact `-w` timing breakdown is the textbook answer.

## 8.7 Debugging Toolkit Summary

| Goal | Command |
|---|---|
| See full conversation | `curl -v` |
| See raw bytes on the wire | `curl --trace-ascii trace.log` |
| See only response headers | `curl -I` or `curl -s -o /dev/null -D -` |
| Isolate timing bottleneck | `curl -w` timing breakdown (8.6) |
| Force a specific IP (bypass DNS) | `curl --resolve` |
| Test through a proxy | `curl -x` |
| Confirm TLS version/cipher | `curl -v \| grep -i tls` |
| Force-fail on HTTP errors for scripting | `curl --fail` |


---

# Part 9: DevOps Production Labs

32 hands-on labs across every major DevOps tool category. Each lab follows the same structure: **Objective → Architecture → Background → Prerequisites → Commands → Expected Output → Verification → Troubleshooting → Cleanup → Interview Questions.**

> 📝 **NOTE** — Replace placeholder values (`$TOKEN`, `example.com`, namespace names, etc.) with your own environment's real values. Labs assume a Linux shell (bash/zsh).

## Lab Index

| # | Category | Lab |
|---|---|---|
| 1 | Linux | Website Availability Monitoring |
| 2 | Linux | Downloading a Linux ISO Securely |
| 3 | Linux | Resuming Interrupted Downloads |
| 4 | Linux | Verifying Downloads with Checksums |
| 5 | Linux | Testing Mirror Availability & Speed |
| 6 | GitHub | REST API — User & Repo Info |
| 7 | GitHub | Search API |
| 8 | GitHub | Releases API — Download Assets |
| 9 | GitHub | Repository API — Branches & Commits |
| 10 | GitHub | Authentication & Rate Limits |
| 11 | Docker | Docker Hub API |
| 12 | Docker | Registry API v2 — Auth & Manifests |
| 13 | Kubernetes | API Server Direct Access |
| 14 | Kubernetes | Pods, Deployments, Services |
| 15 | Kubernetes | ConfigMaps & Secrets |
| 16 | Kubernetes | Readiness & Liveness Probes |
| 17 | Kubernetes | Port-Forwarding & Dashboard |
| 18 | Kubernetes | Ingress Testing & Troubleshooting |
| 19 | Jenkins | Trigger Build & Check Status |
| 20 | Jenkins | Download Artifacts with Token Auth |
| 21 | Prometheus | Health, Targets & Query API |
| 22 | Grafana | Health, Dashboard & Datasource API |
| 23 | NGINX | SSL, Redirects, Headers, Health |
| 24 | Apache | Methods, Headers, Redirects |
| 25 | AWS | EC2 IMDSv2 |
| 26 | AWS | S3 REST & Pre-Signed URLs |
| 27 | Terraform | Registry API |
| 28 | Helm | Chart Repository Testing |
| 29 | ArgoCD | Login & Application Sync |
| 30 | SonarQube | Authentication & Project API |
| 31 | Nexus | Upload, Download & Auth |
| 32 | Vault | Health, Auth & Secrets API |

---

## Lab 1: Website Availability Monitoring

**Objective:** Build a repeatable check that confirms a website is up and responding correctly.

**Architecture:**
```mermaid
graph LR
    A[Monitoring Script/Cron] -->|curl -w| B[Target Website]
    B -->|HTTP Status + Timing| A
    A -->|Alert if down| C[Ops/Slack/Email]
```

**Background:** Uptime monitoring is the most basic SRE responsibility. Commercial tools (Pingdom, UptimeRobot, Prometheus Blackbox Exporter) all do fundamentally what a `curl -w` one-liner does.

**Prerequisites:** curl installed; a target URL.

**Commands:**
```bash
curl -s -o /dev/null -w "HTTP:%{http_code} TIME:%{time_total}s\n" \
  --connect-timeout 5 --max-time 10 https://example.com
```

**Expected Output:** `HTTP:200 TIME:0.184s`

**Verification:** Status is `200` and time is within your SLO (e.g., < 1s).

**Troubleshooting:** `HTTP:000` means curl couldn't connect at all (DNS/TCP/TLS failure) — check with `-v`.

**Cleanup:** None (read-only check).

**Interview Questions:**
- Q: Why check both status code AND response time, not just "is it up"? A: A site can return 200 but be dangerously slow (a "gray failure") — capturing timing catches degradation before a full outage.
- Q: What does `HTTP_CODE 000` mean? A: curl never got an HTTP response at all — a connection-level failure, not an HTTP-level one.

---

## Lab 2: Downloading a Linux ISO Securely

**Objective:** Download a large distribution ISO reliably and verify it wasn't corrupted or tampered with.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|GET .iso| B[Distro Mirror Server]
    A -->|GET SHA256SUMS| B
    A --> C[sha256sum -c]
```

**Background:** ISO files are large (GBs) and downloaded over mirrors of varying reliability — checksum verification protects against both corruption and supply-chain tampering.

**Prerequisites:** curl, sha256sum, ~2-4GB free disk.

**Commands:**
```bash
curl -L --retry 3 -O https://releases.ubuntu.com/24.04/ubuntu-24.04-live-server-amd64.iso
curl -L -O https://releases.ubuntu.com/24.04/SHA256SUMS
sha256sum --ignore-missing -c SHA256SUMS
```

**Expected Output:** `ubuntu-24.04-live-server-amd64.iso: OK`

**Verification:** Checksum output says `OK`.

**Troubleshooting:** A `FAILED` checksum means re-download — do not use a corrupted/tampered ISO.

**Cleanup:** `rm ubuntu-24.04-live-server-amd64.iso SHA256SUMS`

**Interview Questions:**
- Q: Why verify checksums after download? A: To detect both accidental corruption and malicious tampering (supply-chain attacks on mirrors).
- Q: What curl flag helps if the mirror redirects to a CDN? A: `-L` to follow the redirect.

---

## Lab 3: Resuming Interrupted Downloads

**Objective:** Simulate and recover from an interrupted large download.

**Architecture:**
```mermaid
sequenceDiagram
    participant C as curl
    participant S as Server
    C->>S: GET file (Range: bytes=0-)
    S-->>C: Partial data... [interrupted]
    C->>S: GET file (Range: bytes=N-) via -C -
    S-->>C: Remaining bytes
```

**Background:** Resume support relies on the HTTP `Range` header and the server responding `206 Partial Content` — not all servers/CDNs support it.

**Prerequisites:** A large downloadable test file.

**Commands:**
```bash
# Start a download and interrupt it (Ctrl+C) partway through
curl -O https://example.com/large-file.bin
# ^C

# Resume from where it stopped
curl -C - -O https://example.com/large-file.bin
```

**Expected Output:** curl reports `** Resuming transfer from byte NNNN`.

**Verification:** Final file size matches the source's `Content-Length`.

**Troubleshooting:** If the server returns the full file again instead of resuming, it likely doesn't support Range requests (check for `Accept-Ranges: bytes` in response headers via `curl -I`).

**Cleanup:** `rm large-file.bin`

**Interview Questions:**
- Q: What HTTP header enables resumable downloads? A: `Range` (request) and `Accept-Ranges`/`Content-Range` (response), yielding a `206 Partial Content` status.

---

## Lab 4: Verifying Downloads with Checksums

**Objective:** Standalone deep-dive on checksum verification patterns for automation pipelines.

**Architecture:**
```mermaid
graph LR
    A[CI Pipeline] --> B[curl download artifact]
    B --> C[curl download .sha256]
    C --> D{Checksums Match?}
    D -->|Yes| E[Proceed to Deploy]
    D -->|No| F[Fail Pipeline]
```

**Background:** Any production pipeline that downloads a third-party binary (Terraform, kubectl, Helm) should verify it, since a compromised download is equivalent to running arbitrary attacker code.

**Prerequisites:** curl, sha256sum/shasum.

**Commands:**
```bash
CURL_VER="8.9.1"
curl -sL -o kubectl "https://dl.k8s.io/release/v1.30.0/bin/linux/amd64/kubectl"
curl -sL -o kubectl.sha256 "https://dl.k8s.io/release/v1.30.0/bin/linux/amd64/kubectl.sha256"
echo "$(cat kubectl.sha256)  kubectl" | sha256sum -c -
```

**Expected Output:** `kubectl: OK`

**Verification:** Exit code `0` from `sha256sum -c`.

**Troubleshooting:** Non-zero exit code → fail the pipeline immediately (`set -e` ensures this).

**Cleanup:** `rm kubectl kubectl.sha256`

**Interview Questions:**
- Q: Where should checksum verification live in a CI/CD pipeline? A: Immediately after every third-party binary download, before it's ever executed or added to an image layer.

---

## Lab 5: Testing Mirror Availability & Speed

**Objective:** Compare multiple mirrors of the same resource to pick the fastest/most reliable one.

**Architecture:**
```mermaid
graph LR
    A[curl -w loop] --> B[Mirror 1]
    A --> C[Mirror 2]
    A --> D[Mirror 3]
    A --> E[Pick fastest]
```

**Background:** Large organizations often maintain internal package mirrors; verifying mirror health/speed before pointing infrastructure at one avoids slow or broken builds.

**Prerequisites:** A list of mirror URLs for the same resource.

**Commands:**
```bash
for mirror in mirror1.example.com mirror2.example.com mirror3.example.com; do
  echo -n "$mirror: "
  curl -s -o /dev/null -w "%{http_code} %{time_total}s\n" \
    --connect-timeout 3 "https://$mirror/ubuntu/dists/noble/Release"
done
```

**Expected Output:** A line per mirror showing status code and response time.

**Verification:** Choose the mirror with `200` and lowest `time_total`.

**Troubleshooting:** A mirror timing out entirely likely indicates it's offline or geographically distant/overloaded.

**Cleanup:** None.

**Interview Questions:**
- Q: Why might a company run internal package mirrors instead of hitting public ones directly? A: Reliability, speed (geographic proximity), bandwidth cost control, and security (scanning/caching approved packages only).


---

## Lab 6: GitHub REST API — User & Repo Info

**Objective:** Query GitHub's REST API for user and repository metadata.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|GET /users/:name| B[api.github.com]
    A -->|GET /repos/:owner/:repo| B
```

**Background:** Nearly every CI/CD and automation platform integrates with GitHub's REST API for repo metadata, releases, issues, and PRs.

**Prerequisites:** None for public data; a Personal Access Token (PAT) for higher rate limits/private repos.

**Commands:**
```bash
curl -s https://api.github.com/users/octocat | jq '.name, .public_repos'
curl -s https://api.github.com/repos/octocat/Hello-World | jq '.stargazers_count, .language'
```

**Expected Output:** JSON fields for name, public repo count, stars, primary language.

**Verification:** Valid JSON returned with `200` status (`curl -I` to check).

**Troubleshooting:** `403` with message about rate limiting → see Lab 10.

**Cleanup:** None.

**Interview Questions:**
- Q: Do you need authentication to read public GitHub data via the API? A: No, but unauthenticated requests get a much lower rate limit (60/hour vs 5000/hour authenticated).

---

## Lab 7: GitHub Search API

**Objective:** Search repositories, code, or issues using GitHub's Search API.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|GET /search/repositories?q=...| B[api.github.com]
```

**Background:** The Search API powers "find all repos matching X" tooling — useful for security scanning (finding exposed secrets patterns) or dependency auditing across an org.

**Prerequisites:** PAT recommended (search endpoints have tighter unauthenticated limits).

**Commands:**
```bash
curl -s -H "Authorization: Bearer $GITHUB_TOKEN" \
  "https://api.github.com/search/repositories?q=kubernetes+language:go&sort=stars&order=desc" \
  | jq '.items[0:3] | .[] | {name: .full_name, stars: .stargazers_count}'
```

**Expected Output:** Top 3 matching repos with name and star count.

**Verification:** `total_count` field in the response is > 0.

**Troubleshooting:** `422 Unprocessable Entity` usually means invalid search query syntax.

**Cleanup:** None.

**Interview Questions:**
- Q: Why does the Search API have stricter rate limits than other GitHub endpoints? A: Search is computationally expensive server-side, so GitHub throttles it more aggressively (30 requests/min authenticated) to protect shared infrastructure.

---

## Lab 8: GitHub Releases API — Download Assets

**Objective:** Programmatically find and download the latest release binary of a project (a very common CI/CD pattern).

**Architecture:**
```mermaid
sequenceDiagram
    participant C as curl
    participant G as api.github.com
    C->>G: GET /repos/:owner/:repo/releases/latest
    G-->>C: JSON with asset download URLs
    C->>G: GET asset browser_download_url
    G-->>C: Binary file
```

**Background:** This is exactly how many install scripts (`get-helm.sh`, `install-argocd.sh`) fetch the correct binary automatically.

**Prerequisites:** curl, jq.

**Commands:**
```bash
LATEST_URL=$(curl -s https://api.github.com/repos/cli/cli/releases/latest \
  | jq -r '.assets[] | select(.name | contains("linux_amd64.tar.gz")) | .browser_download_url')
curl -L -o gh-cli.tar.gz "$LATEST_URL"
```

**Expected Output:** Downloaded `gh-cli.tar.gz` matching the latest GitHub CLI release.

**Verification:** `tar -tzf gh-cli.tar.gz | head` lists file contents successfully.

**Troubleshooting:** Empty `$LATEST_URL` means the asset-name filter didn't match — inspect the full JSON with `jq '.assets[].name'`.

**Cleanup:** `rm gh-cli.tar.gz`

**Interview Questions:**
- Q: How would you always fetch the "latest" release without hardcoding a version number? A: Use the `/releases/latest` endpoint instead of a specific tag, and parse the asset list dynamically with `jq`.

---

## Lab 9: GitHub Repository API — Branches & Commits

**Objective:** Inspect repository branches and recent commit history via API — useful for auditing deployment sources.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|GET /repos/:o/:r/branches| B[api.github.com]
    A -->|GET /repos/:o/:r/commits| B
```

**Prerequisites:** PAT recommended for private repos.

**Commands:**
```bash
curl -s https://api.github.com/repos/kubernetes/kubernetes/branches | jq '.[].name' | head -5
curl -s "https://api.github.com/repos/kubernetes/kubernetes/commits?sha=master&per_page=3" \
  | jq '.[] | {sha: .sha[0:7], message: .commit.message | split("\n")[0]}'
```

**Expected Output:** A list of branch names, and 3 recent commits with short SHA and first line of message.

**Verification:** Non-empty JSON array returned.

**Troubleshooting:** Large repos may paginate — use `?per_page=` and `?page=` or follow the `Link` header for pagination.

**Cleanup:** None.

**Interview Questions:**
- Q: How does GitHub's API handle pagination? A: Via a `Link` response header containing `rel="next"`, `rel="last"` URLs — clients should follow these rather than guessing page numbers.

---

## Lab 10: GitHub Authentication & Rate Limits

**Objective:** Authenticate requests with a Personal Access Token and monitor rate-limit consumption.

**Architecture:**
```mermaid
graph LR
    A[curl + PAT] -->|Authorization: Bearer PAT| B[api.github.com]
    B -->|X-RateLimit-* headers| A
```

**Background:** Every automation integrating with GitHub (CI bots, ChatOps, release automation) must handle authentication and rate limits gracefully to avoid silent failures during high-traffic periods.

**Prerequisites:** A GitHub Personal Access Token (fine-grained, least-privilege scopes).

**Commands:**
```bash
curl -s -H "Authorization: Bearer $GITHUB_TOKEN" \
  -I https://api.github.com/user | grep -i "x-ratelimit"

# Check rate limit status directly
curl -s -H "Authorization: Bearer $GITHUB_TOKEN" \
  https://api.github.com/rate_limit | jq '.rate'
```

**Expected Output:**
```json
{"limit": 5000, "remaining": 4987, "reset": 1753500000}
```

**Verification:** `remaining` is a sane number reflecting recent usage.

**Troubleshooting:** `403` with `X-RateLimit-Remaining: 0` → back off until the Unix timestamp in `X-RateLimit-Reset`.

**Cleanup:** None (rotate/revoke the token after lab if it was created solely for this exercise).

**Interview Questions:**
- Q: How should a script behave when it hits a GitHub 403 rate-limit response? A: Read `X-RateLimit-Reset`, sleep until that time (or back off exponentially), and retry — never hot-loop retrying immediately.
- Q: Why prefer fine-grained PATs over classic tokens? A: Least-privilege scoping — a leaked fine-grained token exposes far less than a classic token with broad `repo` scope.


---

## Lab 11: Docker Hub API

**Objective:** Query Docker Hub for image tags and metadata without pulling the image.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|GET /v2/repositories/:ns/:image/tags| B[hub.docker.com]
```

**Background:** Before deploying, engineers often need to confirm which tags exist for a base image (e.g., checking if `nginx:1.27-alpine` actually exists) without pulling gigabytes of data.

**Prerequisites:** None for public images.

**Commands:**
```bash
curl -s "https://hub.docker.com/v2/repositories/library/nginx/tags/?page_size=5" \
  | jq '.results[] | {name: .name, size_mb: (.full_size/1048576 | floor)}'
```

**Expected Output:** A list of the 5 most recent nginx tags with approximate size in MB.

**Verification:** Non-empty `results` array.

**Troubleshooting:** `404` means the namespace/image name is wrong (remember official images live under `library/`).

**Cleanup:** None.

**Interview Questions:**
- Q: Why check tags via API instead of `docker pull` blindly? A: Avoids wasting bandwidth/time pulling a possibly-wrong or huge image just to discover it doesn't exist or isn't the version you need.

---

## Lab 12: Docker Registry API v2 — Auth & Manifests

**Objective:** Understand the Docker Registry v2 token-auth flow and fetch an image manifest directly.

**Architecture:**
```mermaid
sequenceDiagram
    participant C as curl
    participant R as Registry (registry-1.docker.io)
    participant A as Auth Server (auth.docker.io)
    C->>R: GET /v2/library/nginx/manifests/latest (no token)
    R-->>C: 401 + WWW-Authenticate header (realm, service, scope)
    C->>A: GET token using realm/service/scope from header
    A-->>C: Bearer token
    C->>R: GET manifest again, with Bearer token
    R-->>C: Manifest JSON (layers, digest, config)
```

**Background:** Docker registries use a **two-step auth dance**: an anonymous request first, then the registry tells you exactly which auth server/scope to request a token from. This is a favorite "explain this flow" interview topic.

**Prerequisites:** curl, jq.

**Commands:**
```bash
# Step 1: request token for anonymous pull access
TOKEN=$(curl -s "https://auth.docker.io/token?service=registry.docker.io&scope=repository:library/nginx:pull" \
  | jq -r .token)

# Step 2: fetch the image manifest using the token
curl -s -H "Authorization: Bearer $TOKEN" \
  -H "Accept: application/vnd.docker.distribution.manifest.v2+json" \
  "https://registry-1.docker.io/v2/library/nginx/manifests/latest" | jq '.config, .layers[0]'
```

**Expected Output:** JSON showing the config digest and first layer digest/size.

**Verification:** Response contains `schemaVersion` and `layers` fields.

**Troubleshooting:** `401 Unauthorized` on the manifest request usually means the `scope` in the token request didn't match the repository/action being requested.

**Cleanup:** None.

**Interview Questions:**
- Q: Why does the Docker Registry API return a 401 on the very first request even for public images? A: The registry protocol always requires the client to obtain a scoped bearer token first — even "anonymous" access goes through this token exchange, just without needing real credentials.


---

## Lab 13: Kubernetes API Server — Direct REST Access

**Objective:** Talk to the Kubernetes API server directly with curl, bypassing `kubectl`, to understand what `kubectl` is really doing underneath.

**Architecture:**
```mermaid
graph LR
    A[curl + ServiceAccount Token] -->|HTTPS + Bearer Token| B[kube-apiserver]
    B --> C[etcd]
```

**Background:** `kubectl` is, at its core, a curl-like HTTP client talking to the Kubernetes API server's REST API over HTTPS with a Bearer token or client cert. Understanding this demystifies Kubernetes entirely.

**Prerequisites:** Access to a cluster (kind/minikube/real cluster), `kubectl` configured.

**Commands:**
```bash
# Let kubectl proxy handle auth/TLS for you (easiest way to learn the raw API)
kubectl proxy --port=8080 &
curl -s http://localhost:8080/api/v1/namespaces/default/pods | jq '.items[].metadata.name'

# The "hard way" — direct HTTPS with a token (as kubectl does internally)
APISERVER=$(kubectl config view --minify -o jsonpath='{.clusters[0].cluster.server}')
TOKEN=$(kubectl create token default)
curl -s --cacert /var/run/secrets/kubernetes.io/serviceaccount/ca.crt \
  -H "Authorization: Bearer $TOKEN" \
  "$APISERVER/api/v1/namespaces/default/pods" | jq '.items[].metadata.name'
```

**Expected Output:** A JSON list of pod names in the `default` namespace.

**Verification:** HTTP 200 and valid JSON with a `.items` array.

**Troubleshooting:** `403 Forbidden` → RBAC issue, the token's ServiceAccount lacks `list pods` permission in that namespace.

**Cleanup:** `kill %1` to stop `kubectl proxy`.

**Interview Questions:**
- Q: What is `kubectl` actually doing under the hood? A: Making authenticated HTTPS REST calls to the Kubernetes API server — exactly what curl can do manually.
- Q: What secures API server access? A: TLS (server identity) + Bearer tokens/client certs (client identity) + RBAC (authorization).

---

## Lab 14: Kubernetes Pods, Deployments, Services via API

**Objective:** Create and inspect core Kubernetes objects using raw REST calls.

**Architecture:**
```mermaid
graph TD
    A[curl] -->|POST /apis/apps/v1/.../deployments| B[API Server]
    B --> C[Deployment Controller]
    C --> D[ReplicaSet]
    D --> E[Pods]
    A -->|GET /api/v1/.../services| B
```

**Prerequisites:** `kubectl proxy` running (see Lab 13).

**Commands:**
```bash
# List deployments
curl -s http://localhost:8080/apis/apps/v1/namespaces/default/deployments | jq '.items[].metadata.name'

# Get a specific pod's status
curl -s http://localhost:8080/api/v1/namespaces/default/pods/my-app-pod | jq '.status.phase'

# List services and their ClusterIPs
curl -s http://localhost:8080/api/v1/namespaces/default/services | jq '.items[] | {name: .metadata.name, clusterIP: .spec.clusterIP}'
```

**Expected Output:** Deployment names, pod phase (`Running`, `Pending`, etc.), and service ClusterIPs.

**Verification:** Pod `status.phase` reads `Running` for healthy workloads.

**Troubleshooting:** `Pending` phase → check `status.conditions` in the same JSON for scheduling failures (e.g., insufficient resources).

**Cleanup:** N/A (read-only in this lab).

**Interview Questions:**
- Q: What's the object hierarchy behind a running application? A: Deployment → ReplicaSet → Pod(s), with a Service providing a stable network identity in front of the pods.

---

## Lab 15: Kubernetes ConfigMaps & Secrets via API

**Objective:** Read (and understand the encoding of) ConfigMaps and Secrets via the raw API.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|GET /api/v1/.../configmaps| B[API Server]
    A -->|GET /api/v1/.../secrets| B
    B --> C[etcd: Secrets stored Base64, not encrypted by default!]
```

**Prerequisites:** `kubectl proxy` running.

**Commands:**
```bash
curl -s http://localhost:8080/api/v1/namespaces/default/configmaps/app-config | jq '.data'

curl -s http://localhost:8080/api/v1/namespaces/default/secrets/db-credentials \
  | jq -r '.data.password' | base64 -d
```

**Expected Output:** ConfigMap key-value data; decoded secret value in plaintext.

**Verification:** Decoded output matches the expected credential format.

**Troubleshooting:** If `.data` is `null`, the object may store data under `.stringData` instead (only on write, never on read from the API — `stringData` is write-only convenience).

**Cleanup:** N/A.

> ⚠️ **SECURITY** — Kubernetes Secrets are **Base64-encoded, not encrypted**, by default in etcd. Anyone with API read access to a Secret (or etcd access) can trivially decode it. Enable **encryption at rest** and use tools like Vault, Sealed Secrets, or SOPS for real protection.

**Interview Questions:**
- Q: "Are Kubernetes Secrets secure by default?" → No — they're only Base64-encoded (obfuscation, not encryption) unless encryption-at-rest is explicitly configured, and RBAC must strictly limit who can `get`/`list` them.

---

## Lab 16: Kubernetes Readiness & Liveness Probes

**Objective:** Understand and manually replicate what kubelet does when running HTTP-based probes.

**Architecture:**
```mermaid
sequenceDiagram
    participant K as kubelet
    participant P as Pod Container

    loop Every periodSeconds
        K->>P: GET /healthz (liveness probe)
        alt Success (2xx-3xx)
            P-->>K: 200 OK
        else Failure (threshold exceeded)
            K->>P: Restart container
        end
        K->>P: GET /ready (readiness probe)
        alt Not Ready
            K->>K: Remove pod from Service endpoints
        end
    end
```

**Background:** kubelet's HTTP probes are, mechanically, exactly what curl does — a periodic GET request checked against a status code range.

**Prerequisites:** A pod exposing `/healthz` and `/ready` endpoints; `kubectl port-forward` or `proxy`.

**Commands:**
```bash
# Manually simulate the liveness probe
curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8081/healthz

# Manually simulate the readiness probe
curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8081/ready
```

**Expected Output:** `200` for both when healthy.

**Verification:** Cross-check with `kubectl describe pod` — `Liveness`/`Readiness` sections show the same probe config you just replicated manually.

**Troubleshooting:** If curl gets `200` but Kubernetes still shows the pod as `NotReady`, check probe `initialDelaySeconds`/`periodSeconds`/`failureThreshold` timing config — the app may be slower to warm up than the probe allows.

**Cleanup:** N/A.

**Interview Questions:**
- Q: Difference between readiness and liveness probes? A: **Liveness** failing → kubelet restarts the container (assumes it's deadlocked/broken). **Readiness** failing → pod is pulled from Service load-balancing (assumes it's temporarily not ready, e.g., still warming a cache), but **not** restarted.

---

## Lab 17: Kubernetes Port-Forwarding & Dashboard Access

**Objective:** Use `kubectl port-forward` alongside curl to reach cluster-internal services from your local machine, including the Kubernetes Dashboard.

**Architecture:**
```mermaid
graph LR
    A[curl on localhost] -->|localhost:8443| B[kubectl port-forward process]
    B -->|tunneled via API server| C[Dashboard Pod in-cluster]
```

**Prerequisites:** `kubectl`, Dashboard deployed in-cluster.

**Commands:**
```bash
kubectl -n kubernetes-dashboard port-forward svc/kubernetes-dashboard 8443:443 &
curl -k -s -o /dev/null -w "%{http_code}\n" https://localhost:8443/
```

**Expected Output:** `200` (or `302` redirecting to login).

**Verification:** Status code confirms the Dashboard service is reachable through the tunnel.

**Troubleshooting:** Connection refused → the port-forward process may have died; check `jobs` and restart it.

**Cleanup:** `kill %1`

> 📝 **NOTE** — `-k` is used here only because the Dashboard's local port-forward often presents a cert not matching `localhost` — acceptable for a local debugging tunnel, never for a real production endpoint.

**Interview Questions:**
- Q: How does `kubectl port-forward` differ from a NodePort or Ingress? A: Port-forward creates a temporary, local-only tunnel through the API server for debugging — it's not a persistent, cluster-wide routing mechanism like NodePort/Ingress/LoadBalancer.

---

## Lab 18: Kubernetes Ingress Testing & Troubleshooting

**Objective:** Verify an Ingress resource is correctly routing external traffic to the right service.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|Host: app.example.com| B[Ingress Controller e.g. NGINX]
    B -->|routes by Host+Path rules| C[Service]
    C --> D[Pods]
```

**Prerequisites:** An Ingress resource configured, Ingress controller's external IP/hostname.

**Commands:**
```bash
# Test using the correct Host header even if DNS isn't set up yet, via --resolve
curl --resolve app.example.com:443:$INGRESS_IP https://app.example.com/ -v

# Confirm path-based routing
curl -H "Host: app.example.com" http://$INGRESS_IP/api/v1/status
```

**Expected Output:** The expected application response, proving the Ingress → Service → Pod chain works end-to-end.

**Verification:** Response body/headers match the target application, not a default backend/404 page.

**Troubleshooting:**
- `404` from the Ingress controller's *default backend* → Host/path rule doesn't match what curl sent; double-check exact `Host` header and Ingress `rules`.
- TLS errors → check the Ingress's referenced TLS Secret and certificate validity.
- Connection refused → Ingress controller pod may not be running, or the LoadBalancer/NodePort isn't reachable.

**Cleanup:** N/A.

**Interview Questions:**
- Q: A curl request to your Ingress IP returns a generic 404 "default backend" page — what's wrong? A: The `Host` header (or path) curl sent doesn't match any rule defined in the Ingress resource, so traffic falls through to the controller's default backend instead of your service.


---

## Lab 19: Jenkins — Trigger Build & Check Status

**Objective:** Remotely trigger a Jenkins job and poll its build status via API.

**Architecture:**
```mermaid
sequenceDiagram
    participant C as curl
    participant J as Jenkins
    C->>J: POST /job/:name/build (with API token)
    J-->>C: 201 Created + Location header (queue item)
    C->>J: GET queue item URL
    J-->>C: executable.number (build number) once scheduled
    C->>J: GET /job/:name/:number/api/json
    J-->>C: {"result": "SUCCESS"/"FAILURE"/null (still running)}
```

**Background:** Nearly every custom deployment dashboard or ChatOps bot triggers Jenkins this way instead of using Jenkins' own UI.

**Prerequisites:** Jenkins URL, username, API token (Jenkins → User → Configure → API Token).

**Commands:**
```bash
curl -s -X POST "https://jenkins.example.com/job/deploy-app/build" \
  --user "ashu:$JENKINS_TOKEN" -D - -o /dev/null | grep -i location

# Poll the resulting build's status
curl -s --user "ashu:$JENKINS_TOKEN" \
  "https://jenkins.example.com/job/deploy-app/lastBuild/api/json" | jq '.result, .building'
```

**Expected Output:** `Location:` header pointing to a queue item; later, `"result": "SUCCESS"` and `"building": false`.

**Troubleshooting:** `403` → CSRF crumb required (Jenkins security setting); fetch a crumb first via `/crumbIssuer/api/json` and include it as a header.

**Cleanup:** N/A.

**Interview Questions:**
- Q: Why does triggering a build return a "queue item" instead of a build number immediately? A: Jenkins queues the build request first (it may wait for an executor to free up) — the actual build number is only assigned once it starts executing.

---

## Lab 20: Jenkins — Download Artifacts with Token Auth

**Objective:** Download a build artifact produced by a completed Jenkins job.

**Architecture:**
```mermaid
graph LR
    A[curl + API Token] -->|GET .../lastSuccessfulBuild/artifact/path| B[Jenkins]
```

**Prerequisites:** Completed build with archived artifacts.

**Commands:**
```bash
curl -s --user "ashu:$JENKINS_TOKEN" \
  -O "https://jenkins.example.com/job/deploy-app/lastSuccessfulBuild/artifact/build/app.tar.gz"
```

**Expected Output:** `app.tar.gz` downloaded to the current directory.

**Verification:** `tar -tzf app.tar.gz` lists expected contents.

**Troubleshooting:** `404` → artifact path is wrong, or artifact retention/archiving is disabled for that job.

**Cleanup:** `rm app.tar.gz`

**Interview Questions:**
- Q: Why use an API token instead of a real password for Jenkins automation? A: Tokens can be scoped/revoked independently of the account password, and don't expose the actual login credential to scripts/CI systems.

---

## Lab 21: Prometheus — Health, Targets & Query API

**Objective:** Check Prometheus's own health, confirm scrape targets are healthy, and run a PromQL query via the HTTP API.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|GET /-/healthy| B[Prometheus]
    A -->|GET /api/v1/targets| B
    A -->|GET /api/v1/query?query=...| B
```

**Prerequisites:** Prometheus reachable (port-forward if in Kubernetes).

**Commands:**
```bash
curl -s http://localhost:9090/-/healthy

curl -s http://localhost:9090/api/v1/targets | jq '.data.activeTargets[] | {job: .labels.job, health: .health}'

curl -s --data-urlencode 'query=up' http://localhost:9090/api/v1/query | jq '.data.result[] | {instance: .metric.instance, value: .value[1]}'
```

**Expected Output:** `Prometheus Server is Healthy.`; a list of targets with `health: "up"`; query results showing `1` (up) or `0` (down) per instance.

**Troubleshooting:** A target showing `health: "down"` → check `lastError` field in the same JSON for the scrape failure reason (often a connection refused or TLS error to the exporter).

**Cleanup:** N/A.

**Interview Questions:**
- Q: How would you check if a specific exporter is being scraped successfully, without opening the Prometheus UI? A: `curl http://prometheus:9090/api/v1/targets`, filtered/parsed with `jq`, checking the `health` field for that job.

---

## Lab 22: Grafana — Health, Dashboard & Datasource API

**Objective:** Verify Grafana's health and inspect dashboards/datasources programmatically — useful for GitOps-managed Grafana configs.

**Architecture:**
```mermaid
graph LR
    A[curl + API Key] -->|GET /api/health| B[Grafana]
    A -->|GET /api/search| B
    A -->|GET /api/datasources| B
```

**Prerequisites:** Grafana API key or service account token.

**Commands:**
```bash
curl -s http://localhost:3000/api/health

curl -s -H "Authorization: Bearer $GRAFANA_TOKEN" http://localhost:3000/api/search?query=&type=dash-db | jq '.[].title'

curl -s -H "Authorization: Bearer $GRAFANA_TOKEN" http://localhost:3000/api/datasources | jq '.[] | {name: .name, type: .type, url: .url}'
```

**Expected Output:** `{"database":"ok","version":"..."}`; list of dashboard titles; list of configured datasources.

**Troubleshooting:** `401` → API key expired or lacks the `Viewer`/`Admin` role needed for that endpoint.

**Cleanup:** N/A.

**Interview Questions:**
- Q: Why automate Grafana dashboard/datasource checks via API instead of manual UI review? A: To enable GitOps-style drift detection — comparing what's actually deployed against version-controlled dashboard JSON, catching manual out-of-band changes.

---

## Lab 23: NGINX — SSL, Redirects, Headers, Health Endpoint

**Objective:** Validate an NGINX-fronted service's TLS config, redirect behavior, security headers, and health endpoint.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|HTTP :80| B[NGINX]
    B -->|301 redirect| C[HTTPS :443]
    A -->|HTTPS :443| B
    B --> D[Upstream App]
```

**Prerequisites:** An NGINX-fronted domain.

**Commands:**
```bash
# Confirm HTTP -> HTTPS redirect
curl -sI http://example.com | grep -i "location\|HTTP/"

# Check TLS handshake and cert details
curl -v https://example.com 2>&1 | grep -i "SSL connection\|subject"

# Check security headers
curl -sI https://example.com | grep -iE "strict-transport-security|x-frame-options"

# Check a health endpoint NGINX proxies to
curl -s https://example.com/healthz
```

**Expected Output:** `301`/`308` redirect to `https://`; TLS 1.2/1.3 negotiated; HSTS header present; `OK` from health endpoint.

**Troubleshooting:** Missing HSTS header → add `add_header Strict-Transport-Security` in NGINX config. Redirect loop → check for conflicting redirect rules between NGINX and the app itself.

**Cleanup:** N/A.

**Interview Questions:**
- Q: How do you confirm from the command line that HTTP is properly being redirected to HTTPS? A: `curl -sI http://domain` and check for a `3xx` status with a `Location: https://...` header.

---

## Lab 24: Apache — Methods, Headers, Redirects

**Objective:** Audit which HTTP methods an Apache server allows and confirm header/redirect behavior.

**Architecture:**
```mermaid
graph LR
    A[curl -X OPTIONS] --> B[Apache httpd]
    B -->|Allow: header| A
```

**Prerequisites:** An Apache-served endpoint.

**Commands:**
```bash
curl -X OPTIONS -i https://legacy.example.com/api/resource | grep -i "allow"

curl -sI https://legacy.example.com/ | grep -i "server\|x-powered-by"

curl -sI https://legacy.example.com/old-page | grep -i "location"
```

**Expected Output:** `Allow: GET, POST, HEAD, OPTIONS`; a `Server: Apache/2.4.x` header; redirect `Location` for moved pages.

**Troubleshooting:** If `TRACE` shows up in `Allow:`, that's a security finding — the TRACE method has historically enabled cross-site tracing (XST) attacks and should be disabled.

**Cleanup:** N/A.

**Interview Questions:**
- Q: Why might a security audit flag a server that allows the TRACE method? A: TRACE can be abused (Cross-Site Tracing) to read HTTP headers including cookies, even when `HttpOnly` is set in some legacy browser scenarios — best practice is disabling TRACE entirely.


---

## Lab 25: AWS EC2 Instance Metadata Service (IMDSv2) — Safely

**Objective:** Fetch instance metadata correctly and securely using IMDSv2 (token-based), understanding why IMDSv1 is dangerous.

**Architecture:**
```mermaid
sequenceDiagram
    participant C as curl (on the EC2 instance)
    participant M as Metadata Service (169.254.169.254)

    C->>M: PUT /latest/api/token (with TTL header)
    M-->>C: Session Token
    C->>M: GET /latest/meta-data/... (with token header)
    M-->>C: Instance metadata (role creds, instance-id, etc.)
```

**Background:** The Instance Metadata Service lets an EC2 instance query its own configuration and (critically) fetch **temporary IAM role credentials**. **IMDSv1** allowed this via plain GET requests with no token — which made it a favorite target for **SSRF (Server-Side Request Forgery)** attacks, where a vulnerable web app could be tricked into fetching metadata on an attacker's behalf and leaking IAM credentials. **IMDSv2** fixes this by requiring a session token obtained via a `PUT` request first, which most SSRF vulnerabilities can't replicate (since they typically can't set custom methods/headers).

**Prerequisites:** Must be run from *inside* an EC2 instance (169.254.169.254 is a link-local address, unreachable from outside).

**Commands:**
```bash
# Step 1: Get a session token (IMDSv2 requirement)
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

# Step 2: Use the token to fetch metadata
curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id

curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/iam/security-credentials/
```

**Expected Output:** Instance ID string (e.g., `i-0abcd1234ef567890`); the name of the attached IAM role.

**Verification:** A `200` response requiring the token header proves IMDSv2 is enforced (a plain GET without the token, if IMDSv1 is disabled at the instance level, should fail).

**Troubleshooting:** `401 Unauthorized` on the metadata GET → missing/expired token header. Connection refused entirely → not running on an actual EC2 instance, or IMDS disabled via instance metadata options.

**Cleanup:** N/A (read-only).

> ⚠️ **SECURITY** — Enforce IMDSv2-only (`HttpTokens: required` in instance metadata options) on every EC2 instance in your fleet. This single setting closes an entire well-known class of SSRF-to-credential-theft attacks (the kind used in several major real-world cloud breaches).

**Interview Questions:**
- Q: Why is IMDSv2 more secure than IMDSv1? A: It requires a `PUT` request with a custom header to obtain a session token before any metadata GET succeeds — most SSRF vulnerabilities can only force simple GET requests, so they can't complete the token step, blocking the attack.
- Q: What sits at `169.254.169.254`? A: The link-local Instance Metadata Service, providing instance identity info and temporary IAM role credentials.

---

## Lab 26: AWS S3 REST API & Pre-Signed URLs

**Objective:** Interact with S3 directly via its REST API using a pre-signed URL — no AWS SDK required.

**Architecture:**
```mermaid
graph LR
    A[App/SDK] -->|Generates| B[Pre-signed URL, time-limited]
    B --> C[curl on any machine]
    C -->|PUT/GET with pre-signed URL| D[S3 Bucket]
```

**Background:** A **pre-signed URL** embeds a temporary, cryptographically signed authorization directly in the URL's query string, letting any client (including plain curl, with zero AWS credentials configured) perform one specific action (GET/PUT) for a limited time window. This is how browsers/mobile apps upload directly to S3 without ever holding AWS credentials.

**Prerequisites:** A pre-signed URL (generated via AWS CLI/SDK: `aws s3 presign s3://bucket/key`).

**Commands:**
```bash
# Download via a pre-signed GET URL
curl -o downloaded-file.txt "https://mybucket.s3.amazonaws.com/path/file.txt?X-Amz-Algorithm=...&X-Amz-Signature=..."

# Upload via a pre-signed PUT URL
curl -X PUT --upload-file local-file.txt "https://mybucket.s3.amazonaws.com/path/file.txt?X-Amz-Algorithm=...&X-Amz-Signature=..."
```

**Expected Output:** Successful transfer with `200 OK`; no AWS credentials needed on the curl side at all.

**Verification:** `curl -I` on the object afterward (via a fresh pre-signed GET) confirms `Content-Length` matches the uploaded file.

**Troubleshooting:** `403 SignatureDoesNotMatch` → the URL was modified/truncated (e.g., shell word-splitting due to missing quotes) or has expired (`X-Amz-Expires` window passed.)

**Cleanup:** Delete the test object via the AWS CLI/console if it's not meant to persist.

> 📝 **NOTE (API Gateway & IAM concepts)** — **API Gateway** fronts Lambda/backend services the same way NGINX fronts a web app — curl hits the Gateway's HTTPS endpoint, which may require an API key (`x-api-key` header) or IAM Sigv4 signing. **IAM** governs *who* (users/roles) can generate presigned URLs or call Gateway endpoints in the first place — curl itself never touches IAM policy evaluation; it just carries whatever credentials/signatures were already generated.

**Interview Questions:**
- Q: Why are pre-signed URLs useful for file uploads from a browser/mobile client? A: They let the client upload directly to S3 without ever handling real AWS credentials, while still being tightly scoped (one object, one action, time-limited).
- Q: What happens if you use a pre-signed URL after its expiry window? A: S3 returns `403 Forbidden` with an `AccessDenied`/expired-request error.


---

## Lab 27: Terraform Registry API — Providers & Modules

**Objective:** Query the Terraform Registry directly to inspect available provider/module versions — useful for pinning and auditing dependencies.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|GET /v1/providers/:ns/:type/versions| B[registry.terraform.io]
    A -->|GET /v1/modules/:ns/:name/:provider/versions| B
```

**Prerequisites:** None (public registry).

**Commands:**
```bash
curl -s https://registry.terraform.io/v1/providers/hashicorp/aws/versions \
  | jq '.versions[-5:] | .[].version'

curl -s https://registry.terraform.io/v1/modules/terraform-aws-modules/vpc/aws/versions \
  | jq '.modules[0].versions[-3:] | .[].version'
```

**Expected Output:** Lists of the most recent provider/module version strings.

**Verification:** Version strings follow semver and match what's visible on the Registry website.

**Troubleshooting:** `404` → namespace/provider/module name typo (registry paths are case-sensitive and exact).

**Cleanup:** N/A.

**Interview Questions:**
- Q: Why would a platform team script Registry API checks into CI? A: To automatically flag when a pinned provider/module version is outdated or when a new version introduces a major (breaking) semver bump, before a `terraform init` surprises someone.

---

## Lab 28: Helm Chart Repository Testing

**Objective:** Verify a Helm chart repository's index is reachable and inspect available chart versions — without running `helm` itself.

**Architecture:**
```mermaid
graph LR
    A[curl] -->|GET /index.yaml| B[Helm Chart Repo e.g. charts.bitnami.com]
```

**Background:** A Helm repo is, under the hood, just a static `index.yaml` file plus `.tgz` chart packages served over plain HTTP(S) — `helm repo add`/`update` is really just curl-like fetching of this file.

**Prerequisites:** None.

**Commands:**
```bash
curl -s https://charts.bitnami.com/bitnami/index.yaml | grep -A2 "^  nginx:" | head -10

# Download a specific chart package directly
curl -O https://charts.bitnami.com/bitnami/nginx-15.14.0.tgz
```

**Expected Output:** YAML snippet listing nginx chart entries/versions; a downloaded `.tgz` chart package.

**Verification:** `tar -tzf nginx-15.14.0.tgz` lists `Chart.yaml`, `values.yaml`, `templates/`.

**Troubleshooting:** A stale `index.yaml` in your local Helm cache (`helm repo update` not run recently) is a very common cause of "chart version not found" errors — curl-ing the live index.yaml lets you compare against your local cache directly.

**Cleanup:** `rm nginx-15.14.0.tgz`

**Interview Questions:**
- Q: What is a Helm repository, mechanically? A: A plain static HTTP(S) directory containing an `index.yaml` manifest (listing chart versions and their download URLs) plus the actual `.tgz` chart archives — no special server-side logic required.

---

## Lab 29: ArgoCD — Login & Application Sync via API

**Objective:** Authenticate to ArgoCD's API and trigger an application sync programmatically — the foundation of ChatOps-driven GitOps.

**Architecture:**
```mermaid
sequenceDiagram
    participant C as curl
    participant A as ArgoCD API Server
    C->>A: POST /api/v1/session (username+password)
    A-->>C: JWT token
    C->>A: POST /api/v1/applications/:name/sync (Bearer JWT)
    A-->>C: Sync operation triggered
    C->>A: GET /api/v1/applications/:name
    A-->>C: {"status":{"sync":{"status":"Synced"},"health":{"status":"Healthy"}}}
```

**Prerequisites:** ArgoCD server URL, admin (or scoped) credentials.

**Commands:**
```bash
ARGOCD_TOKEN=$(curl -s -X POST https://argocd.example.com/api/v1/session \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"'"$ARGOCD_PASSWORD"'"}' | jq -r .token)

curl -s -X POST -H "Authorization: Bearer $ARGOCD_TOKEN" \
  https://argocd.example.com/api/v1/applications/my-app/sync

curl -s -H "Authorization: Bearer $ARGOCD_TOKEN" \
  https://argocd.example.com/api/v1/applications/my-app | jq '.status.sync.status, .status.health.status'
```

**Expected Output:** `"Synced"` and `"Healthy"`.

**Troubleshooting:** Status stuck at `"OutOfSync"` after triggering a sync → check `.status.conditions` in the same JSON for the specific reconciliation error (often a manifest validation failure).

**Cleanup:** N/A (sync operations are part of normal GitOps operation).

**Interview Questions:**
- Q: Why would a team script ArgoCD sync calls instead of clicking "Sync" in the UI? A: To integrate deployment triggers into ChatOps bots, release pipelines, or automated rollback logic — treating GitOps sync as a controllable API operation, not a manual click.

---

## Lab 30: SonarQube — Authentication & Project API

**Objective:** Authenticate to SonarQube and pull a project's quality gate status — a standard CI/CD gate check.

**Architecture:**
```mermaid
graph LR
    A[curl + Token] -->|GET /api/qualitygates/project_status| B[SonarQube Server]
```

**Prerequisites:** SonarQube user token (Account → Security → Generate Token).

**Commands:**
```bash
curl -s -u "$SONAR_TOKEN:" \
  "https://sonarqube.example.com/api/qualitygates/project_status?projectKey=my-app" \
  | jq '.projectStatus.status'
```

**Expected Output:** `"OK"` or `"ERROR"`.

**Verification:** Matches what's shown on the SonarQube UI's project dashboard.

**Troubleshooting:** `"ERROR"` → inspect `.projectStatus.conditions[]` in the same response for which specific metric (coverage, duplications, new bugs) failed the gate.

**Cleanup:** N/A.

> 📝 **NOTE** — SonarQube tokens are passed as the **username** in Basic Auth with an **empty password** (`-u "$TOKEN:"`) — a common point of confusion.

**Interview Questions:**
- Q: How would you fail a CI/CD pipeline if SonarQube's quality gate doesn't pass? A: Curl the `project_status` endpoint after analysis completes, parse `.projectStatus.status`, and `exit 1` the pipeline stage if it's not `"OK"`.

---

## Lab 31: Nexus Repository — Upload, Download & Auth

**Objective:** Upload and download an artifact from Nexus Repository Manager using Basic Auth.

**Architecture:**
```mermaid
graph LR
    A[curl -u user:pass] -->|PUT /repository/:repo/:path| B[Nexus]
    A -->|GET /repository/:repo/:path| B
```

**Prerequisites:** Nexus credentials with deploy permission on the target repository.

**Commands:**
```bash
# Upload (deploy) an artifact to a raw/hosted repository
curl -u "ashu:$NEXUS_PASSWORD" \
  --upload-file build-artifact.tar.gz \
  "https://nexus.example.com/repository/releases/com/example/app/1.2.0/app-1.2.0.tar.gz"

# Download it back
curl -u "ashu:$NEXUS_PASSWORD" -O \
  "https://nexus.example.com/repository/releases/com/example/app/1.2.0/app-1.2.0.tar.gz"
```

**Expected Output:** `201 Created` on upload; the file downloaded successfully on retrieval.

**Verification:** `curl -I` on the artifact URL returns `200` with matching `Content-Length`.

**Troubleshooting:** `401` → credentials wrong or lack deploy role. `400 Bad Request` on upload → the coordinates/path don't match the repository's format policy (e.g., uploading a non-Maven-format file to a strict Maven-hosted repo).

**Cleanup:** Delete the test artifact via Nexus UI/API if not meant to persist.

**Interview Questions:**
- Q: What's the difference between a "hosted," "proxy," and "group" repository in Nexus? A: **Hosted** stores your own artifacts; **proxy** caches an upstream remote repo (e.g., Maven Central); **group** is a single virtual URL that aggregates multiple repos (hosted+proxy) for simpler client configuration.

---

## Lab 32: HashiCorp Vault — Health, Auth & Secrets API

**Objective:** Check Vault's seal/health status, authenticate, and read a secret — all via raw REST calls.

**Architecture:**
```mermaid
sequenceDiagram
    participant C as curl
    participant V as Vault Server
    C->>V: GET /v1/sys/health
    V-->>C: {"sealed": false, "standby": false}
    C->>V: POST /v1/auth/approle/login (role_id + secret_id)
    V-->>C: client_token
    C->>V: GET /v1/secret/data/myapp (X-Vault-Token header)
    V-->>C: Secret data
```

**Prerequisites:** Vault reachable; an AppRole (or other auth method) configured.

**Commands:**
```bash
# Health check — a "sealed" vault cannot serve any secrets until unsealed
curl -s https://vault.example.com:8200/v1/sys/health | jq '.sealed, .standby'

# Authenticate via AppRole
VAULT_TOKEN=$(curl -s -X POST https://vault.example.com:8200/v1/auth/approle/login \
  -d '{"role_id":"'"$ROLE_ID"'","secret_id":"'"$SECRET_ID"'"}' | jq -r .auth.client_token)

# Read a secret using the resulting token
curl -s -H "X-Vault-Token: $VAULT_TOKEN" \
  https://vault.example.com:8200/v1/secret/data/myapp | jq '.data.data'
```

**Expected Output:** `false false` (unsealed, active); a valid token string; the actual secret key-value data.

**Troubleshooting:** `.sealed: true` → Vault must be unsealed by quorum of key holders before ANY secrets operation works — this is a common "Vault is down" false alarm that's actually "Vault restarted and is sealed."

**Cleanup:** Revoke the token if it was issued solely for this test: `curl -H "X-Vault-Token: $VAULT_TOKEN" -X POST https://vault.example.com:8200/v1/auth/token/revoke-self`.

> ⚠️ **SECURITY** — Never log or echo `$VAULT_TOKEN`/`$ROLE_ID`/`$SECRET_ID` in CI output. AppRole `secret_id` should itself be delivered via a secure, short-TTL mechanism, not hardcoded in pipeline YAML.

**Interview Questions:**
- Q: What does it mean for Vault to be "sealed," and why does it matter operationally? A: A sealed Vault has its storage encrypted and cannot decrypt/serve any secret until enough unseal keys (per Shamir's Secret Sharing threshold) are provided — a restart always re-seals Vault unless auto-unseal (e.g., via cloud KMS) is configured, which is why unexpected restarts can cause a full secrets outage.


---

# Part 10: Production Troubleshooting Playbook

Each scenario: **Symptoms → Root Cause → Investigation → curl Commands → Expected Output → Resolution → Prevention.**

## 10.1 HTTP 400 Bad Request

- **Symptoms:** API rejects the request immediately, often with a JSON error body describing a validation problem.
- **Root Cause:** Malformed syntax — broken JSON, missing required field, wrong data type.
- **Investigation:** Inspect exactly what was sent.
```bash
curl -v -X POST https://api.example.com/users -H "Content-Type: application/json" -d '{"name":}'
```
- **Expected Output:** `< HTTP/1.1 400 Bad Request` with a body like `{"error":"invalid JSON"}`.
- **Resolution:** Fix the payload; validate JSON locally first with `jq . payload.json` before sending.
- **Prevention:** Always validate/lint request bodies in CI before deploying scripts that send them.

## 10.2 HTTP 401 Unauthorized

- **Symptoms:** Every request fails, even ones that used to work.
- **Root Cause:** Missing, malformed, or expired credentials/token.
- **Investigation:**
```bash
curl -v -H "Authorization: Bearer $TOKEN" https://api.example.com/data
```
- **Expected Output:** `< HTTP/1.1 401 Unauthorized`, often with `WWW-Authenticate:` header hinting at the expected scheme.
- **Resolution:** Refresh/reissue the token; confirm it's being interpolated correctly into the header (a common bug: an empty `$TOKEN` variable silently sends `Authorization: Bearer `).
- **Prevention:** Add token-expiry monitoring/alerting; fail fast with a clear error if the token env var is unset (`"${TOKEN:?TOKEN not set}"`).

## 10.3 HTTP 403 Forbidden

- **Symptoms:** Authenticated, but a specific action/resource is denied.
- **Root Cause:** Insufficient permissions/RBAC/IAM policy, or a WAF/security rule blocking the request.
- **Investigation:**
```bash
curl -v -H "Authorization: Bearer $TOKEN" https://api.example.com/admin/users
```
- **Resolution:** Grant the correct role/scope to the identity; if a WAF is involved, check for blocked patterns (e.g., certain User-Agents or payload signatures).
- **Prevention:** Principle of least privilege with clear, documented role requirements per endpoint.

## 10.4 HTTP 404 Not Found

- **Symptoms:** A URL that "should" exist returns 404.
- **Root Cause:** Typo in path, resource actually deleted, or routing misconfiguration (e.g., Ingress path rule doesn't match).
- **Investigation:**
```bash
curl -v https://api.example.com/v1/usres/42   # typo: usres
```
- **Resolution:** Fix the path; check API documentation/OpenAPI spec for the exact route.
- **Prevention:** Centralize endpoint constants in code/config instead of hand-typing URLs repeatedly.

## 10.5 HTTP 405 Method Not Allowed

- **Symptoms:** Request reaches the server but is rejected specifically for its HTTP verb.
- **Root Cause:** Wrong method used (e.g., POST to a GET-only resource).
- **Investigation:**
```bash
curl -v -X POST https://api.example.com/v1/users/42
# Check the Allow: header in the 405 response for what IS supported
```
- **Resolution:** Use the correct method as indicated by the `Allow:` header.
- **Prevention:** Consult API docs/OpenAPI spec before scripting a call.

## 10.6 HTTP 408 Request Timeout

- **Symptoms:** Server closes the connection saying it waited too long for the request.
- **Root Cause:** Slow/stalled client, very slow network, or a load balancer's idle timeout misconfigured lower than the client's send rate.
- **Investigation:**
```bash
curl -v --max-time 5 https://api.example.com/slow-endpoint
```
- **Resolution:** Speed up the client-side request construction, or increase the server/load-balancer's request timeout if legitimately large uploads are involved.
- **Prevention:** Tune timeouts across the whole chain consistently (client, LB, app server).

## 10.7 HTTP 409 Conflict

- **Symptoms:** A write operation fails because the current state doesn't allow it.
- **Root Cause:** Optimistic concurrency conflict (someone else updated the resource first) or a duplicate-creation attempt.
- **Investigation:**
```bash
curl -v -X PUT https://api.example.com/v1/users/42 -H "If-Match: \"old-etag\"" -d '{...}'
```
- **Resolution:** Re-fetch the current resource/ETag, merge changes, retry.
- **Prevention:** Use `ETag`/`If-Match` conditional requests for safe concurrent updates.

## 10.8 HTTP 429 Too Many Requests

- **Symptoms:** Requests start failing under load or in tight loops.
- **Root Cause:** Client-side rate limiting exceeded.
- **Investigation:**
```bash
curl -v https://api.example.com/data | grep -i "retry-after\|x-ratelimit"
```
- **Resolution:** Back off using the `Retry-After` header value; implement exponential backoff with jitter.
- **Prevention:** Client-side rate limiting/throttling to stay under known API quotas; caching to reduce call volume.

## 10.9 HTTP 500 Internal Server Error

- **Symptoms:** Generic server-side failure, often with no useful detail in the body (by design, to avoid leaking internals).
- **Root Cause:** Unhandled exception in application code.
- **Investigation:**
```bash
curl -v -H "X-Request-Id: debug-trace-001" https://api.example.com/broken-endpoint
# Then correlate X-Request-Id in application/server logs
```
- **Resolution:** Fix the application bug; check application logs using the correlation ID.
- **Prevention:** Structured logging with request IDs; proper exception handling and input validation.

## 10.10 HTTP 502 Bad Gateway

- **Symptoms:** A reverse proxy/load balancer returns 502, but you never reach the actual application.
- **Root Cause:** Upstream (application) server crashed, isn't listening, or sent an invalid/malformed response the proxy couldn't parse.
- **Investigation:**
```bash
curl -v https://api.example.com/data
# Then bypass the proxy and hit the backend directly if possible
curl -v http://backend-internal:8080/data
```
- **Resolution:** Restart/fix the crashed backend; check backend logs for the actual crash reason.
- **Prevention:** Health checks + auto-restart policies on backend services; proper graceful shutdown handling.

## 10.11 HTTP 503 Service Unavailable

- **Symptoms:** Service is temporarily unable to handle any requests.
- **Root Cause:** No healthy backend instances (all failing readiness), overload, or planned maintenance mode.
- **Investigation:**
```bash
curl -v https://api.example.com/data
kubectl get pods -n myapp   # check if all pods are unready/crashlooping
```
- **Resolution:** Scale up capacity, fix the underlying crash-loop, or wait out planned maintenance.
- **Prevention:** Proper autoscaling, sufficient resource requests/limits, and readiness probes that accurately reflect true health.

## 10.12 HTTP 504 Gateway Timeout

- **Symptoms:** Proxy/load balancer gives up waiting for the backend.
- **Root Cause:** Backend is alive but too slow — often a slow database query or downstream dependency.
- **Investigation:**
```bash
curl -w "%{time_total}\n" -o /dev/null -s https://api.example.com/slow-report
```
- **Resolution:** Optimize the slow operation (query, downstream call); consider async processing for genuinely long operations instead of holding a connection open.
- **Prevention:** Set sane, tested timeouts at every hop; add caching for expensive read operations.

## 10.13 SSL Certificate Expired

- **Symptoms:** `curl: (60) SSL certificate problem: certificate has expired`.
- **Root Cause:** Certificate wasn't renewed before its expiry date.
- **Investigation:**
```bash
echo | openssl s_client -connect api.example.com:443 2>/dev/null | openssl x509 -noout -enddate
```
- **Resolution:** Renew and redeploy the certificate immediately (or trigger a cert-manager/Let's Encrypt renewal).
- **Prevention:** Automated renewal (cert-manager, acme.sh, Let's Encrypt) plus **expiry monitoring alerts** (e.g., alert 30/14/7 days before expiry) so renewal failures are caught before the cert actually expires.

## 10.14 Self-Signed Certificate Errors

- **Symptoms:** `curl: (60) SSL certificate problem: self signed certificate`.
- **Root Cause:** The certificate isn't signed by a CA in curl's trust store (expected for internal/dev environments).
- **Investigation:**
```bash
curl -v https://internal-dev.example.com 2>&1 | grep -i "self signed\|unable to get"
```
- **Resolution:** Add the internal CA to trust via `--cacert`, don't blanket-disable verification with `-k` in anything beyond throwaway local testing.
- **Prevention:** Distribute the internal CA bundle properly to all clients/CI runners that need to trust internal services.

## 10.15 DNS Resolution Failure

- **Symptoms:** `curl: (6) Could not resolve host: api.example.com`.
- **Root Cause:** Typo in hostname, DNS record doesn't exist, DNS server unreachable, or `/etc/resolv.conf` misconfigured.
- **Investigation:**
```bash
curl -v https://api.example.com
nslookup api.example.com
cat /etc/resolv.conf
```
- **Resolution:** Fix the hostname/DNS record, or point at a working resolver.
- **Prevention:** Monitor DNS record TTLs/health; use `--resolve` as a temporary workaround while DNS issues are fixed.

## 10.16 Connection Refused

- **Symptoms:** `curl: (7) Failed to connect to api.example.com port 443: Connection refused`.
- **Root Cause:** Nothing is listening on that port — service is down, wrong port, or a firewall actively rejecting (rather than silently dropping) the connection.
- **Investigation:**
```bash
curl -v https://api.example.com:443
nc -zv api.example.com 443
```
- **Resolution:** Start/restart the service; confirm the correct port; check firewall/security group rules.
- **Prevention:** Health checks and process supervisors (systemd, Kubernetes) that auto-restart crashed services.

## 10.17 Connection Timeout (Hanging)

- **Symptoms:** curl hangs indefinitely at `* Trying <IP>...` with no error.
- **Root Cause:** A firewall is silently **dropping** packets (as opposed to actively refusing) — very common with overly strict security groups/NACLs.
- **Investigation:**
```bash
curl -v --connect-timeout 5 https://api.example.com
```
- **Resolution:** Open the correct port in the security group/firewall/NACL between client and server.
- **Prevention:** Document required network paths/ports as part of architecture diagrams; test connectivity as part of infra provisioning (`terraform apply` + automated smoke test).

## 10.18 Redirect Loop

- **Symptoms:** `curl: (47) Maximum (50) redirects followed`.
- **Root Cause:** Two (or more) redirect rules pointing at each other — classic cause: app-level HTTPS redirect fighting with a load-balancer-level HTTPS redirect, each thinking the request is still on HTTP.
- **Investigation:**
```bash
curl -v -L --max-redirs 5 https://api.example.com
```
- **Resolution:** Ensure only ONE layer (usually the load balancer/ingress) handles the HTTP→HTTPS redirect; the app should trust `X-Forwarded-Proto` instead of redirecting again.
- **Prevention:** Document exactly which layer owns TLS-redirect responsibility in the architecture.

## 10.19 Proxy Failure

- **Symptoms:** Requests fail only through a specific network (corporate proxy), work fine elsewhere.
- **Root Cause:** Wrong proxy URL/port, missing proxy auth, or `NO_PROXY` misconfigured for internal hosts.
- **Investigation:**
```bash
curl -v -x http://proxy.corp.com:8080 https://api.example.com
echo $http_proxy $https_proxy $no_proxy
```
- **Resolution:** Fix proxy env vars/credentials; add internal hostnames to `NO_PROXY` if they shouldn't go through the proxy.
- **Prevention:** Centralize and document proxy configuration for all CI/CD runners and servers.

## 10.20 Kubernetes Ingress Failure

- Covered in full detail in **Lab 18**. Quick recap: check `Host` header match, TLS Secret validity, Ingress controller pod health, and backend Service/Pod readiness — in that order.

## 10.21 GitHub API Rate Limit Exceeded

- Covered in full detail in **Lab 10**. Quick recap: check `X-RateLimit-Remaining`/`X-RateLimit-Reset`, back off accordingly, and consider authenticating (or using a higher-tier token) to raise limits.

## 10.22 Docker Registry Authentication Failure

- Covered in full detail in **Lab 12**. Quick recap: the registry always 401s first and tells you the exact auth server/scope to request a token from — verify your token request's `scope` parameter matches the action (`pull`/`push`) and repository exactly.

## 10.23 Jenkins Authentication Failure

- **Symptoms:** `401` on API calls despite a correct-looking username/token.
- **Root Cause:** Using the account password instead of an API token, or a missing CSRF crumb on state-changing (POST) requests.
- **Investigation:**
```bash
curl -v --user "ashu:$JENKINS_TOKEN" https://jenkins.example.com/api/json
```
- **Resolution:** Generate a fresh API token (Jenkins → user → Configure); for POST requests, fetch and include a crumb:
```bash
CRUMB=$(curl -s --user "ashu:$JENKINS_TOKEN" \
  "https://jenkins.example.com/crumbIssuer/api/json" | jq -r '.crumb')
curl -X POST --user "ashu:$JENKINS_TOKEN" \
  -H "Jenkins-Crumb: $CRUMB" \
  "https://jenkins.example.com/job/deploy-app/build"
```
- **Prevention:** Store Jenkins tokens in a secrets manager with documented rotation; standardize the crumb-fetch step in all automation templates.


---

# Part 11: Cheat Sheets

## 11.1 curl Command Summary Cheat Sheet

```bash
curl URL                                  # Simple GET
curl -I URL                               # Headers only (HEAD)
curl -L URL                                # Follow redirects
curl -o file URL                           # Save with custom name
curl -O URL                                # Save with URL's filename
curl -C - -O URL                           # Resume download
curl -X POST -d 'data' URL                 # POST with body
curl -X POST -H "Content-Type: application/json" -d '{}' URL   # POST JSON
curl -F "file=@path" URL                   # Multipart file upload
curl -u user:pass URL                      # Basic auth
curl -H "Authorization: Bearer TOKEN" URL  # Bearer auth
curl -b cookies.txt URL                    # Send cookies
curl -c cookies.txt URL                    # Save cookies
curl -k URL                                # Skip TLS verify (danger!)
curl --cacert ca.pem URL                   # Custom CA trust
curl --cert c.pem --key k.pem URL          # Client cert (mTLS)
curl -v URL                                # Verbose
curl -s -o /dev/null -w "%{http_code}" URL # Status code only
curl --fail URL                            # Non-zero exit on HTTP error
curl --connect-timeout 5 --max-time 30 URL # Timeouts
curl --retry 3 --retry-delay 5 URL         # Retries
curl -x http://proxy:8080 URL              # Via proxy
curl --resolve host:port:IP URL            # Force DNS mapping
curl --compressed URL                      # Compressed transfer
```

## 11.2 HTTP Methods Cheat Sheet

| Method | Idempotent | Safe | Typical Use |
|---|---|---|---|
| GET | ✅ | ✅ | Read a resource |
| POST | ❌ | ❌ | Create / trigger action |
| PUT | ✅ | ❌ | Replace a resource |
| PATCH | ⚠️ usually not | ❌ | Partial update |
| DELETE | ✅ | ❌ | Remove a resource |
| HEAD | ✅ | ✅ | Check existence/metadata |
| OPTIONS | ✅ | ✅ | Discover allowed methods (CORS) |

## 11.3 Status Codes Cheat Sheet

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 200 OK | Success | 405 | Method Not Allowed |
| 201 Created | Resource created | 408 | Request Timeout |
| 204 No Content | Success, empty body | 409 | Conflict |
| 301/308 | Permanent redirect | 429 | Too Many Requests |
| 302/307 | Temporary redirect | 500 | Internal Server Error |
| 304 | Not Modified (cache) | 502 | Bad Gateway |
| 400 | Bad Request | 503 | Service Unavailable |
| 401 | Unauthorized | 504 | Gateway Timeout |
| 403 | Forbidden | 404 | Not Found |

## 11.4 Authentication Methods Cheat Sheet

| Method | curl Syntax |
|---|---|
| Basic Auth | `curl -u user:pass URL` |
| Bearer Token | `curl -H "Authorization: Bearer $TOKEN" URL` |
| API Key (header) | `curl -H "X-API-Key: $KEY" URL` |
| Cookie/Session | `curl -b cookies.txt URL` |
| Client Cert (mTLS) | `curl --cert c.pem --key k.pem URL` |
| .netrc | `curl --netrc URL` |

## 11.5 Header Cheat Sheet

| Header | Purpose |
|---|---|
| `Content-Type` | Format of body |
| `Authorization` | Credentials |
| `Accept` | Desired response format |
| `User-Agent` | Client identity |
| `Host` | Virtual host routing |
| `Set-Cookie` / `Cookie` | Session state |
| `Location` | Redirect target |
| `Retry-After` | Backoff hint after 429/503 |
| `X-RateLimit-*` | Rate-limit accounting |
| `ETag` / `If-Match` | Caching / optimistic concurrency |

## 11.6 TLS Cheat Sheet

| Task | Command |
|---|---|
| Force TLS 1.2 only | `curl --tlsv1.2 --tls-max 1.2 URL` |
| Show negotiated TLS version | `curl -v URL 2>&1 \| grep -i "ssl connection"` |
| Trust a custom CA | `curl --cacert ca.pem URL` |
| Skip verification (danger) | `curl -k URL` |
| Client cert auth (mTLS) | `curl --cert c.pem --key k.pem URL` |
| Check cert expiry (openssl) | `openssl s_client -connect host:443 \| openssl x509 -noout -dates` |

## 11.7 Debugging Options Cheat Sheet

| Goal | Command |
|---|---|
| Full conversation | `-v` |
| Byte-level trace | `--trace-ascii file.log` |
| Only response headers | `-I` or `-s -o /dev/null -D -` |
| Timing breakdown | `-w` with `%{time_*}` variables |
| Force specific IP | `--resolve host:port:IP` |

## 11.8 Downloads / Uploads Cheat Sheet

| Task | Command |
|---|---|
| Download, keep filename | `curl -O URL` |
| Download, custom name | `curl -o name URL` |
| Resume download | `curl -C - -O URL` |
| Upload raw file (PUT) | `curl -T file URL` |
| Upload multipart form | `curl -F "file=@path" URL` |
| Verify checksum | `sha256sum -c file.sha256` |

## 11.9 API Testing Cheat Sheet

```bash
# Status code only
curl -s -o /dev/null -w "%{http_code}" URL

# Full timing breakdown
curl -s -o /dev/null -w "dns:%{time_namelookup} connect:%{time_connect} tls:%{time_appconnect} total:%{time_total}\n" URL

# Pretty-print JSON response
curl -s URL | jq .

# Test with a JSON payload and show status + body
curl -s -w "\nStatus: %{http_code}\n" -X POST -H "Content-Type: application/json" -d '{"key":"value"}' URL
```


---

# Part 12: Mini Projects

Each project below is a real, runnable script built entirely on concepts from this handbook. Treat these as portfolio pieces — clone them into your `linux-for-devops` repo under a `projects/curl/` folder.

## Project 1: API Testing Toolkit

**Goal:** A reusable bash function library for smoke-testing any REST API (status, timing, JSON validation).

```bash
#!/usr/bin/env bash
set -euo pipefail

api_test() {
  local method=$1 url=$2 expected=$3
  local status
  status=$(curl -s -o /tmp/api_test_body -w "%{http_code}" \
    --connect-timeout 5 --max-time 15 -X "$method" "$url")
  if [[ "$status" == "$expected" ]]; then
    echo "PASS: $method $url -> $status"
  else
    echo "FAIL: $method $url -> got $status, expected $expected"
    cat /tmp/api_test_body
    return 1
  fi
}

api_test GET  "https://api.example.com/health" 200
api_test GET  "https://api.example.com/does-not-exist" 404
```

## Project 2: Website Monitoring Script

**Goal:** Cron-friendly uptime check with alerting hook.

```bash
#!/usr/bin/env bash
set -euo pipefail
URL="https://example.com"
STATUS=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 5 --max-time 10 "$URL" || echo "000")

if [[ "$STATUS" != "200" ]]; then
  echo "$(date -Iseconds) ALERT: $URL returned $STATUS" >> /var/log/site-monitor.log
  # curl -X POST -d "text=Site down: $STATUS" "$SLACK_WEBHOOK_URL"
fi
```

## Project 3: Kubernetes Health Checker

**Goal:** Loop through a list of services and confirm each health endpoint responds correctly.

```bash
#!/usr/bin/env bash
set -euo pipefail
SERVICES=("auth-service" "billing-service" "notification-service")

for svc in "${SERVICES[@]}"; do
  code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "http://$svc.default.svc.cluster.local/healthz")
  printf "%-25s %s\n" "$svc" "$code"
done
```

## Project 4: GitHub Release Downloader

**Goal:** Given an owner/repo and an asset name pattern, always fetch the latest matching release binary.

```bash
#!/usr/bin/env bash
set -euo pipefail
OWNER=$1 REPO=$2 PATTERN=$3

URL=$(curl -s "https://api.github.com/repos/$OWNER/$REPO/releases/latest" \
  | jq -r --arg p "$PATTERN" '.assets[] | select(.name | test($p)) | .browser_download_url')

[[ -z "$URL" ]] && { echo "No matching asset found"; exit 1; }
curl -L -O "$URL"
echo "Downloaded: $(basename "$URL")"
```

## Project 5: Docker Registry Inspector

**Goal:** Given an image name, fetch its manifest and print layer count/sizes without pulling it.

```bash
#!/usr/bin/env bash
set -euo pipefail
IMAGE=$1 TAG=${2:-latest}

TOKEN=$(curl -s "https://auth.docker.io/token?service=registry.docker.io&scope=repository:library/$IMAGE:pull" | jq -r .token)
curl -s -H "Authorization: Bearer $TOKEN" \
  -H "Accept: application/vnd.docker.distribution.manifest.v2+json" \
  "https://registry-1.docker.io/v2/library/$IMAGE/manifests/$TAG" \
  | jq '{layers: (.layers | length), total_mb: ([.layers[].size] | add / 1048576 | floor)}'
```

## Project 6: SSL Certificate Auditor

**Goal:** Check a list of domains for certificate expiry and alert if any are close to expiring.

```bash
#!/usr/bin/env bash
set -euo pipefail
DOMAINS=("example.com" "api.example.com")
WARN_DAYS=14

for d in "${DOMAINS[@]}"; do
  exp=$(echo | openssl s_client -servername "$d" -connect "$d:443" 2>/dev/null \
    | openssl x509 -noout -enddate | cut -d= -f2)
  exp_epoch=$(date -d "$exp" +%s)
  now_epoch=$(date +%s)
  days_left=$(( (exp_epoch - now_epoch) / 86400 ))
  status="OK"
  [[ $days_left -lt $WARN_DAYS ]] && status="WARNING"
  printf "%-25s expires in %-4s days [%s]\n" "$d" "$days_left" "$status"
done
```

## Project 7: API Load Verification Script

**Goal:** Fire N concurrent requests at an endpoint and summarize status codes/timing (a "poor engineer's load test").

```bash
#!/usr/bin/env bash
set -euo pipefail
URL=$1 CONCURRENCY=${2:-10}

seq 1 "$CONCURRENCY" | xargs -P "$CONCURRENCY" -I{} \
  curl -s -o /dev/null -w "%{http_code} %{time_total}\n" "$URL" \
  | awk '{count[$1]++; total+=$2} END {for (c in count) print c, count[c]; print "avg_time:", total/NR}'
```

> 📝 **NOTE** — For real load testing at scale, use purpose-built tools (`hey`, `k6`, `vegeta`, `ab`) — this project is a quick sanity check, not a replacement for proper load testing.

## Project 8: Automated Backup Downloader

**Goal:** Pull the latest nightly backup file from an internal artifact server, verifying checksum before use.

```bash
#!/usr/bin/env bash
set -euo pipefail
BASE_URL="https://backups.internal.example.com/nightly"
DATE=$(date +%Y-%m-%d)

curl -sS --retry 3 -o "backup-$DATE.tar.gz" "$BASE_URL/backup-$DATE.tar.gz"
curl -sS -o "backup-$DATE.sha256" "$BASE_URL/backup-$DATE.sha256"
sha256sum -c "backup-$DATE.sha256"
echo "Backup $DATE verified and ready."
```

## Project 9: Jenkins Build Monitor

**Goal:** Poll a Jenkins job until it finishes and report SUCCESS/FAILURE with total duration.

```bash
#!/usr/bin/env bash
set -euo pipefail
JOB_URL="https://jenkins.example.com/job/deploy-app/lastBuild/api/json"

while true; do
  data=$(curl -s --user "ashu:$JENKINS_TOKEN" "$JOB_URL")
  building=$(echo "$data" | jq -r '.building')
  [[ "$building" == "false" ]] && break
  echo "Still building... waiting 10s"
  sleep 10
done

result=$(echo "$data" | jq -r '.result')
duration=$(echo "$data" | jq -r '.duration')
echo "Build finished: $result (${duration}ms)"
[[ "$result" == "SUCCESS" ]] || exit 1
```

## Project 10: Production Health Dashboard (Text-Based)

**Goal:** A single script that checks multiple production services and prints a clean status table — the "poor engineer's status page."

```bash
#!/usr/bin/env bash
set -euo pipefail
declare -A SERVICES=(
  ["Website"]="https://example.com"
  ["API"]="https://api.example.com/health"
  ["Auth"]="https://auth.example.com/healthz"
  ["Grafana"]="https://grafana.example.com/api/health"
)

printf "%-15s %-10s %-10s\n" "SERVICE" "STATUS" "TIME(s)"
printf "%-15s %-10s %-10s\n" "-------" "------" "-------"
for name in "${!SERVICES[@]}"; do
  result=$(curl -s -o /dev/null -w "%{http_code} %{time_total}" --max-time 5 "${SERVICES[$name]}" || echo "000 0")
  code=$(echo "$result" | cut -d' ' -f1)
  time=$(echo "$result" | cut -d' ' -f2)
  printf "%-15s %-10s %-10s\n" "$name" "$code" "$time"
done
```

> 💡 **TIP** — This is a great README-worthy portfolio artifact for a DevOps GitHub profile — pair it with a cron job and a simple log file for a lightweight "status page" with zero external dependencies.


---

# Part 13: Interview Preparation

This section is organized into: **Conceptual Q&A**, **Options/Flags Q&A**, **HTTP/Networking Q&A**, **Security/Auth Q&A**, **Scenario-Based/Troubleshooting (detailed)**, **Practical/Hands-on**, **HR-Style Situational**, and **MCQs**.

## 13.1 Conceptual Interview Questions

| # | Question | Answer |
|---|---|---|
| 1 | What does curl stand for? | Client for URLs |
| 2 | Who created curl and when? | Daniel Stenberg, 1998 |
| 3 | What is libcurl? | The underlying C library that does the actual protocol work; curl (CLI) is a thin wrapper around it |
| 4 | Name 3 protocols curl supports besides HTTP. | FTP, SFTP, SMTP (also LDAP, TFTP, IMAP, etc.) |
| 5 | curl vs wget — key difference? | curl is a general-purpose API/data-transfer client with easy POST/PUT support; wget specializes in recursive website/file downloading |
| 6 | Is curl open source? | Yes, MIT/X-derivative licensed |
| 7 | What does curl print to by default? | stdout (the terminal), unlike wget which saves to a file by default |
| 8 | What is a URI vs a URL? | URI is the umbrella identifier term; URL is a URI that also specifies location/retrieval method |
| 9 | What part of a URL is never sent to the server? | The fragment (`#...`) |
| 10 | What does the `Host` header do? | Tells a server (serving multiple sites) which virtual host you want |
| 11 | What is DNS? | The system translating domain names into IP addresses |
| 12 | What does `--resolve` do and why is it useful? | Forces a hostname to a specific IP, bypassing DNS — useful for testing new servers before DNS cutover |
| 13 | What is the TCP three-way handshake? | SYN, SYN-ACK, ACK — establishes a reliable connection before data flows |
| 14 | What's the difference between "connection refused" and a hang? | Refused = active rejection (immediate); hang = packets silently dropped (e.g., firewall), often see nothing until timeout |
| 15 | What does TLS provide that plain HTTP doesn't? | Encryption (confidentiality) and server identity verification |
| 16 | What is a certificate authority (CA)? | A trusted entity that signs certificates, vouching for a server's identity |
| 17 | What's a self-signed certificate? | A certificate a server signed for itself, with no third-party vouching — untrusted by default |
| 18 | What does `-k`/`--insecure` do, and why is it risky? | Skips TLS cert verification entirely — opens the door to man-in-the-middle attacks |
| 19 | What are HTTP headers? | Key-value metadata sent with requests/responses, describing how to handle the message |
| 20 | Why is HTTP called "stateless"? | Each request is independent by default; the server doesn't inherently remember prior requests — cookies/sessions/tokens add state on top |
| 21 | What's the difference between a cookie and a session? | Cookie = client-side storage token; session = server-side state, usually looked up via the cookie's session ID |
| 22 | Name the 7 core HTTP methods covered in this handbook. | GET, POST, PUT, PATCH, DELETE, HEAD, OPTIONS |
| 23 | What does "idempotent" mean? | Performing the operation multiple times has the same effect as performing it once |
| 24 | Which HTTP methods are idempotent? | GET, PUT, DELETE, HEAD, OPTIONS |
| 25 | Is POST idempotent? | No |
| 26 | What does "safe" mean for an HTTP method? | It causes no server-side side effects (pure read) |
| 27 | Difference between PUT and PATCH? | PUT replaces the whole resource; PATCH updates only specified fields |
| 28 | What does a 2xx status mean broadly? | Success |
| 29 | What does a 3xx status mean broadly? | Redirection — go elsewhere for the resource |
| 30 | What does a 4xx status mean broadly? | Client error — you did something wrong |
| 31 | What does a 5xx status mean broadly? | Server error — the server failed |
| 32 | Difference between 401 and 403? | 401 = not authenticated (don't know who you are); 403 = authenticated but not authorized |
| 33 | What causes a 429? | Client exceeded a rate limit |
| 34 | What header helps a client back off after a 429? | `Retry-After` |
| 35 | What does `-L` do? | Follow HTTP redirects |
| 36 | What's a redirect loop? | Two+ redirect rules pointing back at each other, causing infinite redirection |
| 37 | Why does `--compressed` matter? | Requests compressed responses and auto-decodes them, saving bandwidth/time |
| 38 | What is a proxy? | An intermediary server that requests pass through, for caching, filtering, or routing |
| 39 | What environment variables does curl respect for proxying? | `http_proxy`, `https_proxy`, `no_proxy` |
| 40 | Why set both `--connect-timeout` and `--max-time`? | The first bounds connection setup; the second bounds the entire operation — together they prevent indefinite hangs |
| 41 | Does `--retry` retry on HTTP error codes by default? | No — only on select transient transport errors; use `--retry-all-errors` for HTTP-level errors too |
| 42 | What is multipart/form-data used for? | Uploading files (and mixed form fields) in a single request |
| 43 | Difference between `-d` and `-F`? | `-d` sends raw/form-urlencoded data (implies POST); `-F` builds proper multipart/form-data, required for real file uploads |
| 44 | What does `--upload-file` (`-T`) do? | Streams a file's raw bytes as the request body via PUT — common for object storage APIs |
| 45 | Why verify checksums after downloading a file? | To detect corruption or tampering (supply-chain integrity) |

## 13.2 curl Options & Flags Interview Questions

| # | Question | Answer |
|---|---|---|
| 46 | What does `-v` show that `-s` hides? | `-v` shows the full request/response/connection conversation; `-s` suppresses progress meter and error messages |
| 47 | What's the difference between `-o` and `-O`? | `-o` saves with a name you choose; `-O` saves using the URL's own filename |
| 48 | How do you resume an interrupted download? | `-C -` |
| 49 | How do you make curl fail (non-zero exit) on an HTTP error like 404? | `--fail` (or `-f`) |
| 50 | Without `--fail`, what exit code does curl return on a 500 response? | `0` — because a response was received; the *transport* succeeded even though the HTTP status indicates failure |
| 51 | How do you send a custom header? | `-H "Header-Name: value"` |
| 52 | How do you send JSON in a POST body? | `-d '{"key":"value"}' -H "Content-Type: application/json"` |
| 53 | How do you send Basic Auth credentials? | `-u user:pass` |
| 54 | How do you avoid a password appearing in shell history? | `-u user:` (trailing colon triggers an interactive prompt) |
| 55 | How do you trust a custom/internal CA bundle? | `--cacert /path/to/ca.pem` |
| 56 | How do you present a client certificate for mTLS? | `--cert client.pem --key client-key.pem` |
| 57 | How do you get ONLY the HTTP status code from a request? | `curl -s -o /dev/null -w "%{http_code}" URL` |
| 58 | How do you measure total request time? | `-w "%{time_total}"` |
| 59 | How do you force a hostname to resolve to a specific IP? | `--resolve host:port:IP` |
| 60 | How do you limit download speed? | `--limit-rate` |
| 61 | How do you bind to a specific network interface? | `--interface` |
| 62 | How do you send cookies from a file? | `-b cookies.txt` |
| 63 | How do you save cookies received from the server? | `-c cookies.txt` |
| 64 | How do you force HTTP/2? | `--http2` |
| 65 | What does `--data-urlencode` do differently than `-d`? | URL-encodes the value automatically (handles spaces/special chars), whereas `-d` sends bytes as-is |

## 13.3 HTTP/Networking Interview Questions

| # | Question | Answer |
|---|---|---|
| 66 | What layer does TLS operate at relative to TCP? | On top of TCP (TLS wraps a TCP connection); HTTP then rides on top of TLS for HTTPS |
| 67 | What does HTTP/2 improve over HTTP/1.1? | Multiplexing multiple requests over one connection, header compression, reduced latency |
| 68 | What does HTTP/3 change fundamentally? | Replaces TCP with QUIC over UDP, removing head-of-line blocking at the transport layer and reducing handshake latency |
| 69 | What is a CORS preflight request? | An automatic `OPTIONS` request browsers send before certain cross-origin requests, checking permission via `Access-Control-Allow-*` headers |
| 70 | What's the `Allow` header used for? | Listed in OPTIONS/405 responses, showing which HTTP methods an endpoint supports |
| 71 | What is content negotiation? | Client and server agreeing on response format via `Accept`/`Content-Type` headers |
| 72 | What does `ETag` enable? | Cache validation and optimistic concurrency control via conditional requests (`If-Match`/`If-None-Match`) |
| 73 | What is a 304 response used for? | Telling the client its cached copy is still valid — no body is re-sent |
| 74 | Why can a redirect leak credentials? | If curl blindly resends an `Authorization` header after following a redirect to a different domain |
| 75 | What is virtual hosting? | Multiple websites served from one IP/server, disambiguated by the `Host` header |
| 76 | What does `time_starttransfer` measure in `-w`? | Time until the first byte of the response body arrives — reflects server "think time" plus network latency |
| 77 | Why might curl hang at "Trying IP..." forever? | A firewall silently dropping packets rather than actively refusing the connection |
| 78 | What does DNS TTL affect? | How long resolvers cache a DNS answer before re-querying — affects how fast DNS changes propagate |
| 79 | What's the difference between TLS 1.2 and TLS 1.3 handshakes? | TLS 1.3 completes in one round trip (vs two in 1.2) and removes support for known-weak ciphers |
| 80 | What does `Content-Length` do? | Tells the receiver exactly how many bytes to expect in the body |

## 13.4 Security & Authentication Interview Questions

| # | Question | Answer |
|---|---|---|
| 81 | Is Basic Auth secure? | Only over HTTPS — the credentials are merely Base64-encoded, not encrypted, so plain HTTP exposes them entirely |
| 82 | What does "Bearer" mean in Bearer token auth? | Whoever holds ("bears") the token is trusted — like a ticket, not an ID card |
| 83 | What are the three parts of a JWT? | Header, payload, signature (dot-separated, Base64URL-encoded) |
| 84 | Can you read a JWT's payload without the signing secret? | Yes — it's just Base64-encoded, not encrypted; you cannot forge a *valid* one without the secret, but you can read it |
| 85 | What problem does OAuth 2.0 solve? | Lets a third-party app get limited, delegated access to a user's data without ever seeing the user's actual password |
| 86 | What is mTLS? | Mutual TLS — both client and server present certificates, so both sides authenticate each other |
| 87 | Why are Kubernetes Secrets not "secure" by default? | They're only Base64-encoded in etcd, not encrypted, unless encryption-at-rest is explicitly configured |
| 88 | Why avoid putting API keys in query strings? | They get logged in server/proxy/browser history logs |
| 89 | What is certificate pinning? | Hard-coding an expected certificate/public-key fingerprint so even a CA-compromise can't fool the client |
| 90 | Why use `.netrc` instead of `-u user:pass` directly? | Avoids the password appearing in shell history or the process list (`ps aux`) |
| 91 | What is IMDSv2 and why is it more secure than IMDSv1? | AWS EC2 metadata service requiring a token obtained via PUT before GET requests succeed — blocks most SSRF-based credential theft that IMDSv1 was vulnerable to |
| 92 | What's a pre-signed URL? | A time-limited, cryptographically signed URL granting one specific action (e.g., S3 GET/PUT) without sharing real credentials |
| 93 | Why should you never hardcode secrets in scripts? | They end up in shell history, version control, and process listings — pull from env vars/secrets managers instead |
| 94 | What does Vault being "sealed" mean? | Its storage is encrypted and unusable until enough unseal keys are supplied (Shamir's Secret Sharing) — a common cause of unexpected "Vault is down" incidents after restarts |
| 95 | Why prefer fine-grained tokens/scopes over broad ones? | Limits blast radius if a token leaks (least privilege) |

## 13.5 Scenario-Based / Troubleshooting Questions (Detailed)

**Q1: A teammate says "the API is down" but your monitoring shows it's up. How do you investigate with curl?**
A: Reproduce from the same vantage point they're seeing the issue from if possible. Run `curl -v` to check DNS resolution, TCP connect, TLS handshake, and the actual HTTP status/body — the issue might be client-specific (their DNS cache, a regional CDN edge, or a stale local proxy setting) rather than a true global outage. Check `-w` timing to rule out "very slow" being reported as "down."

**Q2: Your CI/CD pipeline's curl health check passes, but the deployment is actually broken. Why might this happen?**
A: The script likely isn't using `--fail`, so curl exits `0` even on a 404/500 HTTP response — the script is only checking curl's own exit code, not the actual HTTP status. Fix: add `--fail` or explicitly check `%{http_code}` via `-w`.

**Q3: You get `SSL certificate problem: unable to get local issuer certificate` only on one server, not others. Why?**
A: That specific server/CI runner is missing the intermediate/root CA certificate in its trust store — likely an outdated `ca-certificates` package, or the site is served with an incomplete certificate chain (missing intermediate cert) that other clients happen to have cached separately.

**Q4: A GitHub Actions job suddenly starts failing with 403 errors calling the GitHub API. What's your first move?**
A: Check response headers for `X-RateLimit-Remaining` and `X-RateLimit-Reset` — likely rate-limited. Confirm whether the job is authenticating (unauthenticated calls have far lower limits) and implement backoff/caching if it's a legitimate high-volume workflow.

**Q5: An Ingress works for `curl -H "Host: app.example.com" http://INGRESS_IP` but not for real users hitting the DNS name. What do you check?**
A: DNS — confirm the real `app.example.com` A/CNAME record actually points at the Ingress's IP/load balancer, not a stale or wrong address. The manual Host-header test only proves the Ingress rule itself works, not that DNS routing to it is correct.

**Q6: A production Vault outage report says "secrets stopped working after a pod restart." What do you check first?**
A: Whether Vault is sealed (`curl https://vault:8200/v1/sys/health` → check `.sealed`). Restarts commonly re-seal Vault unless auto-unseal (cloud KMS) is configured — this is one of the most common real-world Vault incidents.

**Q7: A Docker image pull works with `docker pull` but a raw curl-based registry script you wrote gets 401. Why?**
A: You likely aren't completing the full two-step auth dance — the registry first 401s with a `WWW-Authenticate` header specifying the exact auth realm/service/scope; your script needs to request a token from that exact URL/scope before retrying the manifest request with the Bearer token.

**Q8: `curl -I` on an endpoint returns 405 Method Not Allowed even though GET works fine on it. What's the likely cause and fix?**
A: The endpoint's framework/router doesn't implement HEAD (some frameworks don't auto-derive HEAD from GET). Fix: use `curl -s -o /dev/null -D - URL` (a real GET, headers only printed) instead of relying on `-I`.

**Q9: An automation script retries a POST on failure, and now there are duplicate orders in the database. What went wrong and how do you fix it?**
A: POST is not idempotent — the first attempt likely succeeded server-side, but the client never received the response (network blip) and retried blindly, creating a duplicate. Fix: implement an idempotency-key header the server can use to detect and ignore duplicate submissions.

**Q10: You add `--compressed` to a script and now the response looks like garbled binary in the terminal. Why?**
A: This typically means curl's build lacks decompression support for the encoding the server chose, or you're seeing raw output for a non-text field. Verify curl's supported protocols/features with `curl -V`, and confirm you're not accidentally piping only part of the response (e.g., `-i` mixing headers with a compressed body) incorrectly.

## 13.6 Practical / Hands-on Questions

| # | Task | Sample Answer |
|---|---|---|
| 96 | Write a curl command to check if `https://example.com` is up and print only the status code. | `curl -s -o /dev/null -w "%{http_code}" https://example.com` |
| 97 | Write a curl command to POST JSON and print both status and response body. | `curl -s -w "\n%{http_code}\n" -H "Content-Type: application/json" -d '{"a":1}' URL` |
| 98 | Write a curl command that fails a script if the API returns any 4xx/5xx. | `curl --fail URL \|\| exit 1` |
| 99 | Write a curl command to download a file and verify its checksum. | `curl -O URL/file && curl -O URL/file.sha256 && sha256sum -c file.sha256` |
| 100 | Write a curl command using a Bearer token stored in an env var, safely. | `curl -H "Authorization: Bearer ${TOKEN:?TOKEN not set}" URL` |

## 13.7 HR-Style Situational Questions

- **"Tell me about a time you debugged a tricky production issue using command-line tools."** — Frame using the STAR method (Situation, Task, Action, Result); a natural fit given how much of this handbook centers on real incident debugging with curl.
- **"How do you stay calm during a live incident?"** — Emphasize following a structured checklist (like the troubleshooting playbook in Part 10) rather than guessing under pressure.
- **"Describe a time you had to learn a new tool quickly."** — Can reference building deep curl expertise as a foundation before moving into broader DevOps/cloud tooling.
- **"How do you document your troubleshooting process for teammates?"** — Emphasize writing runbooks/playbooks (like Part 10 of this handbook) so incidents aren't re-solved from scratch each time.
- **"How do you handle disagreement with a teammate about a technical approach (e.g., using `-k` in a script)?"** — Emphasize explaining the security tradeoff clearly, backing it with reasoning (not just authority), and being open to being wrong.
- **"What do you do when you don't know the answer to something in an interview?"** — Be honest, reason out loud from first principles (e.g., "I don't remember the exact flag, but I know curl exposes timing via `-w`, so I'd check the docs for the specific variable name").


## 13.8 Multiple Choice Questions (MCQs)

Each MCQ includes the correct answer and why the other options are wrong.

**MCQ 1.** What does curl stand for?
A) Client URL Redirect Library B) Client for URLs C) Curl Retrieval Language D) Common URL Loader
**Answer: B.** A is fabricated. C and D are not real backronyms — curl has no "language" or "loader" origin; it began as "get URL," refined to "Client for URLs."

**MCQ 2.** Which flag makes curl follow HTTP redirects?
A) `-r` B) `-R` C) `-L` D) `-F`
**Answer: C.** `-r` isn't a curl flag for this purpose (used for ranges in some contexts); `-R` sets remote file time; `-F` is for multipart form uploads.

**MCQ 3.** By default, what exit code does curl return when the server responds with a 404?
A) 1 B) 22 C) 0 D) 404
**Answer: C.** Curl treats "I received an HTTP response" as transport success regardless of the status code, unless `--fail`/`-f` is used. 404 is not a valid shell exit code (max 255, and curl doesn't map status codes to exit codes this way even so). 22 is actually the exit code curl DOES return, but only when `--fail` is passed and the server returns an error status — so it's wrong for the *default* (no `--fail`) case asked here.

**MCQ 4.** Which option disables TLS certificate verification?
A) `-K` B) `-k` C) `-c` D) `-C`
**Answer: B.** `-K` reads config from a file (different meaning, case matters!); `-c` saves cookies; `-C` resumes a transfer. curl flags are case-sensitive.

**MCQ 5.** Which HTTP method is NOT idempotent?
A) GET B) PUT C) POST D) DELETE
**Answer: C.** GET, PUT, and DELETE are all idempotent by HTTP spec; POST is explicitly not, since repeating it can create multiple resources.

**MCQ 6.** What status code means "authenticated but not authorized"?
A) 401 B) 403 C) 400 D) 404
**Answer: B.** 401 means not authenticated at all; 400 is a malformed request; 404 means the resource wasn't found — none of these describe "known identity, insufficient permission," which is specifically 403.

**MCQ 7.** Which flag sends data and implicitly sets the method to POST?
A) `-G` B) `-d` C) `-I` D) `-O`
**Answer: B.** `-G` actually forces curl to send `-d` data as a URL query string with a GET instead; `-I` sends HEAD; `-O` saves output to a file — none imply POST.

**MCQ 8.** What is the correct flag combination to upload a file as multipart form data?
A) `-d @file` B) `-T file` C) `-F "file=@path"` D) `-o file`
**Answer: C.** `-d @file` sends the file's raw bytes as a form-urlencoded/raw body (not multipart); `-T` streams the raw file via PUT (no multipart envelope); `-o` merely saves output, unrelated to uploading.

**MCQ 9.** Which header would a server use to tell the client where a redirected resource now lives?
A) `Referer` B) `Location` C) `Origin` D) `Forwarded`
**Answer: B.** `Referer` indicates the previous page a request came from; `Origin` identifies the requesting site for CORS; `Forwarded` relays proxy-chain info — none specify the redirect target.

**MCQ 10.** What does `--connect-timeout` limit?
A) Total request time including download B) Only the time to establish a connection C) Only DNS lookup time D) Time between retries
**Answer: B.** A describes `--max-time`; C is too narrow (it covers DNS+TCP+TLS setup, not just DNS); D describes `--retry-delay`.

**MCQ 11.** Which curl flag lets you bypass DNS and force a specific IP for a hostname?
A) `--interface` B) `--resolve` C) `--proxy` D) `-4`
**Answer: B.** `--interface` binds the local network interface, not the destination IP; `--proxy` routes through an intermediary, not a direct IP override; `-4` forces IPv4 resolution generally, not a specific mapping.

**MCQ 12.** What does a 429 response typically indicate?
A) Server crashed B) Client exceeded a rate limit C) Resource permanently moved D) Invalid JSON body
**Answer: B.** A server crash is more typically 500; permanently moved is 301; invalid JSON is usually 400 — 429 specifically signals throttling.

**MCQ 13.** Which is the correct way to send a Bearer token?
A) `-H "Bearer: $TOKEN"` B) `-H "Authorization: Bearer $TOKEN"` C) `-u "Bearer:$TOKEN"` D) `-d "token=$TOKEN"`
**Answer: B.** A uses a nonexistent header name; C misapplies Basic Auth syntax to a Bearer token; D puts the token in the body, which most Bearer-authenticated APIs won't read from.

**MCQ 14.** What best describes libcurl's relationship to the curl CLI?
A) They are unrelated projects B) curl CLI is the engine, libcurl is a wrapper around it C) libcurl is the engine; curl CLI is a thin wrapper around it D) libcurl only works on Windows
**Answer: C.** A is false — they're part of the same project; B reverses the actual relationship; D is false, libcurl is cross-platform.

**MCQ 15.** Which status code family indicates a server-side error?
A) 2xx B) 3xx C) 4xx D) 5xx
**Answer: D.** 2xx = success, 3xx = redirection, 4xx = client error — only 5xx specifically denotes server-side failure.

**MCQ 16.** What does `-w "%{time_total}"` measure?
A) Time to resolve DNS only B) Time for the TLS handshake only C) Total time for the entire request/response cycle D) Time between retries
**Answer: C.** A describes `%{time_namelookup}`; B describes `%{time_appconnect}`; D isn't a `-w` timing variable at all.

**MCQ 17.** Which flag would you use to see the raw bytes exchanged over the wire, including binary/TLS record data?
A) `-v` B) `--trace` C) `-s` D) `-I`
**Answer: B.** `-v` shows headers/status lines but not raw wire bytes; `-s` suppresses output; `-I` only fetches headers via a HEAD request — none provide the full byte-level dump that `--trace`/`--trace-ascii` provide.

**MCQ 18.** In the Docker Registry v2 API, what does the initial anonymous request typically return?
A) 200 with the manifest directly B) 401 with a `WWW-Authenticate` header describing how to get a token C) 403 permanently blocking the client D) 500 server error
**Answer: B.** A is wrong because registries always require a scoped token first, even for public images; C is wrong — it's not a permanent block, just a prompt to authenticate; D would indicate an actual server malfunction, not the standard flow.

**MCQ 19.** Why is IMDSv2 more secure than IMDSv1 on AWS EC2?
A) It encrypts all metadata responses B) It requires a token obtained via PUT before GET requests succeed, blocking common SSRF attacks C) It removes the metadata service entirely D) It requires MFA
**Answer: B.** A is false — IMDSv2 doesn't add encryption, it adds a token requirement; C is false, the service still exists; D is false, no MFA is involved — the defense is specifically against SSRF vulnerabilities that can only issue simple GET requests.

**MCQ 20.** Which curl flag combination is the standard "quiet but still show errors" pattern for scripts?
A) `-sS` B) `-vv` C) `-qE` D) `-fL`
**Answer: A.** B isn't valid curl syntax; C isn't valid curl syntax; D means "fail on error + follow redirects" — useful, but not the quiet/error-visible pairing being asked about.

**MCQ 21.** What is the primary risk of using `-k` in a production script?
A) Slower performance B) It disables certificate verification, enabling MITM attacks C) It uses more bandwidth D) It disables compression
**Answer: B.** A, C, and D are all unrelated to what `-k` actually does — it exclusively affects TLS certificate trust validation.

**MCQ 22.** Which HTTP method is most appropriate for a CORS preflight check?
A) GET B) POST C) OPTIONS D) HEAD
**Answer: C.** GET/POST are the actual "real" requests being pre-checked; HEAD is unrelated to CORS preflight — browsers specifically issue OPTIONS for this purpose.

**MCQ 23.** What does `Content-Type: application/json` in a request tell the server?
A) The response should be JSON B) The request body is formatted as JSON C) The server must use JSON internally D) It sets the character encoding only
**Answer: B.** A describes what `Accept: application/json` does (a response-format hint); C is not implied by any header; D is too narrow — `Content-Type` conveys the full media type, not just encoding.

**MCQ 24.** A Kubernetes readiness probe fails but the container keeps running (isn't restarted). Why?
A) Readiness failures never affect anything B) Readiness failures remove the pod from Service endpoints but don't restart it — only liveness failures trigger restarts C) Kubernetes always restarts on any probe failure D) Readiness probes only run once at startup
**Answer: B.** A is false — it does affect traffic routing; C conflates readiness with liveness; D describes a `startupProbe`, not a `readinessProbe`, which runs continuously.

**MCQ 25.** What's the correct way to check if Vault is sealed via curl?
A) `curl vault:8200/v1/sys/seal-status/check` B) `curl vault:8200/v1/sys/health` and check the `.sealed` field C) `curl vault:8200/v1/secrets` D) Sealed status can't be checked via the API
**Answer: B.** A is not a real Vault endpoint; C would just fail if sealed, without explaining why; D is false — the health endpoint is specifically designed for this check.


**MCQ 26.** Which flag saves cookies received from a server into a file?
A) `-b` B) `-c` C) `-C` D) `-B`
**Answer: B.** `-b` sends cookies (read direction), `-C` resumes downloads, `-B` isn't a cookie-related curl flag — only `-c`/`--cookie-jar` writes cookies out.

**MCQ 27.** What does a 304 Not Modified response mean?
A) The resource was deleted B) The client's cached copy is still valid; no body is sent C) The server is temporarily down D) The request was malformed
**Answer: B.** A would typically be 404 or 410; C is 503; D is 400 — 304 specifically supports cache validation via conditional requests.

**MCQ 28.** Which is true about JWTs?
A) The payload is encrypted and unreadable without the secret B) The payload is Base64-encoded and readable by anyone, but not forgeable without the signing secret C) JWTs cannot expire D) JWTs require OAuth to function
**Answer: B.** A is false — JWT payloads are encoded, not encrypted (unless using JWE, a less common variant); C is false, `exp` claims are standard; D is false, JWTs are usable independently of OAuth.

**MCQ 29.** What's the main difference between `curl -o file URL` and `curl -O URL`?
A) No difference B) `-o` lets you name the file; `-O` uses the URL's own filename C) `-O` is for uploads only D) `-o` doesn't save to disk
**Answer: B.** A is false, they behave differently; C and D misdescribe both flags' actual behavior.

**MCQ 30.** Which status code is returned when a client sends a request with an unsupported HTTP method for that endpoint?
A) 400 B) 404 C) 405 D) 501
**Answer: C.** 400 is for malformed syntax generally; 404 means the resource wasn't found at all; 501 means the server doesn't implement the method anywhere — 405 specifically means "this method isn't allowed for THIS resource," often paired with an `Allow:` header.

**MCQ 31.** What does `--retry-all-errors` add on top of plain `--retry`?
A) Retries indefinitely B) Also retries on HTTP-level error status codes, not just transport-level transient failures C) Retries only on DNS errors D) Ignores TLS errors
**Answer: B.** A is false, `--retry` still has a count limit; C is far too narrow; D is unrelated to what this flag does.

**MCQ 32.** In a pre-signed S3 URL, where is the authorization information stored?
A) In a custom header the client must add B) In the URL's query string, signed and time-limited C) In a cookie D) It requires the AWS CLI configured locally
**Answer: B.** A is false — no extra header is needed, the signature is already embedded; C is false, no cookie mechanism is used; D is false — that's the entire point of pre-signed URLs, working with zero local AWS credentials.

**MCQ 33.** Which best describes the purpose of `--cacert`?
A) Sets the client's own certificate for mTLS B) Specifies a custom CA bundle to verify the SERVER's certificate against C) Disables all certificate checks D) Sets the cipher suite
**Answer: B.** A describes `--cert`; C describes `-k`; D is unrelated — `--cacert` is specifically about trust verification of the remote server.

**MCQ 34.** What's the risk of following redirects (`-L`) while also sending an `Authorization` header?
A) No risk B) The header may be resent to a different, untrusted domain after the redirect C) It will always fail D) It disables TLS
**Answer: B.** A understates a real security concern; C and D are simply false — the request usually succeeds, just potentially leaking credentials.

**MCQ 35.** Which curl option is best for scripting a health check that should fail loudly on any HTTP error?
A) `-s` B) `-I` C) `--fail` D) `-k`
**Answer: C.** `-s` only suppresses output, doesn't change exit-code behavior; `-I` just changes to a HEAD request; `-k` is about TLS trust, unrelated to error handling.

**MCQ 36.** What is the correct sequence for Docker Registry v2 authentication?
A) Push image → Pull image → Authenticate B) Request manifest → receive 401 with auth info → request token → retry manifest request with token C) Authenticate once for the lifetime of the daemon D) No authentication needed for any registry
**Answer: B.** A misorders operations entirely; C is false — tokens are typically short-lived and scoped per repository/action; D is false, even public images go through the token dance.

**MCQ 37.** Which flag would best help diagnose whether slowness is due to DNS, TCP, TLS, or the server itself?
A) `-v` alone B) `-w` with the `time_*` variables (namelookup, connect, appconnect, starttransfer, total) C) `--retry` D) `-k`
**Answer: B.** `-v` shows conversation detail but not precise phase timings in an easily parseable way; `--retry` and `-k` are unrelated to timing diagnostics.

**MCQ 38.** What does "safe" mean in the context of HTTP methods?
A) Uses HTTPS only B) Cannot be cached C) Causes no server-side side effects D) Requires authentication
**Answer: C.** A, B, and D are unrelated concepts; "safe" specifically means the method is a pure read with no state changes.

**MCQ 39.** Which of the following is the correct way to check a Kubernetes pod's readiness probe status manually with curl (assuming port-forward to the pod)?
A) `curl -X DELETE localhost:8081/ready` B) `curl -s -o /dev/null -w "%{http_code}" localhost:8081/ready` C) `curl --cacert localhost:8081/ready` D) There is no way to replicate a readiness probe manually
**Answer: B.** A uses a destructive method inappropriately; C misuses a flag that expects a file path; D is false — probes are just periodic HTTP GETs, fully replicable with curl.

**MCQ 40.** What does the `Retry-After` header typically accompany?
A) 200 responses B) 429 or 503 responses C) 301 responses only D) It's not a real HTTP header
**Answer: B.** A is unrelated — success responses don't need retry guidance; C is too narrow; D is false, it's a standard header used for exactly this purpose.

**MCQ 41.** In the URL `https://api.example.com:8443/v1/users?active=true#profile`, what is `#profile`?
A) The path B) The query string C) The fragment, never sent to the server D) The port
**Answer: C.** The path is `/v1/users`; the query string is `active=true`; the port is `8443` — `#profile` is specifically the fragment, a client-side-only reference.

**MCQ 42.** What best describes the relationship between OAuth 2.0 and Bearer tokens?
A) They are the same thing B) OAuth is the protocol/flow that issues Bearer tokens as one of its outputs C) Bearer tokens are a type of OAuth grant D) OAuth cannot use Bearer tokens
**Answer: B.** A conflates a protocol with a token-transmission mechanism; C reverses the relationship (grants produce tokens, not the other way around); D is simply false — Bearer is the most common OAuth token type.

**MCQ 43.** Which of these is the safest way to supply a password to curl in an interactive terminal session?
A) `curl -u user:password123 URL` B) `curl -u user: URL` (prompts interactively) C) Embedding it in the URL as `https://user:password123@host` D) Writing it in a shell alias
**Answer: B.** A, C, and D all leave the password visible in shell history, process listings, or shared config files — only the interactive prompt avoids all of these exposure points.

**MCQ 44.** What is the correct interpretation of a 502 Bad Gateway from a load balancer?
A) The client sent bad data B) The upstream/backend server sent an invalid or no response to the proxy C) The client is rate-limited D) The certificate expired
**Answer: B.** A describes 400; C describes 429; D would typically surface as a TLS/connection error, not specifically 502 — 502 is specifically about the proxy-to-backend hop failing.

**MCQ 45.** Which best explains why Kubernetes Secrets require additional tooling (like Vault or SOPS) for "real" security?
A) Kubernetes doesn't support Secrets at all B) Secrets are Base64-encoded (not encrypted) by default and readable by anyone with API/etcd read access unless encryption-at-rest and strict RBAC are configured C) Secrets automatically expire after 24 hours D) Secrets can only store 1 value each
**Answer: B.** A is false — Secrets are a first-class Kubernetes object; C and D describe non-existent limitations — the real gap is the lack of encryption by default, not size or expiry constraints.


---

# Part 14: Quick Revision Notes

Use this section the night before an interview or exam — condensed to essentials.

## 14.1 The 10 Things You Must Never Forget

1. **curl exits `0` even on 4xx/5xx by default** — always use `--fail` in scripts that check exit codes.
2. **`-k` disables TLS verification entirely** — never use it in production; fix the actual cert/CA issue instead.
3. **401 = who are you? / 403 = I know you, but no.**
4. **POST is not idempotent** — retries can create duplicates; use idempotency keys.
5. **GET must never have side effects** ("safe" method).
6. **`-d` implies POST**; use `-X` only when you need a different method with data (e.g., PUT/PATCH).
7. **`-F` for real file uploads (multipart)**, not `-d @file`.
8. **Always set `--connect-timeout` AND `--max-time`** in any automation.
9. **The `#fragment` in a URL never reaches the server.**
10. **Docker Registry API always 401s first**, even for public images — that's by design, not a bug.

## 14.2 One-Line Definitions

- **curl** — command-line client for transferring data via URLs across 25+ protocols.
- **libcurl** — the C library engine that curl (CLI) wraps.
- **URI** — any identifier for a resource; **URL** — a URI that also says where/how to fetch it.
- **DNS** — translates domain names to IP addresses.
- **TCP** — reliable, ordered delivery protocol HTTP rides on.
- **TLS** — encrypts and authenticates the connection (modern successor to SSL).
- **Idempotent** — repeating the operation has the same effect as doing it once.
- **Bearer token** — a credential where possession alone grants access.
- **JWT** — a self-contained, signed token carrying claims (Base64-encoded, not encrypted).
- **mTLS** — both client and server present certificates to authenticate each other.
- **IMDSv2** — token-gated AWS EC2 metadata access, closing an SSRF attack path present in IMDSv1.
- **Pre-signed URL** — a time-limited, signed URL granting one specific action without sharing credentials.

## 14.3 Status Code Memory Trick

| First Digit | Mnemonic |
|---|---|
| 1xx | "Hold on" (informational) |
| 2xx | "All good" |
| 3xx | "Go there instead" |
| 4xx | "You messed up" |
| 5xx | "I messed up" |

## 14.4 Flags You Should Be Able to Type From Memory

`-v -I -L -k -H -d -X -u -O -o -C - -F -b -c -w -s -S --connect-timeout --max-time --retry --resolve --compressed --fail --cacert --cert --key`


---

# Part 15: References & Further Reading

## Official Documentation
- curl official website & manual — https://curl.se/docs/manpage.html
- curl everything curl book (free, comprehensive) — https://everything.curl.dev
- libcurl API documentation — https://curl.se/libcurl/
- Mozilla HTTP documentation (MDN) — https://developer.mozilla.org/en-US/docs/Web/HTTP
- Kubernetes API reference — https://kubernetes.io/docs/reference/kubernetes-api/
- Docker Registry HTTP API v2 spec — https://distribution.github.io/distribution/spec/api/
- AWS EC2 Instance Metadata Service documentation — https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instancedata-data-retrieval.html
- HashiCorp Vault HTTP API documentation — https://developer.hashicorp.com/vault/api-docs
- GitHub REST API documentation — https://docs.github.com/en/rest

## RFCs Worth Knowing
- RFC 7230–7235 — HTTP/1.1 (message syntax, semantics, caching, auth)
- RFC 9110 — HTTP Semantics (modern consolidated spec)
- RFC 8446 — TLS 1.3
- RFC 6749 — OAuth 2.0
- RFC 7519 — JSON Web Token (JWT)
- RFC 6265 — HTTP State Management (Cookies)

## Further Reading
- "HTTP: The Definitive Guide" — deep protocol-level reference
- Daniel Stenberg's blog (curl's creator) — https://daniel.haxx.se/blog/
- OWASP guidance on secure API design and authentication

---

## 📌 Final Notes

This handbook is meant to be **read once, then kept as a reference forever**. Bookmark Part 10 (Troubleshooting Playbook) and Part 11 (Cheat Sheets) — those are the sections you'll return to most during actual production incidents.

If you build on this handbook, contributions and corrections are always welcome in the spirit of open source — the same spirit that has kept curl itself thriving for over 25 years.

**Happy curl-ing.** 🚀

---

*Part of the [linux-for-devops](https://github.com/) repository — a collection of practical, production-grade Linux and DevOps learning resources.*
