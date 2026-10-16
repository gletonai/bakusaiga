# Firejail profile for the Fairlight Studio Utility
# This file is overwritten after every install/update
# Persistent local customizations
include fairlight-studio-utility.local
# Persistent global definitions
include globals.local

include disable-common.inc

# This configures Fairlight consoles, panels and desktops, which it reaches over the network
# - it links avahi-client and dns_sd for discovery - and over USB. It is therefore the one
# profile here that wants the network left open and raw devices handed to it, so it is
# shaped like davinci-control-panels.profile rather than like the editor.

# --- GPU and display --------------------------------------------------------
# Qt Quick application, so it renders through OpenGL.
ignore no3d

whitelist /dev/dri/card*
whitelist /dev/dri/renderD*
whitelist /dev/nvidiactl

noblacklist /dev/dri
noblacklist /dev/nvidia*

# --- Panels ----------------------------------------------------------------
# The consoles and the desktop units are USB devices. The udev rules that make them
# group-writable come with USE=panels on media-video/davinci-resolve.
noblacklist /dev/hidraw*
whitelist /dev/hidraw*

noblacklist /dev/bus/usb
whitelist /dev/bus/usb

# --- Application tree and shared data ---------------------------------------
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

noblacklist /var/BlackmagicDesign
whitelist /var/BlackmagicDesign

# --- The home directory -----------------------------------------------------
# A temporary home outright: a tool for configuring hardware has nothing to read in yours,
# and it is not asked for one. Anything it turns out to keep belongs in the .local.
private

# --- Hardening --------------------------------------------------------------
# noinput is deliberately absent, because reading the panels is the job, and so is nogroups:
# the udev rules give the devices to the resolve group, and the install tree's writable
# directories are group-owned by it too.
caps.drop all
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
