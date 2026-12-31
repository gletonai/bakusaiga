# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Hayabusa PDS SPICE kernel set (hayabusa_v01.tm)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/pck/itokawa_gaskell_n3.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/sclk/hayabusa.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/fk/itokawa_fixed.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/fk/hayabusa_hp.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/ik/amica31.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/ik/lidar_v1.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/ik/nirs10.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/ik/xrs10.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/spk/sb_25143_140.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/spk/hay_jaxa_050916_051119_v1n.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/spk/hay_osbj_050911_051118_v1n.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/ck/hayabusa_itokawarendezvous_v02n.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/extras/mk/hayabusa_v01.tm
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
		"${DISTDIR}"/itokawa_gaskell_n3.tpc \
		"${DISTDIR}"/hayabusa.tsc \
		"${DISTDIR}"/itokawa_fixed.tf \
		"${DISTDIR}"/hayabusa_hp.tf \
		"${DISTDIR}"/amica31.ti \
		"${DISTDIR}"/lidar_v1.ti \
		"${DISTDIR}"/nirs10.ti \
		"${DISTDIR}"/xrs10.ti \
		"${DISTDIR}"/sb_25143_140.bsp \
		"${DISTDIR}"/hay_jaxa_050916_051119_v1n.bsp \
		"${DISTDIR}"/hay_osbj_050911_051118_v1n.bsp \
		"${DISTDIR}"/hayabusa_itokawarendezvous_v02n.bc \
		"${DISTDIR}"/hayabusa_v01.tm
}
