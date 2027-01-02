"""Verify profile README, metadata sync script, and docs hygiene against audit constraints."""

from __future__ import annotations

import json
import pathlib
import re
import shutil
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parent.parent

STALE_DOCS_FILES = (
    "docs/index.html",
    "docs/robots.txt",
    "docs/sitemap.xml",
    "docs/llms.txt",
    "docs/og-cover.svg",
)

FORBIDDEN_PATTERNS = (
    r"PCMan[- ]v3",
    r"PCMan v3\.0",
    r"PE/ELF/APK",
    r"YARA/LSASS",
    r"\b5 standalone\b",
    r"\$50\+",
    r"-W error",
    r"img\.shields\.io/badge/[^\s)]*%(?:D8|D9)",
)

EXPECTED_ACTIVE_COUNTS = {
    "PCMan": "`167` xUnit",
    "PCMan.Linux": "`52` xUnit",
    "netsentinel-command": "`84` Pytest",
    "localai-bench-studio": "`48` Pytest",
    "rproxy-sentinel": "`52` Pytest",
    "logpulse-forensics": "`69` Pytest",
    "qa-playwright-api-starter": "`36` Pytest",
    "bughunter-ai": "`133` Pytest",
    "daily-automations": "`226` Pytest",
    "ai-roundtable-cf": "`80` Vitest + `13` Pytest",
    "anime-tray-companion": "`16` Pytest",
    "windows-forensics-toolkit": "`43` Pytest",
    "network-intel-suite": "`43` Pytest",
    "reverse-engineering-triage": "`45` Pytest",
    "pdf-document-utilities": "`42` Pytest",
    "mcp-shield": "`41` Go",
    "arabpos-bridge": "`38` Go",
    "fatorasnap": "`44` Pytest",
}

EXPECTED_ARCHIVED_REPOS = (
    "100-python-automation-arsenal",
    "everyday-dev-tools",
    "local-ai-prompt-toolkit",
    "network-protocol-auditor",
    "blue-team-defense-toolkit",
    "recon-osint-arsenal",
    "sysadmin-telemetry-toolkit",
    "developer-velocity-suite",
    "data-pipeline-automation",
    "web-scraping-lead-intel",
)

EXPECTED_SCREENSHOTS = (
    "https://raw.githubusercontent.com/abdelrahmanabuzed-onepice/PCMan/main/docs/screenshots/dashboard.png",
    "https://raw.githubusercontent.com/abdelrahmanabuzed-onepice/netsentinel-command/main/docs/screenshots/hud_desktop.png",
    "https://raw.githubusercontent.com/abdelrahmanabuzed-onepice/localai-bench-studio/main/docs/screenshots/hud_desktop.png",
    "https://raw.githubusercontent.com/abdelrahmanabuzed-onepice/rproxy-sentinel/main/docs/screenshots/dashboard.png",
    "https://raw.githubusercontent.com/abdelrahmanabuzed-onepice/logpulse-forensics/main/docs/screenshots/report_hud.png",
    "https://raw.githubusercontent.com/abdelrahmanabuzed-onepice/qa-playwright-api-starter/main/docs/screenshots/tracker_desktop.png",
    "https://raw.githubusercontent.com/abdelrahmanabuzed-onepice/bughunter-ai/main/docs/screenshots/security_report.png",
    "https://raw.githubusercontent.com/abdelrahmanabuzed-onepice/daily-automations/main/docs/screenshots/daily_hub.png",
)

EXPECTED_DEMO_LINKS = (
    "https://abdelrahmanabuzed-onepice.github.io/work/",
    "https://abdelrahmanabuzed-onepice.github.io/demos/stockroom/",
)

ALL_25_REPOS = (
    "abdelrahmanabuzed-onepice",
    "abdelrahmanabuzed-onepice.github.io",
    *EXPECTED_ACTIVE_COUNTS.keys(),
    *EXPECTED_ARCHIVED_REPOS,
)


def check_no_stale_mirrors(errors: list[str]) -> None:
    for rel in STALE_DOCS_FILES:
        if (ROOT / rel).exists():
            errors.append(f"Stale duplicated site file still present: {rel}")


def check_text_files(errors: list[str]) -> None:
    readme_text = (ROOT / "README.md").read_text(encoding="utf-8")
    changelog_path = ROOT / "CHANGELOG.md"
    if not changelog_path.exists():
        errors.append("Missing CHANGELOG.md")
        changelog_text = ""
    else:
        changelog_text = changelog_path.read_text(encoding="utf-8")

    ps1_text = (ROOT / "docs" / "apply_github_seo.ps1").read_text(encoding="utf-8")
    indexnow_text = (ROOT / "docs" / "indexnow_payload.json").read_text(encoding="utf-8")

    # Enforce absence of legacy contradictions in README & PS1 (changelog documents what was removed).
    for name, content in (
        ("README.md", readme_text),
        ("docs/apply_github_seo.ps1", ps1_text),
        ("docs/indexnow_payload.json", indexnow_text),
    ):
        for pat in FORBIDDEN_PATTERNS:
            if re.search(pat, content):
                errors.append(f"{name}: forbidden stale pattern matched: {pat}")

    for repo, marker in EXPECTED_ACTIVE_COUNTS.items():
        if repo not in readme_text:
            errors.append(f"README.md missing active repo: {repo}")
        if marker not in readme_text:
            errors.append(f"README.md missing verified count marker {marker!r} for {repo}")

    for repo in EXPECTED_ARCHIVED_REPOS:
        if repo not in readme_text:
            errors.append(f"README.md missing archived repo disclosure: {repo}")

    for url in EXPECTED_SCREENSHOTS + EXPECTED_DEMO_LINKS:
        if url not in readme_text:
            errors.append(f"README.md missing required media/demo link: {url}")

    # Verify local markdown relative links resolve if any exist.
    for md_name, md_content in (("README.md", readme_text), ("CHANGELOG.md", changelog_text)):
        for match in re.finditer(r"\[[^\]]+\]\(([^)]+)\)", md_content):
            target = match.group(1).strip()
            if target.startswith(("http://", "https://", "mailto:", "#")):
                continue
            rel_path = target.split("#", 1)[0]
            if rel_path and not (ROOT / rel_path).exists():
                errors.append(f"{md_name}: broken local markdown target {target!r}")


