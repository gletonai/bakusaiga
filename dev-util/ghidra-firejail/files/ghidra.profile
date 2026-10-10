# Firejail profile for Ghidra
# This file is overwritten after every install/update
# Persistent local customizations
include ghidra.local
# Persistent global definitions
include globals.local

# Ghidra keeps its settings, caches and installed extensions under XDG_CONFIG_HOME, and is
# normally pointed at hostile input, so it is confined to one directory of its own.
env XDG_CONFIG_HOME=${HOME}/Projects/ghidra/config

noblacklist ${HOME}/Projects/ghidra

include disable-common.inc
include disable-programs.inc

# A sample to analyse can live anywhere, so reading stays open, but only
# ~/Projects/ghidra is writable; disable-common.inc still hides the sensitive paths.
read-only ${HOME}
read-write ${HOME}/Projects/ghidra

caps.drop all
netfilter
nodvd
nogroups
noinput
nonewprivs
noroot
notv
nou2f
novideo
protocol unix,inet,inet6
seccomp

private-cache
private-dev
private-tmp
restrict-namespaces
