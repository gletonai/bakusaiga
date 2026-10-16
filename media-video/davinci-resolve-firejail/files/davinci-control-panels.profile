# Firejail profile for DaVinci Control Panels Setup
# This file is overwritten after every install/update
# Persistent local customizations
include davinci-control-panels.local
# Persistent global definitions
include globals.local

include disable-common.inc

# This one configures Blackmagic control surfaces, which means it is the profile in this
# package that needs raw device access rather than less of it. It needs no media, no audio,
# no CUDA and nothing out of your home, so everything else stays shut.

# --- The home directory -----------------------------------------------------
# There is no home path worth whitelisting here, so the temporary filesystem is asked for
# outright rather than as a side effect of a whitelist. A configuration tool for a piece of
# hardware has no business reading your documents.
private

# --- Panels and keyboards ---------------------------------------------------
# The surfaces are USB devices, and the keyboard variants also expose a hidraw node. The
# udev rules that make them writable come with USE=panels on media-video/davinci-resolve.
noblacklist /dev/hidraw*
whitelist /dev/hidraw*

noblacklist /dev/bus/usb
whitelist /dev/bus/usb

noblacklist /dev/usb
whitelist /dev/usb

# --- Display ----------------------------------------------------------------
# Qt application, so it needs the GPU for rendering even though it does no compute.
ignore no3d

whitelist /dev/dri/card*
whitelist /dev/dri/renderD*
whitelist /dev/nvidiactl

noblacklist /dev/dri
noblacklist /dev/nvidia*

# --- Application tree -------------------------------------------------------
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

noblacklist /var/BlackmagicDesign
whitelist /var/BlackmagicDesign

# --- Hardening --------------------------------------------------------------
# noinput is deliberately absent here: reading the panels is the whole job. Everything
# else is turned off, since firmware and configuration writes go over USB.
caps.drop all
# nogroups is deliberately absent: the panel devices belong to the resolve group, which the
# udev rules name, and dropping supplementary groups would take that access away.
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
