# Firejail profile for DaVinci Resolve
# This file is overwritten after every install/update
# Persistent local customizations
include davinci-resolve.local
# Persistent global definitions
include globals.local

# disable-common.inc protects ~/.ssh, ~/.gnupg, browser profiles and the rest, without
# hiding the filesystem, which matters here: an editor has to read footage wherever it
# lives. disable-programs.inc is deliberately not included, because Resolve spawns its
# own helpers from /opt/davinci-resolve (BMDPanelDaemon, VstScanner, OFXLoader) and may
# open a browser to reach the Blackmagic site.
include disable-common.inc

# --- GPU, display and CUDA ---------------------------------------------------
# Resolve is little without the GPU: CUDA for compute, GL for the interface.
ignore no3d
ignore disable-mnt

whitelist /dev/dri/card*
whitelist /dev/dri/renderD*
whitelist /dev/nvidia*
whitelist /dev/nvidiactl

noblacklist /dev/dri
noblacklist /dev/nvidia*

# --- Audio (Fairlight) ------------------------------------------------------
noblacklist /dev/snd
whitelist /dev/snd

# --- Application tree and shared data ---------------------------------------
# Installed by media-video/davinci-resolve. LUT, easyDCP and .license are world-writable
# on disk and stay writable in here, which is how the vendor's installer leaves them.
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

noblacklist /var/BlackmagicDesign
whitelist /var/BlackmagicDesign

# --- The home directory -----------------------------------------------------
# Whitelisting anything inside $HOME is what makes firejail replace the whole home with a
# temporary filesystem, so from here on Resolve sees the paths below and nothing else of
# yours: no browser profiles, no documents, no keyrings beyond what disable-common.inc
# already takes away. That is the point, and the cost is that footage kept outside these
# directories is invisible - a line of its own in davinci-resolve.local brings any path
# back. This is the shape dev-util/ghidra-firejail uses.
#
# Everything below is a real directory bind-mounted into that temporary home, so the
# contents are the ones on disk.
#
# Footage, read-only. Media is something to read; the one place Resolve may write is
# resolve-projects. ~/Videos is assumed to exist, since whitelisting a directory that is
# not there mounts nothing and the application would only recreate it inside the temporary
# home - a home without one has no writable media directory at all, so add a mkdir line
# here or point resolve-projects somewhere that does exist.
noblacklist ${HOME}/Videos
whitelist ${HOME}/Videos
read-only ${HOME}/Videos

# Audio, for Fairlight, read-only for the same reason.
noblacklist ${HOME}/Music
whitelist ${HOME}/Music
read-only ${HOME}/Music

# Projects, renders, sidecar files and "Resolve Data" folders: the only writable place.
noblacklist ${HOME}/Videos/resolve-projects
whitelist ${HOME}/Videos/resolve-projects
read-write ${HOME}/Videos/resolve-projects

# Configs, logs and project databases. script.getlogs.v4 in the payload names this as the
# application support directory, and BMD_RESOLVE_SUPPORT_DIR, BMD_RESOLVE_CONFIG_DIR and
# BMD_RESOLVE_LOGS_DIRS can move it. mkdir creates it in the real home if it is not there,
# which matters because whitelisting a path that does not exist would leave the sandbox
# with nowhere to keep its settings.
noblacklist ${HOME}/.local/share/DaVinciResolve
mkdir ${HOME}/.local/share/DaVinciResolve
whitelist ${HOME}/.local/share/DaVinciResolve

# CUDA's JIT and device caches. Without this the driver recompiles its kernels on every
# start, which is exactly the kind of slowdown a sandbox gets blamed for.
noblacklist ${HOME}/.nv
whitelist ${HOME}/.nv

# --- Removable and network media --------------------------------------------
# Outside the home, so the temporary home does not touch them, and read-only as the media
# above is. Deliberately read-only rather than whitelisted: whitelisting privitises the top
# directory of the path, so whitelisting /run/media would put a temporary filesystem over
# /run and take the display, audio and session sockets with it. Nothing blacklists these in
# the first place, so read-only is both sufficient and the form upstream profiles use.
noblacklist /media
read-only /media

noblacklist /mnt
read-only /mnt

noblacklist /run/media
read-only /run/media

# --- Desktop integration ----------------------------------------------------
# xdg-desktop-portal, for the file chooser and for open-with.
ignore dbus-user none
dbus-user filter
dbus-user.talk org.freedesktop.portal.Desktop
dbus-user.talk org.freedesktop.portal.FileChooser
dbus-user.talk org.freedesktop.portal.OpenURI

noblacklist ${HOME}/.config/mimeapps.list
mkfile ${HOME}/.config/mimeapps.list
whitelist ${HOME}/.config/mimeapps.list

# --- Hardening --------------------------------------------------------------
caps.drop all
# nogroups is deliberately absent: the directories Resolve writes into are owned by the
# resolve group, so the supplementary groups have to survive into the sandbox.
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
