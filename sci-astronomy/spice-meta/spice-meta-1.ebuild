# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Meta package for the SPICE stack: CSPICE, its Python wrapper and the NAIF ephemeris kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/"

LICENSE="metapackage"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	sci-libs/cspice
	dev-python/spiceypy
	sci-astronomy/spice-kernels
	sci-astronomy/spice-kernels-satellites-all
"

S="${WORKDIR}"

src_install() {
	cat > "${T}/README" <<-EOF || die
	This meta package installs the CSPICE toolkit, the SpiceyPy Python
	wrapper, the NAIF core kernels and the complete current set of
	satellite kernels. Kernels are installed under
	/usr/share/spice/kernels and are available to any SPICE-based tool.
	EOF
	dodoc "${T}/README"
}
