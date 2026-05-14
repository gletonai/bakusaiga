# Firejail profile for claude-code
# Description: Sandbox profile for Claude Code CLI
#
# Claude Code is an interactive AI agent that needs:
# - Network access (API calls to Anthropic)
# - Shell access (runs user commands)
# - Git access (reads and writes repos)
# - Project directory access
# - Read access to ~/.claude configuration
#
# SECURITY: Blocks home directory modification, restricts to Projects and .claude

# =============================================================================
# PRIVATE DEVICES
# =============================================================================

private-dev
private-tmp

# =============================================================================
# PERSISTENT LOCAL / GLOBAL OVERRIDES
# =============================================================================

include claude.local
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

# Allow claude config, history, and state
mkdir ${HOME}/.claude
noblacklist ${HOME}/.claude
whitelist ${HOME}/.claude
mkfile ${HOME}/.claude.json
noblacklist ${HOME}/.claude.json
whitelist ${HOME}/.claude.json
mkdir ${HOME}/.config/claude
noblacklist ${HOME}/.config/claude
whitelist ${HOME}/.config/claude
mkdir ${HOME}/.config/claude-code
noblacklist ${HOME}/.config/claude-code
whitelist ${HOME}/.config/claude-code
mkdir ${HOME}/.claude-code
noblacklist ${HOME}/.claude-code
whitelist ${HOME}/.claude-code
mkdir ${HOME}/.claude-data
noblacklist ${HOME}/.claude-data
whitelist ${HOME}/.claude-data
mkdir ${HOME}/.claude-json
noblacklist ${HOME}/.claude-json
whitelist ${HOME}/.claude-json

# Allow git config for repo access
mkfile ${HOME}/.gitconfig
noblacklist ${HOME}/.gitconfig
whitelist ${HOME}/.gitconfig

# Allow API keys and config
mkdir ${HOME}/.anthropic
noblacklist ${HOME}/.anthropic
whitelist ${HOME}/.anthropic

mkdir ${HOME}/.openai
noblacklist ${HOME}/.openai
whitelist ${HOME}/.openai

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

# Network access
netfilter /etc/firejail/claude.netfilter

# DBus
dbus-user none
dbus-system none

# =============================================================================
# ENVIRONMENT
# =============================================================================

env CLAUDE_SANDBOX=1
