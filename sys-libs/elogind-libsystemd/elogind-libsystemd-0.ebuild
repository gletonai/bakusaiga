# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit multilib

DESCRIPTION="Provide standalone libsystemd.so without systemd by linking libelogind.so"
HOMEPAGE="https://github.com/elogind/elogind"

S="${WORKDIR}"

SLOT="0"
KEYWORDS="~amd64"

# Provides libsystemd.so.0 (as a symlink to libelogind.so.0), so it is
# mutually exclusive with the other libsystemd providers. Binaries may link
# symbols versioned up to @LIBSYSTEMD_240, so require an elogind tracking
# systemd >= 240 (elogind skipped 240, hence 241).
RDEPEND="
	>=sys-auth/elogind-241
	!sys-apps/systemd
	!sys-libs/libsystemd
"

src_install() {
	dosym libelogind.so.0 "/usr/$(get_libdir)/libsystemd.so.0"
	dosym libsystemd.so.0 "/usr/$(get_libdir)/libsystemd.so"
}
