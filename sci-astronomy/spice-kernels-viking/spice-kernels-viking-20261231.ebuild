# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE VIKING mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/spk/vl1.bsp
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/spk/vl2.bsp
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/spk/vo1_ext_gem.bsp
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/spk/vo1_rcon.bsp
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/spk/vo1_sedr.bsp
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/spk/vo2_rcon.bsp
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/spk/vo2_sedr.bsp
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/sclk/vo1_fict.tsc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/sclk/vo2_fict.tsc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ik/vo1_visa_v20.ti
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ik/vo1_visb_v20.ti
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ik/vo2_visa_v20.ti
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ik/vo2_visb_v20.ti
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/fk/vl1.tf
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/fk/vl2.tf
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/fk/vo1_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/fk/vo2_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/fk/vo2_v11.tf
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo1_davs_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo1_maut_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo1_mman_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo1_rmb_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo1_sedr_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo1_swu_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo2_davs_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo2_maut_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo2_mman_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo2_rmb_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo2_sedr_ck2.bc
	https://naif.jpl.nasa.gov/pub/naif/VIKING/kernels/ck/vo2_swu_ck2.bc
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
		"${DISTDIR}"/vl1.bsp \
		"${DISTDIR}"/vl2.bsp \
		"${DISTDIR}"/vo1_ext_gem.bsp \
		"${DISTDIR}"/vo1_rcon.bsp \
		"${DISTDIR}"/vo1_sedr.bsp \
		"${DISTDIR}"/vo2_rcon.bsp \
		"${DISTDIR}"/vo2_sedr.bsp \
		"${DISTDIR}"/vo1_fict.tsc \
		"${DISTDIR}"/vo2_fict.tsc \
		"${DISTDIR}"/vo1_visa_v20.ti \
		"${DISTDIR}"/vo1_visb_v20.ti \
		"${DISTDIR}"/vo2_visa_v20.ti \
		"${DISTDIR}"/vo2_visb_v20.ti \
		"${DISTDIR}"/vl1.tf \
		"${DISTDIR}"/vl2.tf \
		"${DISTDIR}"/vo1_v10.tf \
		"${DISTDIR}"/vo2_v10.tf \
		"${DISTDIR}"/vo2_v11.tf \
		"${DISTDIR}"/vo1_davs_ck2.bc \
		"${DISTDIR}"/vo1_maut_ck2.bc \
		"${DISTDIR}"/vo1_mman_ck2.bc \
		"${DISTDIR}"/vo1_rmb_ck2.bc \
		"${DISTDIR}"/vo1_sedr_ck2.bc \
		"${DISTDIR}"/vo1_swu_ck2.bc \
		"${DISTDIR}"/vo2_davs_ck2.bc \
		"${DISTDIR}"/vo2_maut_ck2.bc \
		"${DISTDIR}"/vo2_mman_ck2.bc \
		"${DISTDIR}"/vo2_rmb_ck2.bc \
		"${DISTDIR}"/vo2_sedr_ck2.bc \
		"${DISTDIR}"/vo2_swu_ck2.bc
}
