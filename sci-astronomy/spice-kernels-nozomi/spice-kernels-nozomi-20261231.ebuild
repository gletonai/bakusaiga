# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE NOZOMI mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/NOZOMI/kernels/spk/planetb_pb90.bsp
	https://naif.jpl.nasa.gov/pub/naif/NOZOMI/kernels/spk/planetb_pb90.cmt
	https://naif.jpl.nasa.gov/pub/naif/NOZOMI/kernels/spk/planetb_pb98.bsp
	https://naif.jpl.nasa.gov/pub/naif/NOZOMI/kernels/spk/planetb_pb98.cmt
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
		"${DISTDIR}"/planetb_pb90.bsp \
		"${DISTDIR}"/planetb_pb90.cmt \
		"${DISTDIR}"/planetb_pb98.bsp \
		"${DISTDIR}"/planetb_pb98.cmt
}
