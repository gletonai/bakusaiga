# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail sandbox profile for Crush"
HOMEPAGE="https://github.com/charmbracelet/crush"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	sys-apps/firejail
	app-misc/crush
"

src_compile() { :; }

src_install() {
	insinto /etc/firejail
	doins "${FILESDIR}/crush.profile"
	newins "${FILESDIR}/crush.local" "crush.local"
	newins "${FILESDIR}/crush.netfilter" "crush.netfilter"

	# firecfg parses firecfg.d/*.conf before firecfg.config, and upstream
	# recommends putting customizations here rather than editing the latter,
	# which belongs to sys-apps/firejail. This is what tells firecfg to shim
	# our launcher name.
	insinto /etc/firejail/firecfg.d
	newins "${FILESDIR}/crush-firecfg.conf" "crush.conf"
}

pkg_postinst() {
	einfo "Firejail profile for Crush installed."
	einfo "  Run 'firejail crush' for auto-application."
	einfo "  Edit /etc/firejail/crush.local as needed for local overrides."
	einfo ""
	einfo "Sandbox 'crush' too: sudo firecfg (undo: sudo firecfg --clean)"
	einfo "  Language servers and MCP servers must live outside \$HOME:"
	einfo "  disable-exec.inc makes everything under \$HOME non-executable."
}
