# Run after `gh auth login` to sync descriptions, homepages, and GitHub topics across all 30 repositories (18 active + 10 archived + 2 hub/profile).
$ErrorActionPreference = "Stop"

# --- Active Profile & Portfolio Hub (2 Repositories) ---
gh repo edit abdelrahmanabuzed-onepice/abdelrahmanabuzed-onepice `
  --description "GitHub engineering profile for Abdelrahman Abouzed: deterministic Python CLIs, FastAPI/SQLite WAL HUDs, .NET 8 telemetry, and DFIR tooling." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/" `
  --add-topic "python" --add-topic "dotnet-8" --add-topic "cybersecurity" --add-topic "dfir" --add-topic "fastapi" --add-topic "network-diagnostics" --add-topic "automation" --add-topic "open-source"

gh repo edit abdelrahmanabuzed-onepice/abdelrahmanabuzed-onepice.github.io `
  --description "Canonical portfolio hub, live Arabic RTL mobile storefronts (/work/), and interactive Raseed inventory demo (/demos/stockroom/) with JSON-LD." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/" `
  --add-topic "portfolio" --add-topic "github-pages" --add-topic "json-ld" --add-topic "technical-seo" --add-topic "html5" --add-topic "arabic-rtl" --add-topic "cybersecurity" --add-topic "python"

# --- Active Maintained Systems (15 Repositories) ---
gh repo edit abdelrahmanabuzed-onepice/PCMan `
  --description "PCMan Cryo Pro (v2.31.0): Windows-only .NET 8 WPF-UI hardware telemetry, AC/DC processor baseline restore, NTFS-safe cleaners, and SecurityCenter2 audit." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#pcman" `
  --remove-topic "avalonia" --remove-topic "linux" `
  --add-topic "dotnet" --add-topic "dotnet-8" --add-topic "csharp" --add-topic "wpf-ui" --add-topic "windows" --add-topic "hardware-monitor" --add-topic "system-telemetry" --add-topic "thermal-control"

gh repo edit abdelrahmanabuzed-onepice/PCMan.Linux `
  --description "PCMan.Linux (v2.31.0): Linux .NET 8 + Avalonia UI 11 hardware telemetry, power governors, LD_PRELOAD auditing, Steam launcher, and journalctl viewer." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#pcman-linux" `
  --remove-topic "wpf-ui" --remove-topic "windows" `
  --add-topic "dotnet" --add-topic "dotnet-8" --add-topic "csharp" --add-topic "avalonia" --add-topic "linux" --add-topic "hardware-monitor" --add-topic "system-telemetry" --add-topic "journalctl"

gh repo edit abdelrahmanabuzed-onepice/netsentinel-command `
  --description "Obsidian & Gold FastAPI + SQLite WAL network/DNS/TLS/HTTP command center with pinned SSRF/redirect guards, loopback serve default, and [REDACTED-IP] scrubbing." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#netsentinel-command" `
  --add-topic "network-diagnostics" --add-topic "tls-audit" --add-topic "dns-security" --add-topic "fastapi" --add-topic "sqlite-wal" --add-topic "playwright" --add-topic "security-headers" --add-topic "ssrf-protection" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/localai-bench-studio `
  --description "FastAPI + httpx + SQLite WAL local Ollama and llama.cpp/OpenAI benchmark studio with TTFT, tok/s, Vulkan iGPU telemetry, and loopback CSRF checks." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#localai-bench-studio" `
  --add-topic "ollama" --add-topic "llama-cpp" --add-topic "llm-benchmark" --add-topic "fastapi" --add-topic "sqlite-wal" --add-topic "playwright" --add-topic "vulkan" --add-topic "local-ai" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/rproxy-sentinel `
  --description "Zero-dependency asyncio TCP reverse proxy, load balancer, 3-state circuit breaker, and Obsidian /dashboard telemetry HUD with IOCP framing resilience." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#rproxy-sentinel" `
  --add-topic "reverse-proxy" --add-topic "load-balancer" --add-topic "circuit-breaker" --add-topic "asyncio" --add-topic "prometheus" --add-topic "telemetry" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/logpulse-forensics `
  --description "Zero-dependency streaming log DFIR analyzer for Nginx/Apache, Syslog, Windows Event CSV, and JSONL with ReDoS-safe bursts, SARIF export, and redaction." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#logpulse-forensics" `
  --add-topic "log-analysis" --add-topic "dfir" --add-topic "incident-response" --add-topic "sarif" --add-topic "syslog" --add-topic "redaction" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/qa-playwright-api-starter `
  --description "FastAPI + SQLite WAL bug tracker and Playwright Chromium E2E + httpx QA starter with pagination UI, JUnit XML import, and redact-before-limit exports." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#qa-playwright-api-starter" `
  --add-topic "playwright" --add-topic "fastapi" --add-topic "pytest" --add-topic "httpx" --add-topic "sqlite-wal" --add-topic "qa-automation" --add-topic "e2e-testing" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/bughunter-ai `
  --description "BugHunter AI v2.2.0: CustomTkinter & CLI web posture auditor, 129-scenario catalog, scope-to-Burp planner, Cloudflare origin/takeover recon & NVD/CISA KEV." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#bughunter-ai" `
  --add-topic "security-audit" --add-topic "defensive-security" --add-topic "cti" --add-topic "cve-correlation" --add-topic "cisa-kev" --add-topic "customtkinter" --add-topic "security-headers" --add-topic "ollama" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/ai-roundtable-cf `
  --description "Cloudflare Workers + Durable Objects SQLite + D1 multi-agent roundtable, Remote MCP server, signed Manus/Slack/Telegram webhooks, and local bridge CLI." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#ai-roundtable-cf" `
  --add-topic "cloudflare-workers" --add-topic "durable-objects" --add-topic "d1" --add-topic "mcp" --add-topic "typescript" --add-topic "multi-agent" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/anime-tray-companion `
  --description "PyQt5 desktop developer companion with QLocalServer IPC, scrubbed host telemetry monitor, focus mode, and local SQLite/JSONL AI agent task bridge." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#anime-tray-companion" `
  --add-topic "python" --add-topic "pyqt5" --add-topic "desktop-companion" --add-topic "developer-tools" --add-topic "telemetry" --add-topic "sqlite-wal" --add-topic "ai-agents"

