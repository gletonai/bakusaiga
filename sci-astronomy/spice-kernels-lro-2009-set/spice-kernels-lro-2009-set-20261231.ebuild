# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE LRO lunar orbit insertion and LCROSS window 2009"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/LRO/kernels/ik/lro_lroc_v19.ti
	https://naif.jpl.nasa.gov/pub/naif/LRO/kernels/ik/lro_lroc_v20.ti
	https://naif.jpl.nasa.gov/pub/naif/LRO/kernels/fk/lro_frames_2014049_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/LRO/kernels/ck/lrolc_2009173_2009182_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LRO/kernels/ck/lrolc_2009181_2009213_v10.bc
	https://naif.jpl.nasa.gov/pub/naif/LRO/kernels/ck/lrolc_2009212_2009244_v07.bc
	https://naif.jpl.nasa.gov/pub/naif/LRO/kernels/ck/lrolc_2009243_2009274_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LRO/kernels/ck/lrolc_2009273_2009305_v02.bc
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
		"${DISTDIR}"/lro_lroc_v19.ti \
		"${DISTDIR}"/lro_lroc_v20.ti \
		"${DISTDIR}"/lro_frames_2014049_v01.tf \
		"${DISTDIR}"/lrolc_2009173_2009182_v05.bc \
		"${DISTDIR}"/lrolc_2009181_2009213_v10.bc \
		"${DISTDIR}"/lrolc_2009212_2009244_v07.bc \
		"${DISTDIR}"/lrolc_2009243_2009274_v05.bc \
		"${DISTDIR}"/lrolc_2009273_2009305_v02.bc
}
