# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail sandbox profile confining Ghidra to one directory"
HOMEPAGE="https://ghidra-sre.org"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	sys-apps/firejail
	~dev-util/ghidra-12.1.4
"

src_compile() { :; }

src_install() {
	insinto /etc/firejail
	doins "${FILESDIR}/ghidra.profile"
	newins "${FILESDIR}/ghidra.local" "ghidra.local"
	newins "${FILESDIR}/ghidra.netfilter" "ghidra.netfilter"
	dosym ghidra.profile /etc/firejail/ghidra-headless.profile
	dosym ghidra.profile /etc/firejail/ghidra-pyghidra.profile
}

pkg_postinst() {
	einfo "Firejail profile for Ghidra installed."
	einfo "  Run 'firejail ghidra' to start a sandboxed session."
	einfo "  Ghidra may only write under ~/Projects/ghidra, so projects must live there;"
	einfo "  samples can be read from anywhere. Network access is denied outright."
	einfo "  Edit /etc/firejail/ghidra.local for local overrides."
}
