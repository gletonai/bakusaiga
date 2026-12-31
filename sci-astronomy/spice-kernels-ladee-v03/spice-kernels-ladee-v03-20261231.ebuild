# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE LADEE v03 metakernel set"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/fk/ladee_frames_2021140_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/ik/ladee_ldex_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/ik/ladee_nms_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/ik/ladee_uvs_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/sclk/ladee_clkcor_13250_14108_v01.tsc
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/spk/ladee_r_13250_13279_pha_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/spk/ladee_r_13278_13325_loa_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/spk/ladee_r_13325_14108_sci_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/spk/ladee_r_14108_99001_imp_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/ck/ladee_13250_13330_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/ck/ladee_13330_14030_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/ck/ladee_14030_14108_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LADEE/kernels/mk/ladee_v03.tm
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
		"${DISTDIR}"/ladee_frames_2021140_v01.tf \
		"${DISTDIR}"/ladee_ldex_v01.ti \
		"${DISTDIR}"/ladee_nms_v00.ti \
		"${DISTDIR}"/ladee_uvs_v00.ti \
		"${DISTDIR}"/ladee_clkcor_13250_14108_v01.tsc \
		"${DISTDIR}"/ladee_r_13250_13279_pha_v01.bsp \
		"${DISTDIR}"/ladee_r_13278_13325_loa_v01.bsp \
		"${DISTDIR}"/ladee_r_13325_14108_sci_v01.bsp \
		"${DISTDIR}"/ladee_r_14108_99001_imp_v01.bsp \
		"${DISTDIR}"/ladee_13250_13330_v04.bc \
		"${DISTDIR}"/ladee_13330_14030_v04.bc \
		"${DISTDIR}"/ladee_14030_14108_v04.bc \
		"${DISTDIR}"/ladee_v03.tm
}
