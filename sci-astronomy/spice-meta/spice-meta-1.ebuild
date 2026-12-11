# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Meta package for the CSPICE toolkit and the NAIF ephemeris kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/"

LICENSE="metapackage"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	sci-libs/cspice
	sci-astronomy/spice-kernels
	sci-astronomy/spice-kernels-satellites
"

S="${WORKDIR}"

src_install() {
	cat > "${T}/README" <<-EOF || die
	This meta package installs the CSPICE toolkit and the NAIF generic
	ephemeris kernels. The kernels are installed under
	/usr/share/spice/kernels and are available to any SPICE-based tool.
	EOF
	dodoc "${T}/README"
}
