# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Virtual for libsystemd.so"

S="${WORKDIR}"

SLOT="0"
KEYWORDS="~amd64"

RDEPEND="|| (
	sys-libs/elogind-libsystemd
	sys-libs/libsystemd
	sys-apps/systemd
)"
