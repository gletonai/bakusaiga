# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE core kernels: leap seconds, planetary ephemeris and constants"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data_generic.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/lsk/naif0012.tls
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de440s.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/pck00011.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/gm_de440.tpc
"

S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

src_unpack() {
	:;
}

src_install() {
	insinto /usr/share/spice/kernels
	doins \
		"${DISTDIR}"/de440s.bsp \
		"${DISTDIR}"/gm_de440.tpc \
		"${DISTDIR}"/naif0012.tls \
		"${DISTDIR}"/pck00011.tpc
}
