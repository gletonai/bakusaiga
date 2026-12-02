# Firejail profile for codex
# Description: Sandbox profile for OpenAI Codex CLI
#
# Codex is an AI-powered coding agent that needs:
# - Network access (API calls to OpenAI / platform)
# - Shell access (runs commands, builds, installs)
# - Git access (reads and writes repos)
# - Project directory access
# - TUI terminal access (ratatui/crossterm)
#
# SECURITY: Blocks home directory modification, restricts to Projects and .codex

# Persistent local customizations
include codex.local

# Persistent global definitions
include globals.local

# Allow Node.js (Codex has a JS REPL and may spawn node/npm)
noblacklist ${PATH}/node
noblacklist ${PATH}/npm
noblacklist ${PATH}/npx
noblacklist /usr/include/node

# =============================================================================
# ALLOW SHELLS, PYTHON — before disable-*.inc
# =============================================================================

include allow-bin-sh.inc
include allow-common-devel.inc
include allow-python3.inc

# Paths that disable-programs.inc blacklists but this sandbox needs must be
# re-allowed *before* the include: noblacklist only cancels blacklist
# directives that follow it (firejail-profile(5)), never ones already read.
noblacklist ${HOME}/.npm
noblacklist ${HOME}/.config/gh

# =============================================================================
# SECURITY RESTRICTIONS — broad blacklists after noblacklist/allow
# =============================================================================

include disable-common.inc
include disable-exec.inc
include disable-interpreters.inc
include disable-programs.inc
include disable-x11.inc

# Block firejail config escape
blacklist ${HOME}/.config/firejail

# Block sensitive directories
blacklist ${HOME}/.gnupg
blacklist ${HOME}/.password-store
blacklist ${HOME}/.ssh
blacklist ${HOME}/.mozilla
blacklist ${HOME}/.config/chromium
blacklist ${HOME}/.config/google-chrome

# =============================================================================
# ALLOW PROJECT DIRECTORIES (tmpfs home, only whitelisted paths visible)
# =============================================================================

noblacklist ${HOME}/Downloads
whitelist ${HOME}/Downloads

noblacklist ${HOME}/Projects
whitelist ${HOME}/Projects

# Allow codex config, skills, plugins, and auth storage
mkdir ${HOME}/.codex
noblacklist ${HOME}/.codex
whitelist ${HOME}/.codex

# Allow OpenAI API key storage
mkdir ${HOME}/.openai
noblacklist ${HOME}/.openai
whitelist ${HOME}/.openai

# Allow npm config/cache (JS tooling). The matching noblacklist is above,
# before the includes.
mkdir ${HOME}/.npm
whitelist ${HOME}/.npm

# Allow git config for repo access
mkfile ${HOME}/.gitconfig
noblacklist ${HOME}/.gitconfig
whitelist ${HOME}/.gitconfig

# Allow GitHub CLI config and credentials (gh). Create it on the host with
# "gh auth login"; firejail skips the whitelist if the path does not exist.
# The matching noblacklist is above, before the includes.
whitelist ${HOME}/.config/gh

# =============================================================================
# MIME / XDG DEFAULT APPLICATIONS
# =============================================================================

# Allow XDG MIME/default-application lookups so xdg-mime, xdg-open,
# and any spawned editor/browser can resolve the user's real defaults
# instead of a stale system fallback (e.g. codium.desktop).
noblacklist ${HOME}/.config/mimeapps.list
mkfile ${HOME}/.config/mimeapps.list
whitelist ${HOME}/.config/mimeapps.list

noblacklist ${HOME}/.local/share/applications
mkdir ${HOME}/.local/share/applications
whitelist ${HOME}/.local/share/applications

# Keep system desktop files and MIME cache visible
noblacklist /usr/share/applications
noblacklist /usr/share/mime

# Shell configs (visible but read-only per directives below)
whitelist ${HOME}/.bashrc
whitelist ${HOME}/.bash_profile
whitelist ${HOME}/.zshrc


# =============================================================================
# READ-ONLY PROTECTION
# =============================================================================

read-only ${HOME}/.bashrc
read-only ${HOME}/.bash_profile
read-only ${HOME}/.zshrc
read-only ${HOME}/.gitconfig

# System development paths — read-only
read-only /usr/include
read-only /usr/local/include
read-only /usr/src
read-only /usr/local/src
read-only /usr/lib
read-only /usr/libexec
# =============================================================================
# SECURITY HARDENING
# =============================================================================

caps.drop all
nodvd
noinput
nonewprivs
noroot
notv
nou2f
protocol unix,inet,inet6
seccomp
restrict-namespaces

# Resource limits
rlimit-cpu 3600
rlimit-as 17179869184
rlimit-nofile 32768
rlimit-nproc 2048
rlimit-fsize 536870912

private-dev
private-tmp

# Network access
netfilter /etc/firejail/codex.netfilter

# DBus
dbus-user none
dbus-system none

# =============================================================================
# ENVIRONMENT
# =============================================================================

env CODEX_SANDBOX=1