gh repo edit abdelrahmanabuzed-onepice/daily-automations `
  --description "Zero-dependency Python opportunity radar and daily technical pulse with DNS-rebinding SSRF guards, scrubbed host paths, and CSP-hardened HTML hub." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#daily-automations" `
  --add-topic "python-automation" --add-topic "cli-tools" --add-topic "workflow-automation" --add-topic "ssrf-protection" --add-topic "developer-tools" --add-topic "python" --add-topic "open-source"

gh repo edit abdelrahmanabuzed-onepice/windows-forensics-toolkit `
  --description "Windows Forensics Toolkit v1.1.0: standalone Windows DFIR CLI auditing decoupled Security/System/PowerShell 4104 logs, LOLBins, and IOC defanging." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#windows-forensics-toolkit" `
  --add-topic "windows-forensics" --add-topic "incident-response" --add-topic "dfir" --add-topic "ioc-defanger" --add-topic "lolbins" --add-topic "powershell-audit" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/network-intel-suite `
  --description "Network Intelligence Suite v1.3.0: resilient TCP/SMTP/STARTTLS probing, RFC 5782-safe DNSBL scans, SPF/DMARC diagnostics, and strict redaction." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#network-intel-suite" `
  --add-topic "dnsbl" --add-topic "smtp" --add-topic "starttls" --add-topic "spf-dmarc" --add-topic "asn-lookup" --add-topic "banner-grabbing" --add-topic "network-security" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/reverse-engineering-triage `
  --description "Reverse Engineering Triage v1.1.0: offline Windows PE static binary triage, Authenticode-aware entropy, Capstone x64 disassembly, and XOR string hunter." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#reverse-engineering-triage" `
  --remove-topic "elf-analysis" --remove-topic "apk-analysis" `
  --add-topic "reverse-engineering" --add-topic "binary-triage" --add-topic "pe-analysis" --add-topic "capstone" --add-topic "x64-disassembly" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/pdf-document-utilities `
  --description "PDF Document Utilities v1.1.0: offline stream-oriented PDF engineering and forensics suite with AES-256 encryption and XMP/trigger scrubbing." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#pdf-document-utilities" `
  --add-topic "python" --add-topic "pdf" --add-topic "pdf-forensics" --add-topic "metadata-scrubbing" --add-topic "exif" --add-topic "developer-tools"

