# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE LPM mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/LPM/kernels/spk/lp_ask_980111-980531.bsp
	https://naif.jpl.nasa.gov/pub/naif/LPM/kernels/spk/lp_ask_980601-981031.bsp
	https://naif.jpl.nasa.gov/pub/naif/LPM/kernels/spk/lp_ask_981101-990331.bsp
	https://naif.jpl.nasa.gov/pub/naif/LPM/kernels/spk/lp_ask_990401-990730.bsp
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
		"${DISTDIR}"/lp_ask_980111-980531.bsp \
		"${DISTDIR}"/lp_ask_980601-981031.bsp \
		"${DISTDIR}"/lp_ask_981101-990331.bsp \
		"${DISTDIR}"/lp_ask_990401-990730.bsp
}
