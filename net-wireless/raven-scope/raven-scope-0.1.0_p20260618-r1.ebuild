# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Turn an existing Wi-Fi radio into a motion and presence radar"
HOMEPAGE="https://github.com/tmanish/raven-scope"

# Upstream has not tagged a release yet, so this is a pinned snapshot of the
# default branch; the 9999 live ebuild tracks the branch itself.
COMMIT="9919537350ea86f921b7e0e9dd398a54c5590d51"
SRC_URI="https://github.com/tmanish/raven-scope/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/raven-scope-${COMMIT}"

PATCHES=( "${FILESDIR}/fix-setuptools-deprecations.patch" )

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

python_install_all() {
	distutils-r1_python_install_all
	dodoc README.md
}

pkg_postinst() {
	einfo ""
	einfo "RavenScope starts a local dashboard on http://127.0.0.1:8731/"
	einfo ""
	einfo "  raven-scope                 # auto-detect a capture backend"
	einfo "  raven-scope --simulate      # preview the UI without any hardware"
	einfo "  raven-scope --backend ping  # ping-jitter fallback"
	einfo ""
	einfo "Native RSSI capture uses nmcli (net-misc/networkmanager) or iw"
	einfo "(net-wireless/iw). The Wi-Fi radio must be unblocked and the"
	einfo "interface up; otherwise RavenScope falls back to the ping proxy."
	einfo ""
}
