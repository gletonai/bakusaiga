# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail local override for Chromium/Chrome with MIME, portal and power management support"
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
	doins "${FILESDIR}/chromium.local"
	dosym chromium.local /etc/firejail/google-chrome.local
}

pkg_postinst() {
	einfo "Firejail local override for Chromium/Chrome installed."
	einfo "  It will be picked up automatically by firejail when running Chromium or Google Chrome."
	einfo "  Edit /etc/firejail/chromium.local as needed for local overrides."
}
