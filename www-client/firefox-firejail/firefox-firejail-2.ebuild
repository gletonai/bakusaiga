# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail local override for Firefox with MIME, portal and power management support"
HOMEPAGE="https://wiki.gentoo.org/wiki/Firejail"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sys-apps/firejail
"

src_compile() { :; }

src_install() {
	insinto /etc/firejail
	doins "${FILESDIR}/firefox.local"
}

pkg_postinst() {
	einfo "Firejail local override for Firefox installed."
	einfo "  It will be picked up automatically by firejail when running Firefox."
	einfo "  Edit /etc/firejail/firefox.local as needed for local overrides."
}
