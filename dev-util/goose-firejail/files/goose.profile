# Firejail profile for goose
# Description: Sandbox profile for the goose AI agent CLI
#
# goose is an extensible AI agent that needs:
# - Network access (model providers, remote MCP servers)
# - Shell access (runs commands and recipes)
# - Git access (reads and writes repositories)
# - MCP extension servers (stdio, plus HTTP/SSE for remote ones)
# - Project directory access
# - Config, data, state and agent directories under $HOME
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

include goose.local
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

# goose config (config.yaml, secrets.yaml), sessions, state and logs
mkdir ${HOME}/.config/goose
noblacklist ${HOME}/.config/goose
whitelist ${HOME}/.config/goose

mkdir ${HOME}/.local/share/goose
noblacklist ${HOME}/.local/share/goose
whitelist ${HOME}/.local/share/goose

mkdir ${HOME}/.local/state/goose
noblacklist ${HOME}/.local/state/goose
whitelist ${HOME}/.local/state/goose

# Agent and plugin definitions (skills, subagents, plugins)
mkdir ${HOME}/.agents
noblacklist ${HOME}/.agents
whitelist ${HOME}/.agents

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
rlimit-fsize 536870912

# Network access
netfilter /etc/firejail/goose.netfilter

# DBus
dbus-user none
dbus-system none

# =============================================================================
# ENVIRONMENT
# =============================================================================

env GOOSE_SANDBOX=1
