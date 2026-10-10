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
include disable-common.inc
include disable-programs.inc

# The home directory is a tmpfs with only the paths below visible, so Ghidra can neither read
# nor write anything else in it - the same shape dev-util/claude-code-firejail uses. Samples
# elsewhere on the filesystem stay readable, /tmp is private (private-tmp below), and a sample
# that lives in the home has to be under Downloads or Projects/ghidra. Whitelisting the
# nested path mounts the tmpfs on ~/Projects, so its other entries are hidden too.
# Visible so a sample can be analysed where it landed, but read-only: a tool whose job is
# parsing hostile input has no business writing into Downloads. claude.profile does the same
# for shell rc files. Drop these three lines if you would rather not see it at all.
noblacklist ${HOME}/Downloads
whitelist ${HOME}/Downloads
read-only ${HOME}/Downloads
noblacklist ${HOME}/Projects/ghidra
whitelist ${HOME}/Projects/ghidra
mkdir ${HOME}/.config/ghidra
noblacklist ${HOME}/.config/ghidra
whitelist ${HOME}/.config/ghidra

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