gh repo edit abdelrahmanabuzed-onepice/mcp-shield `
  --description "Zero-dependency Go security scanner, cryptographic rug-pull lockfile verifier & live JSON-RPC 2.0 firewall for MCP servers" `
  --homepage "https://payhip.com/abdelrahmanabouzed" `
  --add-topic "mcp" --add-topic "model-context-protocol" --add-topic "ai-security" --add-topic "sarif" --add-topic "security-scanner" --add-topic "golang"

gh repo edit abdelrahmanabuzed-onepice/arabpos-bridge `
  --description "Pure-Go Arabic 58mm/80mm ESC/POS thermal rasterizer & MENA offline E-Tax bridge (Saudi ZATCA Phase 2 + Egypt ETA e-Receipt)" `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/work/" `
  --add-topic "zatca" --add-topic "escpos" --add-topic "thermal-printer" --add-topic "arabic" --add-topic "pos" --add-topic "golang"

gh repo edit abdelrahmanabuzed-onepice/fatorasnap `
  --description "100% offline Arabic+English supplier invoice OCR, integer-piastre accounting auditor & ERP exporter" `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/work/" `
  --add-topic "arabic-ocr" --add-topic "invoice-ocr" --add-topic "fastapi" --add-topic "accounting-automation" --add-topic "python" --add-topic "pdf-extraction"

# --- Archived & Consolidated Legacy Repositories (10 Repositories) ---
gh repo edit abdelrahmanabuzed-onepice/100-python-automation-arsenal `
  --description "[Archived] Consolidated 20 legacy Python automation scripts (replaced by windows-forensics-toolkit and netsentinel-command)." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#100-python-automation-arsenal" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "python" --add-topic "dfir"

gh repo edit abdelrahmanabuzed-onepice/everyday-dev-tools `
  --description "[Archived] Legacy collection of 10 standalone Python CLI scripts (consolidated into PCMan and windows-forensics-toolkit)." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#everyday-dev-tools" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "python" --add-topic "cli-tools"

gh repo edit abdelrahmanabuzed-onepice/local-ai-prompt-toolkit `
  --description "[Archived] Legacy 10-tool pure-stdlib Python LLM prompt CLI (replaced by localai-bench-studio)." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#local-ai-prompt-toolkit" `
  --remove-topic "fastapi" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "ollama" --add-topic "local-ai" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/network-protocol-auditor `
  --description "[Archived] Legacy 10-tool Python network diagnostics CLI (consolidated into netsentinel-command and network-intel-suite)." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#network-protocol-auditor" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "smtp" --add-topic "tls" --add-topic "dnsbl" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/blue-team-defense-toolkit `
  --description "[Archived] Legacy 10-tool pure-stdlib Python blue-team CLI (consolidated into windows-forensics-toolkit and logpulse-forensics)." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#blue-team-defense-toolkit" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "blue-team" --add-topic "defensive-security" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/recon-osint-arsenal `
  --description "[Archived] Legacy 10-tool pure-stdlib Python OSINT CLI (consolidated into netsentinel-command and bughunter-ai)." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#recon-osint-arsenal" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "osint" --add-topic "security-headers" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/sysadmin-telemetry-toolkit `
  --description "[Archived] Legacy 10-tool Windows pure-stdlib Python CLI (consolidated into PCMan and windows-forensics-toolkit)." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#sysadmin-telemetry-toolkit" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "windows-sysadmin" --add-topic "telemetry" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/developer-velocity-suite `
  --description "[Archived] Legacy 10-tool pure-stdlib Python developer workflow CLI (consolidated into daily-automations)." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#developer-velocity-suite" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "cli-tools" --add-topic "productivity" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/data-pipeline-automation `
  --description "[Archived] Legacy 10-tool offline Python CSV/JSON/SQLite CLI pack." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#data-pipeline-automation" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "python-automation" --add-topic "cli-tools" --add-topic "python"

gh repo edit abdelrahmanabuzed-onepice/web-scraping-lead-intel `
  --description "[Archived] Legacy 10-tool Python web extraction and SEO audit CLI pack." `
  --homepage "https://abdelrahmanabuzed-onepice.github.io/#web-scraping-lead-intel" `
  --add-topic "archived" --add-topic "consolidated" --add-topic "seo" --add-topic "json-ld" --add-topic "python"