def check_indexnow(errors: list[str]) -> None:
    payload_path = ROOT / "docs" / "indexnow_payload.json"
    data = json.loads(payload_path.read_text(encoding="utf-8"))
    if data.get("host") != "abdelrahmanabuzed-onepice.github.io":
        errors.append("indexnow_payload.json host mismatch")
    urls = data.get("urlList", [])
    for expected in (
        "https://abdelrahmanabuzed-onepice.github.io/",
        "https://abdelrahmanabuzed-onepice.github.io/work/",
        "https://abdelrahmanabuzed-onepice.github.io/demos/stockroom/",
        "https://abdelrahmanabuzed-onepice.github.io/llms.txt",
    ):
        if expected not in urls:
            errors.append(f"indexnow_payload.json missing URL: {expected}")


def check_apply_seo_ps1(errors: list[str]) -> None:
    ps1_path = ROOT / "docs" / "apply_github_seo.ps1"
    ps1_text = ps1_path.read_text(encoding="utf-8")

    # Join line continuations to verify per-repo commands accurately.
    logical = ps1_text.replace("`\r\n", " ").replace("`\n", " ")
    blocks: dict[str, str] = {}
    for line in logical.splitlines():
        m = re.match(r"^\s*gh\s+repo\s+edit\s+abdelrahmanabuzed-onepice/([^\s]+)\s+(.*)$", line)
        if m:
            blocks[m.group(1)] = m.group(2)

    if len(blocks) != 30:
        errors.append(f"apply_github_seo.ps1 expected 30 gh repo edit commands, found {len(blocks)}")

    for repo in ALL_25_REPOS:
        if repo not in blocks:
            errors.append(f"apply_github_seo.ps1 missing repo: {repo}")

    for repo in EXPECTED_ARCHIVED_REPOS:
        cmd = blocks.get(repo, "")
        if "[Archived]" not in cmd:
            errors.append(f"apply_github_seo.ps1 archived repo {repo} missing [Archived] description prefix")

    pcman_cmd = blocks.get("PCMan", "")
    if re.search(r'--add-topic\s+"(?:avalonia|linux)"', pcman_cmd):
        errors.append("apply_github_seo.ps1 PCMan still adds avalonia/linux topic")

    pcman_linux_cmd = blocks.get("PCMan.Linux", "")
    if re.search(r'--add-topic\s+"(?:wpf-ui|windows)"', pcman_linux_cmd):
        errors.append("apply_github_seo.ps1 PCMan.Linux still adds wpf-ui/windows topic")

    local_prompt_cmd = blocks.get("local-ai-prompt-toolkit", "")
    if re.search(r'--add-topic\s+"fastapi"', local_prompt_cmd):
        errors.append("apply_github_seo.ps1 local-ai-prompt-toolkit still adds fastapi topic")

    re_triage_cmd = blocks.get("reverse-engineering-triage", "")
    if re.search(r'--add-topic\s+"(?:elf-analysis|apk-analysis)"', re_triage_cmd):
        errors.append("apply_github_seo.ps1 reverse-engineering-triage still adds elf-analysis/apk-analysis topic")

    powershell_exe = shutil.which("powershell") or shutil.which("pwsh")
    if powershell_exe:
        ps_check = (
            "$errs = $null; "
            f"[void][System.Management.Automation.Language.Parser]::ParseFile('{str(ps1_path)}', [ref]$null, [ref]$errs); "
            "if ($errs -and $errs.Count -gt 0) { $errs | ForEach-Object { Write-Error $_.Message }; exit 1 }"
        )
        proc = subprocess.run(
            [powershell_exe, "-NoProfile", "-Command", ps_check],
            capture_output=True,
            text=True,
            check=False,
        )
        if proc.returncode != 0:
            errors.append(f"PowerShell AST parse failed: {proc.stderr.strip() or proc.stdout.strip()}")


def main() -> int:
    errors: list[str] = []
    check_no_stale_mirrors(errors)
    check_text_files(errors)
    check_indexnow(errors)
    check_apply_seo_ps1(errors)

    if errors:
        for err in errors:
            print(f"FAIL: {err}", file=sys.stderr)
        return 1

    print(
        "PASS: abdelrahmanabuzed-onepice verified "
        f"(18 active + 10 archived + 2 hub/profile = 30 repos, 0 stale mirrors, valid PS1 AST & IndexNow JSON)."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
