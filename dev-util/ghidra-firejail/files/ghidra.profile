# Firejail profile for Ghidra
# This file is overwritten after every install/update
# Persistent local customizations
include ghidra.local
# Persistent global definitions
include globals.local

# firejail's env directive does not expand ${HOME}, so it cannot redirect XDG_CONFIG_HOME
# to a path under the home: Ghidra then rejects it as not absolute. Its settings therefore
# stay in ~/.config/ghidra, which is permitted below. Anyone who wants them under
# ~/Projects/ghidra instead can symlink ~/.config/ghidra to ~/Projects/ghidra/config.
noblacklist ${HOME}/.config/ghidra
noblacklist ${HOME}/Projects/ghidra

include disable-common.inc
include disable-programs.inc

# A sample to analyse can live anywhere, so reading stays open, but only
# ~/Projects/ghidra is writable; disable-common.inc still hides the sensitive paths.
read-only ${HOME}
read-write ${HOME}/.config/ghidra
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
