# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail sandbox profile for Claude Code"
HOMEPAGE="https://claude.com/product/claude-code"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sys-apps/firejail
	dev-util/claude-code
"

src_compile() { :; }

src_install() {
	insinto /etc/firejail
	doins "${FILESDIR}/claude.profile"
	newins "${FILESDIR}/claude.local" "claude.local"
	newins "${FILESDIR}/claude.netfilter" "claude.netfilter"
}

pkg_postinst() {
	einfo "Firejail profile for Claude Code installed."
	einfo "  Run 'firejail claude' for auto-application."
	einfo "  Edit /etc/firejail/claude.local as needed for local overrides."
}
