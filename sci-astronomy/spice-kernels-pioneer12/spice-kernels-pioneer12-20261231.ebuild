# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE PIONEER12 mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/PIONEER12/kernels/spk/pvo_781209_820908_ssd1999.bsp
	https://naif.jpl.nasa.gov/pub/naif/PIONEER12/kernels/spk/pvo_781209_820908_ssd1999.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PIONEER12/kernels/spk/pvo_871229_880601_ssd1999.bsp
	https://naif.jpl.nasa.gov/pub/naif/PIONEER12/kernels/spk/pvo_871229_880601_ssd1999.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PIONEER12/kernels/fk/pvo.tf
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
		"${DISTDIR}"/pvo_781209_820908_ssd1999.bsp \
		"${DISTDIR}"/pvo_781209_820908_ssd1999.bsp.lbl \
		"${DISTDIR}"/pvo_871229_880601_ssd1999.bsp \
		"${DISTDIR}"/pvo_871229_880601_ssd1999.bsp.lbl \
		"${DISTDIR}"/pvo.tf
}
