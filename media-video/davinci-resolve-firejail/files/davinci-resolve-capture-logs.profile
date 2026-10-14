# Firejail profile for Capture Logs
# This file is overwritten after every install/update
# Persistent local customizations
include davinci-resolve-capture-logs.local
# Persistent global definitions
include globals.local

include disable-common.inc

# Capture Logs is a shell script that packages Resolve's diagnostic logs, not a GUI
# application: no GPU, no media, no audio. It works in ~/.local/share/DaVinciResolve,
# where it deletes and recreates log_archive before writing a .tgz, and it uses xmessage
# to report an error, so it needs to be able to exec that.

# --- User data --------------------------------------------------------------
# The script's working directory and the archive it builds. BMD_RESOLVE_LOGS_DIRS can
# move this; if you have set it, add the new location here as well.
noblacklist ${HOME}/.local/share/DaVinciResolve
mkdir ${HOME}/.local/share/DaVinciResolve

# The archive itself is written relative to the working directory, which is the home
# directory when started from the menu. No whitelisting here, so that keeps working.

# --- Application tree and shared data ---------------------------------------
# The log configuration and paths come from the application tree, and some logs land in
# the shared data directory.
noblacklist /opt/davinci-resolve
whitelist /opt/davinci-resolve

noblacklist /var/BlackmagicDesign
whitelist /var/BlackmagicDesign

# --- Hardening --------------------------------------------------------------
# Nothing needs the network or a device, so this is as tight as the speed test.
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
