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

# =============================================================================
# Compiler toolchain — noblacklist BEFORE disable-*.inc, exact same globs
# =============================================================================

noblacklist ${PATH}/gcc*
noblacklist ${PATH}/g++*
noblacklist ${PATH}/c++*
noblacklist ${PATH}/cpp*
noblacklist ${PATH}/cc
noblacklist ${PATH}/ld
noblacklist ${PATH}/as
noblacklist ${PATH}/make
noblacklist ${PATH}/*-gcc*
noblacklist ${PATH}/*-g++*

# Allow Node.js (Codex has a JS REPL and may spawn node/npm)
noblacklist ${PATH}/node
noblacklist ${PATH}/npm
noblacklist ${PATH}/npx
noblacklist /usr/include/node

# =============================================================================
# ALLOW SHELLS, PYTHON — also before disable-*.inc
# =============================================================================

include allow-bin-sh.inc
include allow-common-devel.inc
include allow-python3.inc

# =============================================================================
# SECURITY RESTRICTIONS — broad blacklists after noblacklist/allow
# =============================================================================

include disable-common.inc
include disable-devel.inc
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

# Allow npm config/cache (JS tooling)
mkdir ${HOME}/.npm
noblacklist ${HOME}/.npm
whitelist ${HOME}/.npm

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
