# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail sandbox profile for goose"
HOMEPAGE="https://github.com/aaif-goose/goose"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	sys-apps/firejail
	dev-util/goose
"

src_compile() { :; }

src_install() {
	insinto /etc/firejail
	doins "${FILESDIR}/goose.profile"
	newins "${FILESDIR}/goose.local" "goose.local"
	newins "${FILESDIR}/goose.netfilter" "goose.netfilter"

	# firecfg parses firecfg.d/*.conf before firecfg.config, and upstream
	# recommends putting customizations here rather than editing the latter,
	# which belongs to sys-apps/firejail. This is what tells firecfg to shim
	# our launcher name.
	insinto /etc/firejail/firecfg.d
	newins "${FILESDIR}/goose-firecfg.conf" "goose.conf"
}

pkg_postinst() {
	einfo "Firejail profile for goose installed."
	einfo "  Run 'firejail goose' for auto-application."
	einfo "  Edit /etc/firejail/goose.local as needed for local overrides."
	einfo ""
	einfo "Sandbox 'goose' too: sudo firecfg (undo: sudo firecfg --clean)"
	einfo "  MCP extension servers must live outside \$HOME: disable-exec.inc"
	einfo "  makes everything under \$HOME non-executable, and the keyring is"
	einfo "  unavailable because DBus is disabled inside the sandbox."
}
