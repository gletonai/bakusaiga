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

	# firecfg parses firecfg.d/*.conf before firecfg.config, and upstream recommends
	# putting customizations here rather than editing the latter, which belongs to
	# sys-apps/firejail. This is what tells firecfg to shim our launcher names.
	insinto /etc/firejail/firecfg.d
	newins "${FILESDIR}/claude-code-firecfg.conf" "claude-code.conf"
}

pkg_postinst() {
	einfo "Firejail profile for Claude Code installed."
	einfo "  Run 'firejail claude' for auto-application."
	einfo "  Edit /etc/firejail/claude.local as needed for local overrides."
	einfo ""
	einfo "Sandbox 'claude' too: sudo firecfg (undo: sudo firecfg --clean)"
	einfo "  Needs /opt/bin in root's PATH for that."
}
