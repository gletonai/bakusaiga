# Firejail profile for the Blackmagic RAW Speed Test
# This file is overwritten after every install/update
# Persistent local customizations
include blackmagicraw-speedtest.local
# Persistent global definitions
include globals.local

include disable-common.inc

# A benchmark: it measures GPU and CPU decode throughput against the profile.braw clip
# that ships beside the binary, and reads nothing of yours. That makes it the one
# application here that can be locked down hardest, so it is.

# --- GPU and display --------------------------------------------------------
ignore no3d

whitelist /dev/dri/card*
whitelist /dev/dri/renderD*
whitelist /dev/nvidia*
whitelist /dev/nvidiactl

noblacklist /dev/dri
noblacklist /dev/nvidia*

# --- Application tree -------------------------------------------------------
# The reference clip and its configuration live in the application tree.
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

# --- The home directory -----------------------------------------------------
# The single home path it has any use for. Whitelisting it is also what reduces the whole
# home to a temporary filesystem holding just this directory, which for a benchmark with
# nothing to keep is the right outcome: no browser profiles, no documents, nothing.
noblacklist ${HOME}/.nv
whitelist ${HOME}/.nv

# --- Hardening --------------------------------------------------------------
# No media, no audio and no reason to write anything: it consumes the clip that ships with
# it and reports a number. nogroups is deliberately absent even so, because the benchmark is
# measuring the GPU and the GPU nodes are group-owned: firejail ignores nogroups on an
# NVIDIA card, but on a logind machine with an AMD or Intel one it would leave the benchmark
# unable to open the device it exists to measure.
caps.drop all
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
