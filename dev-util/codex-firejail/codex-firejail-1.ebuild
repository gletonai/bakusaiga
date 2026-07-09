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
}

pkg_postinst() {
	einfo "Firejail profile for Codex installed."
	einfo "  Run 'firejail codex' for auto-application."
	einfo "  Edit /etc/firejail/codex.local as needed for local overrides."
}
