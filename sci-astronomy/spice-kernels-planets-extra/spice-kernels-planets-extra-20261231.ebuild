# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE planetary ephemeris kernels (current DE430-DE442 set)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data_generic.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de430.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de435.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de438.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de442.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de442s.mrg
"

S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

RDEPEND="sci-astronomy/spice-kernels sci-astronomy/spice-kernels-common"

src_unpack() {
	:;
}

src_install() {
	insinto /usr/share/spice/kernels
	doins \
		"${DISTDIR}"/de430.bsp \
		"${DISTDIR}"/de435.bsp \
		"${DISTDIR}"/de438.bsp \
		"${DISTDIR}"/de442.bsp \
		"${DISTDIR}"/de442s.mrg
}
