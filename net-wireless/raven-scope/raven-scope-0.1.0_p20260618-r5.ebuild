# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 desktop

DESCRIPTION="Turn an existing Wi-Fi radio into a motion and presence radar"
HOMEPAGE="https://github.com/tmanish/raven-scope"

# Upstream has not tagged a release yet, so this is a pinned snapshot of the
# default branch; the 9999 live ebuild tracks the branch itself.
COMMIT="9919537350ea86f921b7e0e9dd398a54c5590d51"
SRC_URI="https://github.com/tmanish/raven-scope/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/raven-scope-${COMMIT}"

# Harden nmcli parsing (leading-space fields) and let the user exclude
# neighbour or virtual APs from the sensing link set.
PATCHES=( "${FILESDIR}/raven-scope-nmcli-filter.patch" )

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

IUSE="csi"

RDEPEND="
	csi? ( dev-python/wifi-densepose[${PYTHON_SINGLE_USEDEP}] )
"

src_prepare() {
	distutils-r1_src_prepare

	# setuptools 77+ deprecates the TOML license table and license
	# classifiers, and treats the web/ data directory as an implicit
	# namespace package. Rewrite the metadata in place; every step is
	# idempotent so a reused workdir stays buildable.
	sed -i \
		-e 's|^requires = \["setuptools>=61"\]$|requires = ["setuptools>=77"]|' \
		-e 's|^license = { text = "MIT" }$|license = "MIT"|' \
		-e '/^  "License :: OSI Approved :: MIT License",$/d' \
		"${S}/pyproject.toml" || die

	if ! grep -q '^include-package-data = ' "${S}/pyproject.toml"; then
		sed -i '/^\[tool\.setuptools\]$/a include-package-data = false' \
			"${S}/pyproject.toml" || die
	fi

	grep -q '^include-package-data = ' "${S}/pyproject.toml" \
		|| die "failed to disable implicit package data"
	if grep -q '^license = {' "${S}/pyproject.toml"; then
		die "pyproject.toml license metadata changed; update src_prepare()"
	fi

	# Give the dashboard tab the same icon as the desktop entry.
	if ! grep -q 'rel="icon"' "${S}/ravenscope/web/index.html"; then
		local icon
		icon=$(base64 -w0 "${FILESDIR}/raven-scope.svg") || die
		sed -i \
			"s~<title>~<link rel=\"icon\" href=\"data:image/svg+xml;base64,${icon}\" />\n<title>~" \
			"${S}/ravenscope/web/index.html" || die
	fi
	grep -q 'rel="icon"' "${S}/ravenscope/web/index.html" \
		|| die "failed to add the dashboard favicon"
}

python_install_all() {
	distutils-r1_python_install_all
	dodoc README.md
}

src_install() {
	distutils-r1_src_install

	exeinto /usr/bin
	doexe "${FILESDIR}/raven-scope-launcher"

	doicon -s scalable "${FILESDIR}/raven-scope.svg"
	domenu "${FILESDIR}/raven-scope.desktop"
}

pkg_postinst() {
	einfo ""
	einfo "RavenScope starts a local dashboard on http://127.0.0.1:8731/"
	einfo ""
	einfo "  raven-scope                 # auto-detect a capture backend"
	einfo "  raven-scope --simulate      # preview the UI without any hardware"
	einfo "  raven-scope --backend ping  # ping-jitter fallback"
	einfo "  raven-scope --only-connected    # ignore neighbour/virtual APs"
	einfo "  raven-scope --ignore-bssid BSSID  # skip one AP (repeatable)"
	einfo ""
	einfo "Native RSSI capture uses nmcli (net-misc/networkmanager) or iw"
	einfo "(net-wireless/iw). The Wi-Fi radio must be unblocked and the"
	einfo "interface up; otherwise RavenScope falls back to the ping proxy."
	einfo ""
}
