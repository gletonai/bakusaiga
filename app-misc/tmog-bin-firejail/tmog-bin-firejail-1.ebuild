# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail sandbox profile for Task Manager TMOG"
HOMEPAGE="https://tmog.org/"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	sys-apps/firejail
	app-misc/tmog-bin
"

src_compile() { :; }

src_install() {
	insinto /etc/firejail
	doins "${FILESDIR}/tmog.profile"
	newins "${FILESDIR}/tmog.local" "tmog.local"
	newins "${FILESDIR}/tmog.netfilter" "tmog.netfilter"
	dosym tmog.profile /etc/firejail/tmog-task-manager.profile
}

pkg_postinst() {
	einfo "Firejail profile for TMOG installed."
	einfo "  Run 'firejail tmog-task-manager' for auto-application."
	einfo "  Edit /etc/firejail/tmog.local as needed for local overrides."
}
