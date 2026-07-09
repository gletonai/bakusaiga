# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail sandbox profile for Hermes Agent"
HOMEPAGE="https://hermes-agent.nousresearch.com/ https://github.com/NousResearch/hermes-agent"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sys-apps/firejail
	app-misc/hermes-agent
"

src_compile() { :; }

src_install() {
	insinto /etc/firejail
	doins "${FILESDIR}/hermes.profile"
	newins "${FILESDIR}/hermes.local" "hermes.local"
	newins "${FILESDIR}/hermes.netfilter" "hermes.netfilter"
	dosym hermes.profile /etc/firejail/hermes-agent.profile
	dosym hermes.profile /etc/firejail/hermes-acp.profile
}

pkg_postinst() {
	einfo "Firejail profiles for Hermes Agent installed."
	einfo "  Run 'firejail hermes' for auto-application."
	einfo "  Edit /etc/firejail/hermes.local as needed for local overrides."
}
