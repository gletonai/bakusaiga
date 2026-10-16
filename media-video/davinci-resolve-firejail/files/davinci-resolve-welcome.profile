# Firejail profile for the DaVinci Resolve Welcome onboarding application
# This file is overwritten after every install/update
# Persistent local customizations
include davinci-resolve-welcome.local
# Persistent global definitions
include globals.local

include disable-common.inc

# Welcome is the first-run tour: a Qt Quick application that reads the application tree,
# reports on the system, and talks to Resolve over a local socket
# (DaVinciResolveOnboarding) rather than over the network.

# --- GPU and display --------------------------------------------------------
# Qt Quick renders through OpenGL.
ignore no3d

whitelist /dev/dri/card*
whitelist /dev/dri/renderD*
whitelist /dev/nvidiactl

noblacklist /dev/dri
noblacklist /dev/nvidia*

# --- Audio ------------------------------------------------------------------
# The feature videos it plays have sound.
noblacklist /dev/snd
whitelist /dev/snd

# --- Application tree and shared data ---------------------------------------
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

noblacklist /var/BlackmagicDesign
whitelist /var/BlackmagicDesign

# --- The home directory -----------------------------------------------------
# A temporary home outright, as for the panels: a welcome wizard has nothing to read in
# yours. Note what that means for the button that starts Resolve - see the .local.
private

# --- Hardening --------------------------------------------------------------
caps.drop all
noinput
nonewprivs
noroot
notv
nou2f
novideo
# nogroups is deliberately absent: /var/BlackmagicDesign and the writable directories in
# the install tree belong to the resolve group, and the wizard writes its state there.
protocol unix,inet,inet6
seccomp

private-dev
private-tmp
restrict-namespaces
