# Firejail profile for tmog-bin (Task Manager TMOG)
# Description: Sandbox profile for TMOG, a Qt6 GUI system monitor
#
# TMOG is a graphical task manager / system monitor that needs:
# - GUI access (X11/Wayland; GPU via /dev/dri for OpenGL/EGL)
# - D-Bus session bus (GlobalShortcuts portal for the "Summon" action)
# - Read access to /proc and /sys (process and system counters)
# - Filtered network (update checks)
#
# SECURITY: Blocks sensitive home subdirs and restricts network to a netfilter.

# =============================================================================
# DEVICE / TMP NOTES
# =============================================================================

# NOTE: no private-dev here — TMOG links libOpenGL/libEGL/libGLX to read GPU
# usage, so it needs /dev/dri; private-dev would strip the GPU devices.
#
# NOTE: no private-tmp either — keeps the X11/Wayland socket reachable so the
# GUI stays connected. Add it back in tmog.local if you prefer the isolation.

# =============================================================================
# PERSISTENT LOCAL / GLOBAL OVERRIDES
# =============================================================================

include tmog.local
include globals.local

# =============================================================================
# SECURITY RESTRICTIONS — broad blacklists
# =============================================================================

include disable-common.inc
include disable-programs.inc

# Note: don't blacklist ${HOME} itself — firejail needs it as cwd; the
# sensitive subdirs are covered by disable-common.inc/disable-programs.inc.

# =============================================================================
# TMOG CONFIG / DATA — allow the app's own settings to persist
# =============================================================================

mkdir ${HOME}/.config/TMOG
noblacklist ${HOME}/.config/TMOG
whitelist ${HOME}/.config/TMOG

mkdir ${HOME}/.local/share/TMOG
noblacklist ${HOME}/.local/share/TMOG
whitelist ${HOME}/.local/share/TMOG

# =============================================================================
# SYSTEM MONITORING — keep /proc and /sys readable
# =============================================================================

# firejail does not hide host processes from the sandbox, and /proc//sys are
# not blacklisted by default, so the process list and CPU/memory/GPU counters
# stay complete. Explicit noblacklist documents the intent.
noblacklist /proc
noblacklist /sys

# =============================================================================
# SECURITY HARDENING
# =============================================================================

caps.drop all
nodvd
noinput
nonewprivs
noroot
notv
nou2f
protocol unix,inet,inet6
# No seccomp: TMOG is a task manager and needs process introspection
# (ptrace / process_vm_readv / perf_event_open), which the default
# seccomp filter blocks.
restrict-namespaces

# Filtered network — update checks only, everything else dropped.
netfilter /etc/firejail/tmog.netfilter

# Block the system bus; keep the session bus for the GlobalShortcuts portal
# and Qt platform integration.
dbus-system none
