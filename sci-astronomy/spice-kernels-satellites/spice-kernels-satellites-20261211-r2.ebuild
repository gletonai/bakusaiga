# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE satellite ephemeris kernels for the outer planets and Mars"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data_generic.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup365.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat441.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-2.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-3.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep105.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-3.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/mar099s.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/plu060.bsp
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
	doins "${DISTDIR}"/jup365.bsp \
		"${DISTDIR}"/sat441.bsp \
		"${DISTDIR}"/ura184_part-2.bsp \
		"${DISTDIR}"/ura184_part-3.bsp \
		"${DISTDIR}"/nep097.bsp \
		"${DISTDIR}"/nep105.bsp \
		"${DISTDIR}"/nep098_part-3.bsp \
		"${DISTDIR}"/mar099s.bsp \
		"${DISTDIR}"/plu060.bsp
}
