# Firejail profile for the Blackmagic RAW Player
# This file is overwritten after every install/update
# Persistent local customizations
include blackmagicraw-player.local
# Persistent global definitions
include globals.local

include disable-common.inc

# Opens .braw clips passed on the command line or from the file manager, so any path
# handed to it has to stay readable; nothing under the home is whitelisted, for the same
# reason as davinci-resolve.profile.

# --- GPU, display and CUDA ---------------------------------------------------
# Playback is GPU decoded.
ignore no3d

whitelist /dev/dri/card*
whitelist /dev/dri/renderD*
whitelist /dev/nvidia*
whitelist /dev/nvidiactl

noblacklist /dev/dri
noblacklist /dev/nvidia*

noblacklist ${HOME}/.nv

# --- Audio ------------------------------------------------------------------
# RAW clips carry audio.
noblacklist /dev/snd
whitelist /dev/snd

# --- Application tree and shared data ---------------------------------------
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

noblacklist /var/BlackmagicDesign
whitelist /var/BlackmagicDesign

# --- Hardening --------------------------------------------------------------
# No read-only media rule here: the player only ever reads, so granting it write access
# to a clip would only matter if the decoder were broken.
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

private-dev
private-tmp
restrict-namespaces
