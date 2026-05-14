# Firejail profile for hermes-agent
# Description: Sandbox profile for Hermes Agent CLI
#
# Hermes Agent is a self-improving AI agent that needs:
# - Network access (API calls)
# - Shell access (runs commands)
# - Git access (reads repos)
# - Project directory access
#
# SECURITY: Blocks home directory modification, restricts to Projects

# =============================================================================
# PRIVATE DEVICES
# =============================================================================

private-dev
private-tmp

# NOTE: Do NOT add any whitelist /dev/* directives here.
# private-dev creates a minimal devtmpfs that already includes ALSA devices
# on this system. Adding whitelist bind-mounts on /dev paths breaks the
# mount namespace and causes "Host is down" ALSA errors.

# =============================================================================
# PERSISTENT LOCAL / GLOBAL OVERRIDES
# =============================================================================

include hermes.local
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

mkdir ${HOME}/.hermes
noblacklist ${HOME}/.hermes
whitelist ${HOME}/.hermes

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

# Allow whisper model cache
mkdir ${HOME}/.cache/whisper
noblacklist ${HOME}/.cache/whisper
whitelist ${HOME}/.cache/whisper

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
netfilter /etc/firejail/hermes.netfilter

# DBus
dbus-user none
dbus-system none

# =============================================================================
# ENVIRONMENT
# =============================================================================

env HERMES_SANDBOX=1
