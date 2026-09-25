# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Virtual for libsystemd.so"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="|| (
	sys-libs/libsystemd
	sys-libs/elogind-libsystemd
	sys-apps/systemd
)"
