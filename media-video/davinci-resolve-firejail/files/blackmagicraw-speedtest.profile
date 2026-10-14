# Firejail profile for the Blackmagic RAW Speed Test
# This file is overwritten after every install/update
# Persistent local customizations
include blackmagicraw-speedtest.local
# Persistent global definitions
include globals.local

include disable-common.inc

# A benchmark: it measures GPU and CPU decode throughput against the profile.braw clip
# that ships beside the binary, and reads nothing of yours. That makes it the one
# application here that can be locked down hard, so it is.

# --- GPU and display --------------------------------------------------------
ignore no3d

whitelist /dev/dri/card*
whitelist /dev/dri/renderD*
whitelist /dev/nvidia*
whitelist /dev/nvidiactl

noblacklist /dev/dri
noblacklist /dev/nvidia*

# The timing loop is sensitive to cache behaviour, and letting the driver keep its
# kernels compiled is the point of the exercise.
noblacklist ${HOME}/.nv

# --- Its own assets ---------------------------------------------------------
# The reference clip and its configuration live in the application tree.
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

# --- Hardening --------------------------------------------------------------
# No media, no audio and no reason to write anything: the benchmark consumes a clip
# that ships with it and reports a number.
caps.drop all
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
