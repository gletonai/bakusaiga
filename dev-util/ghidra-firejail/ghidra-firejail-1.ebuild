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

	# firecfg parses firecfg.d/*.conf before firecfg.config, and upstream recommends
	# putting customizations here rather than editing the latter, which belongs to
	# sys-apps/firejail. This is what tells firecfg to shim our launcher names.
	insinto /etc/firejail/firecfg.d
	newins "${FILESDIR}/ghidra-firecfg.conf" "ghidra.conf"
}

pkg_postinst() {
	einfo "Firejail profile for Ghidra installed."
	einfo "  Run 'firejail ghidra' to start a sandboxed session."
	einfo "  The home directory is a tmpfs: only ~/Downloads, ~/Projects/ghidra and"
	einfo "  ~/.config/ghidra"
	einfo "  are visible, so a project or sample inside the home must live under one of those."
	einfo "  Samples elsewhere on the filesystem are readable. Network access is denied."
	einfo "  Edit /etc/firejail/ghidra.local for local overrides."
	einfo ""
	einfo "Sandbox 'ghidra', 'ghidra-headless', 'ghidra-pyghidra' too:"
	einfo "  sudo firecfg   (undo: sudo firecfg --clean)"
}
