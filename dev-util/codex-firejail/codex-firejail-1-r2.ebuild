# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail sandbox profile for OpenAI Codex CLI"
HOMEPAGE="https://github.com/openai/codex"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sys-apps/firejail
	dev-util/codex
"

src_compile() { :; }

src_install() {
	insinto /etc/firejail
	doins "${FILESDIR}/codex.profile"
	newins "${FILESDIR}/codex.local" "codex.local"
	newins "${FILESDIR}/codex.netfilter" "codex.netfilter"

	# firecfg parses firecfg.d/*.conf before firecfg.config, and upstream recommends
	# putting customizations here rather than editing the latter, which belongs to
	# sys-apps/firejail. This is what tells firecfg to shim our launcher names.
	insinto /etc/firejail/firecfg.d
	newins "${FILESDIR}/codex-firecfg.conf" "codex.conf"
}

pkg_postinst() {
	einfo "Firejail profile for Codex installed."
	einfo "  Run 'firejail codex' for auto-application."
	einfo "  Edit /etc/firejail/codex.local as needed for local overrides."
	einfo ""
	einfo "Sandbox 'codex' too: sudo firecfg (undo: sudo firecfg --clean)"
}
