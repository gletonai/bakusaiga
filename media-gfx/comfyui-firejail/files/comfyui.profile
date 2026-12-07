# Firejail profile for ComfyUI
#
# ComfyUI is a local aiohttp web server for diffusion models. The profile
# keeps the home directory private, exposes only its model/state directories,
# and limits outbound network traffic to downloads and DNS.
#
# Persistent local customizations
include comfyui.local
# Persistent global definitions
include globals.local

# Python and /bin/sh are needed by the launcher; allow them before the
# broad blacklist includes.
include allow-bin-sh.inc
include allow-python3.inc

# noblacklist must precede the blacklist includes: it only cancels blacklist
# directives read after it.
noblacklist ${HOME}/.local/share/comfyui
noblacklist ${HOME}/.cache
noblacklist ${HOME}/.nv
noblacklist ${HOME}/.huggingface
noblacklist ${HOME}/.config/comfyui
noblacklist ${HOME}/Downloads

# GPU devices. private-dev would hide /dev/nvidia* and /dev/dri, and
# whitelisting individual devices on top of private-dev is fragile across
# drivers, so leave /dev visible and blacklist only what this server needs.
ignore private-dev
noblacklist /dev/dri
noblacklist /dev/nvidia*
noblacklist /dev/shm

# GPU runtime and configuration paths
noblacklist /opt/cuda
noblacklist /usr/local/cuda
noblacklist /opt/rocm
noblacklist /usr/share/vulkan
noblacklist /etc/vulkan
noblacklist /usr/share/glvnd
noblacklist /etc/OpenCL
noblacklist /etc/drirc
noblacklist /proc/driver/nvidia
noblacklist /sys/module/nvidia
noblacklist /sys/devices

include disable-common.inc
include disable-programs.inc
include disable-x11.inc

# Prevent profile escape and hide personal secrets even if a home path is
# whitelisted later.
blacklist ${HOME}/.config/firejail
blacklist ${HOME}/.ssh
blacklist ${HOME}/.gnupg
blacklist ${HOME}/.password-store

# The rest of the home directory is hidden. Only ComfyUI state and caches are
# visible; whitelist builds the private home view.
mkdir ${HOME}/.local/share/comfyui
mkdir ${HOME}/.cache
mkdir ${HOME}/.nv
mkdir ${HOME}/.huggingface
mkdir ${HOME}/.config/comfyui

whitelist ${HOME}/.local/share/comfyui
whitelist ${HOME}/.cache
whitelist ${HOME}/.nv
whitelist ${HOME}/.huggingface
whitelist ${HOME}/.config/comfyui

# Convenience: models downloaded to Downloads can be read, but not modified.
whitelist ${HOME}/Downloads
read-only ${HOME}/Downloads

# Hardening
caps.drop all
dbus-user none
dbus-system none
nodvd
nogroups
noinput
nonewprivs
noroot
notv
nou2f
novideo
protocol unix,inet,inet6
restrict-namespaces
seccomp

private-tmp

# Network: loopback UI plus downloads, SSH, git, DNS and NTP.
netfilter /etc/firejail/comfyui.netfilter

# CUDA reserves a very large virtual address space, so do not set rlimit-as.
# Model files can be large but not unbounded.
rlimit-fsize 68719476736
rlimit-nofile 65536
rlimit-nproc 4096

# Do not enable memory-deny-write-execute: torch.compile and Triton JIT
# generate and load code at runtime.
