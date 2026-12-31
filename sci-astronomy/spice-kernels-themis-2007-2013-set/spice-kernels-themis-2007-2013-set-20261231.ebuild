# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE THEMIS launch and prime/definitive trajectory windows 2007-2013"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_A_2013_039_055.bsp
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_A_definitive_trajectory.bsp
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_B_2013_039_055.bsp
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_B_definitive_trajectory.bsp
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_C_2013_039_055.bsp
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_C_definitive_trajectory.bsp
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_D_2013_039_055.bsp
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_D_definitive_trajectory.bsp
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_E_2013_039_055.bsp
	https://naif.jpl.nasa.gov/pub/naif/THEMIS/kernels/spk/THEMIS_E_definitive_trajectory.bsp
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
		"${DISTDIR}"/THEMIS_A_2013_039_055.bsp \
		"${DISTDIR}"/THEMIS_A_definitive_trajectory.bsp \
		"${DISTDIR}"/THEMIS_B_2013_039_055.bsp \
		"${DISTDIR}"/THEMIS_B_definitive_trajectory.bsp \
		"${DISTDIR}"/THEMIS_C_2013_039_055.bsp \
		"${DISTDIR}"/THEMIS_C_definitive_trajectory.bsp \
		"${DISTDIR}"/THEMIS_D_2013_039_055.bsp \
		"${DISTDIR}"/THEMIS_D_definitive_trajectory.bsp \
		"${DISTDIR}"/THEMIS_E_2013_039_055.bsp \
		"${DISTDIR}"/THEMIS_E_definitive_trajectory.bsp
}
