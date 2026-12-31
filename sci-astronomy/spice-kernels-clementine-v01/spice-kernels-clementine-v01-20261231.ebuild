# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Clementine PDS SPICE kernel set (clem_v01.tm)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/pck/moon_pa_de403_1950_2198.bpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/sclk/clem_nom.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/fk/clem_v20.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/fk/moon_060721.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/ik/clem_astar_006.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/ik/clem_bstar_006.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/ik/clem_cpt_002.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/ik/clem_hires_008.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/ik/clem_lidar_005.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/ik/clem_lwir_008.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/ik/clem_nir_009.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/ik/clem_uvvis_008.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/spk/de414.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/spk/clem_nrl.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/spk/clem_jpl.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/ck/clem_act_ck3.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/extras/mk/clem_v01.tm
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
		"${DISTDIR}"/moon_pa_de403_1950_2198.bpc \
		"${DISTDIR}"/clem_nom.tsc \
		"${DISTDIR}"/clem_v20.tf \
		"${DISTDIR}"/moon_060721.tf \
		"${DISTDIR}"/clem_astar_006.ti \
		"${DISTDIR}"/clem_bstar_006.ti \
		"${DISTDIR}"/clem_cpt_002.ti \
		"${DISTDIR}"/clem_hires_008.ti \
		"${DISTDIR}"/clem_lidar_005.ti \
		"${DISTDIR}"/clem_lwir_008.ti \
		"${DISTDIR}"/clem_nir_009.ti \
		"${DISTDIR}"/clem_uvvis_008.ti \
		"${DISTDIR}"/de414.bsp \
		"${DISTDIR}"/clem_nrl.bsp \
		"${DISTDIR}"/clem_jpl.bsp \
		"${DISTDIR}"/clem_act_ck3.bc \
		"${DISTDIR}"/clem_v01.tm
}
