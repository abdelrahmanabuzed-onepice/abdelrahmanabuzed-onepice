# Abdelrahman Abouzed

**Python Automation • Network Diagnostics • IT Support**

Mansoura, Egypt • Cairo on-site roles require accommodation.
[Email](mailto:abdelrahman.abuzed@gmail.com) • [GitHub](https://github.com/abdelrahmanabuzed-onepice) • [LinkedIn](https://www.linkedin.com/in/abdelrahman-abouzed/)

---

### Project Focus

My portfolio includes Python automation, network diagnostic utilities and a desktop security application with configurable AI providers. I focus on explicit timeouts, structured errors and reproducible local tests.

- **Network diagnostics:** SMTP greeting parsing and server-signature classification, with local TCP fixtures covering successful greetings, temporary errors and timeouts.
- **State persistence:** SQLite with WAL mode and a configured busy timeout. A temporary-database experiment verified reads of committed data during an uncommitted write and rollback behavior.
- **Retry handling:** A callable retry/backoff helper with an optional fallback callback; focused tests cover transient exceptions and retry exhaustion.

---

### Flagship Systems & Open Source Projects

#### 🌐 [Network Protocol Auditor](https://github.com/abdelrahmanabuzed-onepice/network-protocol-auditor)
Network diagnostic suite for TCP/SMTP/SPF/DMARC verification, multi-blacklist DNSBL audits, HTTP latency breakdown, and SOCKS5 probing.
- Measures SMTP banner greeting latencies and resolver benchmark timings.
- Evaluates IP reputation across DNSBL providers and validates socket health.
- Run: `pip install -e . && netprotocol-cli --help`

#### 🛡️ [BugHunter AI — Security Workstation](https://github.com/abdelrahmanabuzed-onepice/bughunter-ai)
Python security workstation with a CustomTkinter interface, SQLite storage, and configurable Ollama, Gemini and OpenAI analysis routes.
- Orchestrates multi-phase target profiling: DNS mapping, HTTP security headers, CORS verification, and ExploitDB correlation.
- Supports Ollama analysis through a configurable endpoint. Local inference requires a local endpoint and installed model; optional cloud providers and reconnaissance/intelligence integrations can contact external services.
- Generates structured HTML and JSON executive audit reports.

#### ⚡ [Systems & Windows Forensics Toolkit](https://github.com/abdelrahmanabuzed-onepice/windows-forensics-toolkit)
Lightweight incident response and host telemetry engine for Windows environments.
- Lists a bounded sample of running processes and flags selected command-line patterns, including encoded commands and bypass strings.
- Retrieves a bounded list of failed-logon events (Event ID 4625) from Windows Security logs; no burst-detection threshold is implemented.
- Zero-dependency sanitization and indicator defanging for incident documentation.

#### 🖥️ [PCMan Cryo Pro — Windows & Linux Hardware Command Center](https://github.com/abdelrahmanabuzed-onepice/PCMan)
Cross-platform **.NET 8** desktop utility (**WPF-UI** on Windows + **Avalonia UI** in [PCMan.Linux](https://github.com/abdelrahmanabuzed-onepice/PCMan.Linux)) for thermal, memory, gaming, and host diagnostics.
- Live CPU/GPU/RAM telemetry, thermal zone & fan RPM monitoring, Global Health Score, and RAM working-set trimming.
- Power & cooling presets, Steam/Epic library launcher, TCP port/ping guard, and `SFC`/`DISM`/`journalctl` log scanning.
- Pre-built Windows (Standalone & Lite) and Linux executables available on [GitHub Releases](https://github.com/abdelrahmanabuzed-onepice/PCMan/releases/latest).

#### 📦 [19 Open-Source Repositories & Modular Toolkits](https://github.com/abdelrahmanabuzed-onepice?tab=repositories)
A collection of 19 repositories including 10 modular Python toolkits, cross-platform .NET 8 desktop tooling (`PCMan` & `PCMan.Linux`), cybersecurity recon, network protocols, data pipelines, PDF utilities, and daily automations.

---

### Demonstrated Project Techniques

| Area | Evidence |
|---|---|
| **Python tools** | Command-line utilities, explicit timeouts, structured results and bounded thread pools. |
| **SQLite** | WAL mode, busy timeout, and temporary-fixture checks of committed reads and rollback. |
| **SQLite storage checks** | Focused temporary-DB test for redaction, duplicate-action idempotency and literal SQL-looking input. |
| **Data import** | Focused project test loaded two CSV fixture rows into a temporary SQLite database; no analytics or throughput claim. |
| **Networking** | Local TCP greeting tests; SMTP 220/421 handling and timeout behavior. |
| **Verification** | Focused pytest checks, temporary files/databases and mocked HTTP routing. |

These checks cover specific behaviors; they do not establish production scale, full protocol compliance or end-to-end security guarantees.

---

### Engineering Principles

1. **Explicit Dependencies:** Document local runtime requirements and any optional external services instead of assuming every feature works offline.
2. **Explicit Error Handling:** Use timeout boundaries, structured errors and cleanup; verify selected failure paths with local fixtures.
3. **Protocol-Level Understanding:** Prefer inspecting raw packet frames and socket states over trusting high-level, opaque abstractions.

---

### Curated Pinned Repositories

| # | Repository | Description | Run Command |
|---|---|---|---|
| 1 | [network-protocol-auditor](https://github.com/abdelrahmanabuzed-onepice/network-protocol-auditor) | SMTP/SPF/DMARC diagnostics, DNSBL audits, HTTP latency & SOCKS5 probing. | `netprotocol-cli --help` |
| 2 | [blue-team-defense-toolkit](https://github.com/abdelrahmanabuzed-onepice/blue-team-defense-toolkit) | File entropy triage, custom byte/regex signature matching, extracted indicator strings, and URL defanging. | `blueteam-cli --help` |
| 3 | [pdf-document-utilities](https://github.com/abdelrahmanabuzed-onepice/pdf-document-utilities) | PDF merge/split, metadata scrubbing, text extraction, encryption & watermarks. | `pdf-tools-cli --help` |
| 4 | [daily-automations](https://github.com/abdelrahmanabuzed-onepice/daily-automations) | Automated opportunity radar, repository health checks, and scheduled digests. | `r1-radar --dry-run` |
| 5 | [sysadmin-telemetry-toolkit](https://github.com/abdelrahmanabuzed-onepice/sysadmin-telemetry-toolkit) | Host telemetry, disk space guard, process sentinel, and service watchdogs. | `sysadmin-cli --help` |
| 6 | [recon-osint-arsenal](https://github.com/abdelrahmanabuzed-onepice/recon-osint-arsenal) | Multi-threaded port probing, security headers, TLS/CT, and OSINT enumeration. | `recon-cli --help` |
