# Abdelrahman Abouzed

**Python Automation • Systems & Network Diagnostics • Security Tooling**

Mansoura, Egypt • Cairo on-site roles require accommodation.  
[Email](mailto:abdelrahman.abuzed@gmail.com) • [GitHub](https://github.com/abdelrahmanabuzed-onepice) • [LinkedIn](https://www.linkedin.com/in/abdelrahman-abouzed/)

---

### Engineering Focus

I build deterministic CLI utilities, local FastAPI/SQLite WAL services, cross-platform `.NET 8` desktop tools, and security/network diagnostic suites—grounded in explicit timeouts, structured errors, privacy redaction (`[REDACTED-IP]`), and reproducible local test suites.

---

### Live GitHub Flagships

#### 🖥️ [PCMan](https://github.com/abdelrahmanabuzed-onepice/PCMan) (`v1.25.0`) & [PCMan.Linux](https://github.com/abdelrahmanabuzed-onepice/PCMan.Linux) (`v1.24.2`)
Cross-platform **.NET 8** hardware telemetry, thermal/power profile control, memory optimization, and host diagnostics command center (**WPF-UI** on Windows + **Avalonia UI 11** on Linux).
- **Verified Suite:** `141` xUnit tests (`112` `PCMan.Tests` at commit `79fb2fd` + `29` `PCMan.Linux.Tests` at commit `41860b0`), `0` build warnings/errors, automated GitHub Actions CI, and pre-built binaries on [GitHub Releases](https://github.com/abdelrahmanabuzed-onepice/PCMan/releases/latest).
- **Capabilities:** Live CPU/GPU/RAM & thermal/fan telemetry (`LibreHardwareMonitorLib`/WMI on Windows; `/proc` & `hwmon` on Linux), RAM working-set trimming, power/governor profiles, event/journal log exports, plus Wave 3–6 modules (`MiniHudWindow`, `ThemeHelper`, `ActivityLogService`, `SecurityAuditService`, `SystemInspectorService`, `PowerUserService`).

#### 🛡️ [BugHunter AI](https://github.com/abdelrahmanabuzed-onepice/bughunter-ai)
Desktop and CLI (`v2.0 --target`) reconnaissance, Defensive Security Posture Audit, and vulnerability triage workstation built with **Python**, **CustomTkinter GUI**, **SQLite3**, and configurable **Ollama**, **Gemini**, and **OpenAI** analysis routes.
- **Verified Suite:** `61/61` Pytest (Python `3.9` & `3.11`, commit `5bf21bf`) + GitHub Actions CI.
- **Capabilities:** Multi-phase target probing (DNS, WHOIS, security headers, CORS, Defensive Security Posture Audit), CISA KEV / OWASP CWE mapping, NVD CVE correlation, corrected HackerOne URLs, and standalone HTML/JSON audit reports. Local AI triage requires an active Ollama endpoint and model; external recon/cloud AI routes are optional.

#### ⚙️ [daily-automations](https://github.com/abdelrahmanabuzed-onepice/daily-automations)
Automated opportunity radar, repository health checks, and scheduled workflow digests (`r1-radar --dry-run`).
- **Verified Suite:** `197` unit tests + `152` E2E tests.

#### 🌐 [network-intel-suite](https://github.com/abdelrahmanabuzed-onepice/network-intel-suite) & ⚡ [windows-forensics-toolkit](https://github.com/abdelrahmanabuzed-onepice/windows-forensics-toolkit)
- **network-intel-suite:** TCP/SMTP banner probing, multi-DNSBL reputation scans, ASN/ISP intelligence, and in-flight session healing.
- **windows-forensics-toolkit:** Lightweight Windows host triage—bounded process inspection for suspicious command-line patterns, failed-logon retrieval (Event ID 4625), and zero-dependency indicator defanging.

#### 📦 [100-python-automation-arsenal](https://github.com/abdelrahmanabuzed-onepice/100-python-automation-arsenal), [everyday-dev-tools](https://github.com/abdelrahmanabuzed-onepice/everyday-dev-tools) & 10 Modular PEP 621 Toolkits
19 public repositories in total, pairing standalone zero-dependency utilities (`everyday-dev-tools`), the consolidated `100-python-automation-arsenal`, and 10 installable PEP 621 Python packages:
- [network-protocol-auditor](https://github.com/abdelrahmanabuzed-onepice/network-protocol-auditor) (`netprotocol-cli`) • [blue-team-defense-toolkit](https://github.com/abdelrahmanabuzed-onepice/blue-team-defense-toolkit) (`blueteam-cli`) • [sysadmin-telemetry-toolkit](https://github.com/abdelrahmanabuzed-onepice/sysadmin-telemetry-toolkit) (`sysadmin-cli`)
- [recon-osint-arsenal](https://github.com/abdelrahmanabuzed-onepice/recon-osint-arsenal) (`recon-cli`) • [reverse-engineering-triage](https://github.com/abdelrahmanabuzed-onepice/reverse-engineering-triage) • [pdf-document-utilities](https://github.com/abdelrahmanabuzed-onepice/pdf-document-utilities) (`pdf-tools-cli`)
- [data-pipeline-automation](https://github.com/abdelrahmanabuzed-onepice/data-pipeline-automation) • [developer-velocity-suite](https://github.com/abdelrahmanabuzed-onepice/developer-velocity-suite) • [local-ai-prompt-toolkit](https://github.com/abdelrahmanabuzed-onepice/local-ai-prompt-toolkit) • [web-scraping-lead-intel](https://github.com/abdelrahmanabuzed-onepice/web-scraping-lead-intel)

---

### Staged Portfolio Systems *(Local Git-Ready — Pending GitHub Repo Creation)*

> These 5 systems are built, initialized in local Git, and verified with offline/loopback test suites; public GitHub repositories are pending creation.

| System | Verified Suite | Architecture & Scope |
|---|---|---|
| `netsentinel-command` | `43/43` Pytest (loopback, mocked offline & live Playwright Chromium E2E up to `320px`, Python `3.9` & `3.11`) | FastAPI + SQLite WAL network & security auditor: `Full Sweep` HUD tab, concurrent TCP port scanning (`2.5s` default port timeout), RTT jitter, DNS/SPF/DMARC, TLS cert inspection, HTTP header grading (`A+`–`F`), and `[REDACTED-IP]` scrubbing. |
| `localai-bench-studio` | `17/17` Pytest (local `127.0.0.1` Ollama/OpenAI mock servers, live uvicorn & Playwright Chromium E2E across `375x812` & `1280x800`) | FastAPI + `httpx` + SQLite WAL benchmark HUD measuring TTFT, total latency, and tokens/sec across local Ollama and OpenAI-compatible `llama-server` endpoints with `psutil` telemetry and redacted exports. |
| `logpulse-forensics` | `30/30` Pytest (incl. Chromium `report.html` DOM check) | Zero-dependency Python stdlib streaming analyzer for Nginx/Apache, Syslog/journalctl, Windows Event CSV, and JSONL logs with sliding-window burst/auth-spike triage, p95 latency outliers, and secret + public IPv4/IPv6 `[REDACTED-IP]` scrubbing. |
| `rproxy-sentinel` | `24/24` Pytest | Zero-dependency Python `asyncio` TCP reverse proxy and load balancer (`round_robin` / `least_connections`) with active TCP health probes, 3-state circuit breaker (`CLOSED` → `OPEN` → `HALF_OPEN`), and `127.0.0.1` JSON telemetry. |
| `qa-playwright-api-starter` | `13/13` Pytest (`8` `httpx` API + `5` Chromium E2E) | Self-contained QA harness pairing a FastAPI + SQLite WAL bug tracker with `httpx` REST integration checks, headless Chromium E2E (desktop + `390x844` mobile), and `reports/junit.xml` + `reports/report.html` output. |

---

### Verification & Engineering Discipline

- **Bound to Localhost & Explicit Timeouts:** Local dashboards/telemetry bind to `127.0.0.1` by default; socket and HTTP probes enforce explicit timeouts and cleanup.
- **SQLite Concurrency & Redaction:** Services use `PRAGMA journal_mode=WAL` with explicit busy timeouts and redact secrets, URL userinfo, and public IPv4/IPv6 literals as `[REDACTED-IP]`.
- **Scope Honesty:** Automated tests verify behavior under local fixtures, loopback servers, and mocked routes; they do not imply external production SLA guarantees without live deployment testing.
