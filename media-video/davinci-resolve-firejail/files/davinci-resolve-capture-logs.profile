# Firejail profile for Capture Logs
# This file is overwritten after every install/update
# Persistent local customizations
include davinci-resolve-capture-logs.local
# Persistent global definitions
include globals.local

include disable-common.inc

# Capture Logs is a shell script that packages Resolve's diagnostic logs, not a GUI
# application: no GPU, no media, no audio. It works in ~/.local/share/DaVinciResolve, where
# it deletes and recreates log_archive before writing a .tgz, and it uses xmessage to report
# an error, so it needs to be able to exec that.

# --- The home directory -----------------------------------------------------
# Whitelisting a path inside $HOME reduces the whole home to a temporary filesystem, and
# the single path this script needs is below. Whitelisting the support directory is enough
# on its own, and everything else of yours stays out of reach.
noblacklist ${HOME}/.local/share/DaVinciResolve
mkdir ${HOME}/.local/share/DaVinciResolve
whitelist ${HOME}/.local/share/DaVinciResolve

# The script takes an archive name as its first argument and otherwise builds one named
# log_archive_<date>.tgz, writing it to ~/Desktop when that directory exists and beside the
# logs it collected when it does not. ~/Desktop is deliberately not whitelisted, so here the
# archive always lands in
#   ~/.local/share/DaVinciResolve/logs/
# which is persistent and is also where the logs came from. To have it appear on the
# Desktop as the vendor's version would, add the two lines for that to
# davinci-resolve-capture-logs.local.

# --- Application tree and shared data ---------------------------------------
# The log configuration and paths come from the application tree, and some logs land in the
# shared data directory.
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

noblacklist /var/BlackmagicDesign
whitelist /var/BlackmagicDesign

# --- Hardening --------------------------------------------------------------
# Nothing here needs the network or a device, so this is the one profile of the set that can
# keep nogroups: every other one reaches a group-owned device and would lose access to it on
# a machine where firejail honours that command.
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
