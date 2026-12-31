# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE MPL mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/spk/mpl_cruise.bsp
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/spk/mpl_edl_target.bsp
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/spk/mpl_structures.bsp
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/spk/mpl_surf_target.bsp
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/spk/mpl_surf_transl.bsp
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/sclk/MPL_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ik/mpl_lidar.ti
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ik/mpl_mardi_v30.ti
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ik/mpl_ssi_v21.ti
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/fk/mpl50.tf
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ck/mpl_cruise.bc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ck/mpl_edl_initial_sample.bc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ck/mpl_edl_terminal_sample.bc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ck/mpl_ra_chtlmck_sample.bc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ck/mpl_ssi_bl_sample.bc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ck/mpl_ssi_nc_sample.bc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ck/mpl_surf_sample.bc
	https://naif.jpl.nasa.gov/pub/naif/MPL/kernels/ck/mpl_surf_sample_v2.bc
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
		"${DISTDIR}"/mpl_cruise.bsp \
		"${DISTDIR}"/mpl_edl_target.bsp \
		"${DISTDIR}"/mpl_structures.bsp \
		"${DISTDIR}"/mpl_surf_target.bsp \
		"${DISTDIR}"/mpl_surf_transl.bsp \
		"${DISTDIR}"/MPL_SCLKSCET.00002.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00003.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00004.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00005.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00006.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00007.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00008.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00009.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00010.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00011.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00012.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00013.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00014.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00015.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00016.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00017.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00018.tsc \
		"${DISTDIR}"/MPL_SCLKSCET.00019.tsc \
		"${DISTDIR}"/mpl_lidar.ti \
		"${DISTDIR}"/mpl_mardi_v30.ti \
		"${DISTDIR}"/mpl_ssi_v21.ti \
		"${DISTDIR}"/mpl50.tf \
		"${DISTDIR}"/mpl_cruise.bc \
		"${DISTDIR}"/mpl_edl_initial_sample.bc \
		"${DISTDIR}"/mpl_edl_terminal_sample.bc \
		"${DISTDIR}"/mpl_ra_chtlmck_sample.bc \
		"${DISTDIR}"/mpl_ssi_bl_sample.bc \
		"${DISTDIR}"/mpl_ssi_nc_sample.bc \
		"${DISTDIR}"/mpl_surf_sample.bc \
		"${DISTDIR}"/mpl_surf_sample_v2.bc
}
