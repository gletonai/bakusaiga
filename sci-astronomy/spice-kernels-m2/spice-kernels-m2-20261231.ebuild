# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE M2 mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/M2/kernels/spk/m2_620827_621231_ja_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/M2/kernels/spk/m2_620827_621231_ja_v1.cmt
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
		"${DISTDIR}"/m2_620827_621231_ja_v1.bsp \
		"${DISTDIR}"/m2_620827_621231_ja_v1.cmt
}
