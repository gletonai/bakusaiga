# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Firejail sandbox profile for ComfyUI"
HOMEPAGE="https://www.comfy.org/"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	sys-apps/firejail
	media-gfx/comfyui
"

src_compile() { :; }

src_install() {
	insinto /etc/firejail
	newins "${FILESDIR}/comfyui.profile" "comfyui.profile"
	newins "${FILESDIR}/comfyui.local" "comfyui.local"
	newins "${FILESDIR}/comfyui.netfilter" "comfyui.netfilter"

	# firecfg parses firecfg.d/*.conf before firecfg.config. This shims the
	# comfyui launcher so a plain 'comfyui' invocation is jailed automatically.
	insinto /etc/firejail/firecfg.d
	newins "${FILESDIR}/comfyui-firecfg.conf" "comfyui.conf"
}

pkg_postinst() {
	einfo "Firejail profile for ComfyUI installed."
	einfo "  Run 'firejail comfyui' for an explicit jail."
	einfo "  'sudo firecfg' shims comfyui globally (undo: sudo firecfg --clean)."
	einfo "  Keep --listen at 127.0.0.1; the netfilter only admits loopback."
	einfo "  Host-specific overrides belong in /etc/firejail/comfyui.local."
}
