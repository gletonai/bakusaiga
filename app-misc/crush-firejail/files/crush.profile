# Firejail profile for crush
# Description: Sandbox profile for the Crush terminal AI agent
#
# Crush is an interactive AI agent that needs:
# - Network access (model APIs, remote MCP servers)
# - Shell access (runs user commands)
# - Git access (reads and writes repositories)
# - Language servers (LSP over stdio)
# - Project directory access
# - Config, session and cache directories under $HOME
#
# SECURITY: home is read-only apart from the whitelisted paths below, and
# disable-exec.inc makes everything under $HOME non-executable.

# =============================================================================
# PRIVATE DEVICES
# =============================================================================

private-dev
private-tmp

# =============================================================================
# PERSISTENT LOCAL / GLOBAL OVERRIDES
# =============================================================================

include crush.local
include globals.local

# =============================================================================
# ALLOW SHELLS, COMPILERS, NODE AND PYTHON — before disable-*.inc
# =============================================================================

include allow-bin-sh.inc
include allow-common-devel.inc
include allow-nodejs.inc
include allow-python3.inc

# Paths that disable-programs.inc blacklists but this sandbox needs must be
# re-allowed *before* the include: noblacklist only cancels blacklist
# directives that follow it (firejail-profile(5)), never ones already read.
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
# ALLOW PROJECT DIRECTORIES
# =============================================================================

noblacklist ${HOME}/Downloads
whitelist ${HOME}/Downloads

noblacklist ${HOME}/Projects
whitelist ${HOME}/Projects

# Crush config (crush.json, crushrc, CRUSH.md, themes), global data and cache
mkdir ${HOME}/.config/crush
noblacklist ${HOME}/.config/crush
whitelist ${HOME}/.config/crush

mkdir ${HOME}/.local/share/crush
noblacklist ${HOME}/.local/share/crush
whitelist ${HOME}/.local/share/crush

mkdir ${HOME}/.cache/crush
noblacklist ${HOME}/.cache/crush
whitelist ${HOME}/.cache/crush

# Allow git config for repo access
mkfile ${HOME}/.gitconfig
noblacklist ${HOME}/.gitconfig
whitelist ${HOME}/.gitconfig

# Allow GitHub CLI config and credentials (gh). Create it on the host with
# "gh auth login"; firejail skips the whitelist if the path does not exist.
# The matching noblacklist is in the ALLOW section above, before the includes.
whitelist ${HOME}/.config/gh

# Allow API keys and provider config
mkdir ${HOME}/.anthropic
noblacklist ${HOME}/.anthropic
whitelist ${HOME}/.anthropic

mkdir ${HOME}/.openai
noblacklist ${HOME}/.openai
whitelist ${HOME}/.openai

# =============================================================================
# MIME / XDG DEFAULT APPLICATIONS
# =============================================================================

# Allow XDG MIME/default-application lookups so xdg-mime, xdg-open,
# and any spawned editor/browser can resolve the user's real defaults
# instead of a stale system fallback.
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
# 512M blocked legitimately large local artifacts produced by shell tools the
# agent runs. 16G keeps it in step with rlimit-as above, so neither limit is
# the arbitrary one, and still stops a runaway well short of filling a volume.
rlimit-fsize 17179869184

# Network access
netfilter /etc/firejail/crush.netfilter

# DBus
dbus-user none
dbus-system none

# =============================================================================
# ENVIRONMENT
# =============================================================================

env CRUSH_SANDBOX=1
