# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE ROCKY7 mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/spk/de403s.cmt
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/spk/r7_lake.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/spk/r7_rover.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/spk/r7_rover.cmt
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/spk/r7_struct.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/sclk/r7.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/ik/r7_camra.ti
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/ek/r7_dictnry.cmt
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/ek/r7_may_log.cmt
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/ck/r7_mast.bc
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/ck/r7_mast.cmt
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/ck/r7_rover_nav.bc
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/ck/r7_rover_nav.cmt
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/ck/r7_rover_pan.bc
	https://naif.jpl.nasa.gov/pub/naif/ROCKY7/kernels/ck/r7_rover_pan.cmt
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
		"${DISTDIR}"/de403s.cmt \
		"${DISTDIR}"/r7_lake.bsp \
		"${DISTDIR}"/r7_rover.bsp \
		"${DISTDIR}"/r7_rover.cmt \
		"${DISTDIR}"/r7_struct.bsp \
		"${DISTDIR}"/r7.tsc \
		"${DISTDIR}"/r7_camra.ti \
		"${DISTDIR}"/r7_dictnry.cmt \
		"${DISTDIR}"/r7_may_log.cmt \
		"${DISTDIR}"/r7_mast.bc \
		"${DISTDIR}"/r7_mast.cmt \
		"${DISTDIR}"/r7_rover_nav.bc \
		"${DISTDIR}"/r7_rover_nav.cmt \
		"${DISTDIR}"/r7_rover_pan.bc \
		"${DISTDIR}"/r7_rover_pan.cmt
}
