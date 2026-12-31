# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE CONTOUR mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/CONTOUR/kernels/spk/contour.traj.031401.noplephem-2.bsp
	https://naif.jpl.nasa.gov/pub/naif/CONTOUR/kernels/spk/contour_phasing.bsp
	https://naif.jpl.nasa.gov/pub/naif/CONTOUR/kernels/spk/darrest1.bsp
	https://naif.jpl.nasa.gov/pub/naif/CONTOUR/kernels/spk/encke1.bsp
	https://naif.jpl.nasa.gov/pub/naif/CONTOUR/kernels/spk/sw31.bsp
	https://naif.jpl.nasa.gov/pub/naif/CONTOUR/kernels/fk/contour_v00.tf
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
		"${DISTDIR}"/contour.traj.031401.noplephem-2.bsp \
		"${DISTDIR}"/contour_phasing.bsp \
		"${DISTDIR}"/darrest1.bsp \
		"${DISTDIR}"/encke1.bsp \
		"${DISTDIR}"/sw31.bsp \
		"${DISTDIR}"/contour_v00.tf
}
