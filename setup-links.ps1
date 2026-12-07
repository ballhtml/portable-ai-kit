# Create symlinks on Windows so GEMINI.md, CLAUDE.md, and .cursorrules point to AGENTS.md
# Fallback: if Symlink fails (e.g., Developer Mode off), keeps pointer files intact.

$ErrorActionPreference = "Stop"
$target = "AGENTS.md"
$links = @("GEMINI.md", "CLAUDE.md", ".cursorrules")

if (-not (Test-Path $target)) {
    Write-Error "AGENTS.md not found in current directory."
    exit 1
}

foreach ($link in $links) {
    try {
        if (Test-Path $link) {
            Remove-Item $link -Force
        }
        New-Item -ItemType SymbolicLink -Path $link -Target $target -ErrorAction Stop | Out-Null
        Write-Host "Linked $link -> $target" -ForegroundColor Green
    } catch {
        Set-Content -Path $link -Value "Read and strictly follow ./AGENTS.md and any relevant skills under ./.agents/skills/." -Encoding UTF8
        Write-Warning "Symlink not permitted for $link (enable Windows Developer Mode or run as Admin). Wrote pointer file instead."
    }
}
