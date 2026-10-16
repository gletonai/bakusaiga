# Firejail profile for the Blackmagic RAW Player
# This file is overwritten after every install/update
# Persistent local customizations
include blackmagicraw-player.local
# Persistent global definitions
include globals.local

include disable-common.inc

# --- GPU, display and CUDA ---------------------------------------------------
# Playback is GPU decoded.
ignore no3d

whitelist /dev/dri/card*
whitelist /dev/dri/renderD*
whitelist /dev/nvidia*
whitelist /dev/nvidiactl

noblacklist /dev/dri
noblacklist /dev/nvidia*

# --- Audio ------------------------------------------------------------------
# RAW clips carry audio.
noblacklist /dev/snd
whitelist /dev/snd

# --- Application tree and shared data ---------------------------------------
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

noblacklist /var/BlackmagicDesign
whitelist /var/BlackmagicDesign

# --- The home directory -----------------------------------------------------
# Whitelisting inside $HOME turns the whole home into a temporary filesystem, so the
# player sees these directories and nothing else of yours. It is handed a clip path by the
# file manager, so the clip has to be under one of them; ~/Videos and ~/Music are the ones
# that count, and the removable media below are covered too.
noblacklist ${HOME}/Videos
whitelist ${HOME}/Videos
read-only ${HOME}/Videos

noblacklist ${HOME}/Music
whitelist ${HOME}/Music
read-only ${HOME}/Music

# CUDA's JIT and device caches, so decoding does not recompile kernels every start.
noblacklist ${HOME}/.nv
whitelist ${HOME}/.nv

# Removable and network media, read-only, outside the home so the temporary home leaves
# them alone. Read-only and not whitelisted, because whitelisting privitises the top
# directory - /run/media would take /run with it, and that is where the display and audio
# sockets live.
noblacklist /media
read-only /media

noblacklist /mnt
read-only /mnt

noblacklist /run/media
read-only /run/media

# --- Hardening --------------------------------------------------------------
# No output of its own, so nothing writable in the home beyond the CUDA cache above.
# nogroups is deliberately absent, as in the editor profile: the GPU nodes and the sound
# devices are group-owned, and on a machine where firejail honours nogroups - one with
# logind and without an NVIDIA card - dropping the supplementary groups takes them away and
# playback fails to get a GL context.
caps.drop all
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
