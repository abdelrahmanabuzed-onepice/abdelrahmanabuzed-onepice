# Abdelrahman Abouzed

**Systems & Backend Engineer** — Network Protocols • Systems Automation • Resilient Runtimes  
Mansoura, Egypt • Open to Worldwide Remote Engineering Roles & Relocation  
[Email](mailto:abdelrahman.abuzed@gmail.com) • [GitHub](https://github.com/abdelrahmanabuzed-onepice) • [LinkedIn](https://www.linkedin.com/in/abdelrahman-abouzed/)

---

### Engineering Focus

I engineer backend systems, low-level network diagnostic tooling, and deterministic automation daemons. My work emphasizes protocol compliance (TCP/UDP, SMTP, SOCKS5), socket resilience, process supervision, and private, air-gapped LLM runtime integration.

- **Network Systems & Protocols:** Raw socket probing, SMTP/IMAP transaction engines, multi-provider DNSBL reputation scanners, and proxy session healing with exponential backoff.
- **Runtimes & Concurrency:** Multi-threaded worker pools, asynchronous event-driven I/O (`asyncio`, `uvloop`), process lifecycle management, and SQLite performance tuning (WAL mode, memory-mapped I/O).
- **Offline Intelligence & Security:** Air-gapped threat intelligence pipelines, automated vulnerability reconnaissance, and local LLM execution via Ollama without third-party cloud data egress.

---

### Flagship Systems & Open Source Projects

#### 🌐 [Network Protocol Auditor](https://github.com/abdelrahmanabuzed-onepice/network-protocol-auditor)
Network diagnostic suite for TCP/SMTP/SPF/DMARC verification, multi-blacklist DNSBL audits, HTTP latency breakdown, and SOCKS5 probing.
- Measures SMTP banner greeting latencies and resolver benchmark timings.
- Evaluates IP reputation across DNSBL providers and validates socket health.
- Run: `pip install -e . && netprotocol-cli --help`

#### 🛡️ [BugHunter AI — Local Security Workstation](https://github.com/abdelrahmanabuzed-onepice/bughunter-ai)
Air-gapped reconnaissance and threat intelligence desktop workstation powered by local LLMs (`qwen2.5`) and CustomTkinter.
- Orchestrates multi-phase target profiling: DNS mapping, HTTP security headers, CORS verification, and ExploitDB correlation.
- Runs 100% offline vulnerability triage through Ollama to prevent target telemetry leakage.
- Generates structured HTML and JSON executive audit reports.

#### ⚡ [Systems & Windows Forensics Toolkit](https://github.com/abdelrahmanabuzed-onepice/windows-forensics-toolkit)
Lightweight incident response and host telemetry engine for Windows environments.
- Inspects running process trees for suspicious argument patterns and execution policy bypasses.
- Parses Windows Security Event logs for brute-force logon bursts (Event ID 4625).
- Zero-dependency sanitization and indicator defanging for incident documentation.

#### 📦 [17 Open-Source Repositories & Modular Toolkits](https://github.com/abdelrahmanabuzed-onepice?tab=repositories)
A collection of 17 repositories including 10 modular Python toolkits covering systems administration, cybersecurity recon, network protocols, data pipelines, PDF utilities, and daily automations.

---

### Technical Arsenal

| Layer | Technologies & Disciplines |
|---|---|
| **Languages** | Python 3 (AsyncIO, Socket, Multiprocessing), Go, C, SQL, Bash, PowerShell |
| **Networking & Protocols** | TCP/IP, SOCKS5 (RFC 1928), SMTP (RFC 5321), DNS wire format, TLS/SSL, HTTP/1.1 & HTTP/2 |
| **Systems & Architecture** | Linux & Windows Internals, Process Supervision, Async Event Loops, Memory Hygiene |
| **Storage & Engines** | SQLite3 (WAL mode, busy timeout, memory mapping), Redis (caching patterns), PostgreSQL |
| **Observability & Tools** | Wireshark, Git, cProfile, py-spy, Docker, Ollama Runtime Engine |

---

### Engineering Principles

1. **Zero Cloud Lock-in:** Tools are built to operate deterministically on bare-metal or private servers without mandatory external API subscriptions.
2. **Explicit Error Handling:** Network connections fail; systems crash. Every socket operation must incorporate timeout boundaries, explicit retries, and clean resource cleanup.
3. **Protocol-Level Understanding:** Prefer inspecting raw packet frames and socket states over trusting high-level, opaque abstractions.

---

### Curated Pinned Repositories

| # | Repository | Description | Run Command |
|---|---|---|---|
| 1 | [network-protocol-auditor](https://github.com/abdelrahmanabuzed-onepice/network-protocol-auditor) | SMTP/SPF/DMARC diagnostics, DNSBL audits, HTTP latency & SOCKS5 probing. | `netprotocol-cli --help` |
| 2 | [blue-team-defense-toolkit](https://github.com/abdelrahmanabuzed-onepice/blue-team-defense-toolkit) | Host defense telemetry, file entropy, YARA/IoC scanning, and indicator defanging. | `blueteam-cli --help` |
| 3 | [pdf-document-utilities](https://github.com/abdelrahmanabuzed-onepice/pdf-document-utilities) | PDF merge/split, metadata scrubbing, text extraction, encryption & watermarks. | `pdf-tools-cli --help` |
| 4 | [daily-automations](https://github.com/abdelrahmanabuzed-onepice/daily-automations) | Automated opportunity radar, repository health checks, and scheduled digests. | `r1-radar --dry-run` |
| 5 | [sysadmin-telemetry-toolkit](https://github.com/abdelrahmanabuzed-onepice/sysadmin-telemetry-toolkit) | Host telemetry, disk space guard, process sentinel, and service watchdogs. | `sysadmin-cli --help` |
| 6 | [recon-osint-arsenal](https://github.com/abdelrahmanabuzed-onepice/recon-osint-arsenal) | Multi-threaded port probing, security headers, TLS/CT, and OSINT enumeration. | `recon-cli --help` |
