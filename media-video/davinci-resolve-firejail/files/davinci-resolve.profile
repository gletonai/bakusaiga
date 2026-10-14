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

# Note on whitelist: this profile deliberately does not use it for anything under the
# home directory. Whitelisting a path inside $HOME makes firejail swap the whole home
# out for a tmpfs with only the whitelisted entries visible, which would hide the
# projects and footage the application exists to work on. Media is restricted with
# read-only and read-write instead, which enforces the same policy and leaves the rest
# of the home alone.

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

# CUDA keeps its JIT and device caches here. Without this the driver recompiles its
# kernels on every start, which is exactly the kind of slowdown a sandbox gets blamed
# for.
noblacklist ${HOME}/.nv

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

# --- Media ------------------------------------------------------------------
# Read-only, plus one writable project directory. Resolve writes sidecar files and a
# "Resolve Data" folder next to footage, so anything it should be able to write to has
# to live under resolve-projects; footage you only read can sit anywhere else.
noblacklist ${HOME}/Videos
read-only ${HOME}/Videos

noblacklist ${HOME}/Videos/resolve-projects
read-write ${HOME}/Videos/resolve-projects

# Removable and network media, read-only. Comment out any you would rather Resolve
# could not see at all.
noblacklist /media
read-only /media

noblacklist /mnt
read-only /mnt

noblacklist /run/media
read-only /run/media

# --- User data --------------------------------------------------------------
# Configs, logs and project databases. script.getlogs.v4 documents ~/.local/share/
# DaVinciResolve as the application support directory, and BMD_RESOLVE_SUPPORT_DIR,
# BMD_RESOLVE_CONFIG_DIR and BMD_RESOLVE_LOGS_DIRS can move it.
noblacklist ${HOME}/.local/share/DaVinciResolve
mkdir ${HOME}/.local/share/DaVinciResolve

# --- Desktop integration ----------------------------------------------------
# xdg-desktop-portal, for the file chooser and for open-with.
ignore dbus-user none
dbus-user filter
dbus-user.talk org.freedesktop.portal.Desktop
dbus-user.talk org.freedesktop.portal.FileChooser
dbus-user.talk org.freedesktop.portal.OpenURI

noblacklist ${HOME}/.config/mimeapps.list
mkfile ${HOME}/.config/mimeapps.list

# --- Hardening --------------------------------------------------------------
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
