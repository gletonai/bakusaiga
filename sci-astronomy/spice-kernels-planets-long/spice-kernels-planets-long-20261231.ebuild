# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF long-span DE431/DE441 planetary ephemeris kernels (~13200 BCE to 17192 CE)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data_generic.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de431_part-1.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de431_part-2.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de441_part-1.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de441_part-2.bsp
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
		"${DISTDIR}"/de431_part-1.bsp \
		"${DISTDIR}"/de431_part-2.bsp \
		"${DISTDIR}"/de441_part-1.bsp \
		"${DISTDIR}"/de441_part-2.bsp
}
