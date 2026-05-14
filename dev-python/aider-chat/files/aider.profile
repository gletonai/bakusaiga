# Firejail profile for aider-chat
# Description: Sandbox profile for Aider AI pair programming
#
# Aider needs:
# - Network access (LLM APIs, GitHub)
# - Shell access (runs git, tests, etc.)
# - Git access (reads/writes repos)
# - Editor access (opens files)
# - Project directory access
#
# SECURITY: Restricts to Projects directory, blocks sensitive files

# Persistent local customizations
include aider.local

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

# Allow editors that aider may invoke
noblacklist ${PATH}/*vim*
noblacklist ${PATH}/*emacs*
noblacklist ${PATH}/nano*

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

mkdir ${HOME}/.aider
whitelist ${HOME}/.aider
mkfile ${HOME}/.aider.conf.yml
whitelist ${HOME}/.aider.conf.yml

# Allow editor configs
noblacklist ${HOME}/.vim*
whitelist ${HOME}/.vim*

noblacklist ${HOME}/.emacs*
whitelist ${HOME}/.emacs*

noblacklist ${HOME}/.config/nvim
whitelist ${HOME}/.config/nvim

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
netfilter /etc/firejail/aider.netfilter

# DBus
dbus-user none
dbus-system none

# =============================================================================
# ENVIRONMENT
# =============================================================================

env AIDER_SANDBOX=1
