# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Mars Global Surveyor 2006 PDS SPICE kernel set"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/sclk/mgs_sclkscet_00061.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/fk/mgs_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ik/mgs_mager_v12.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ik/mgs_mhsa_v23.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ik/mgs_moc_v20.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ik/mgs_mola_v26.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ik/mgs_tes_v12.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgsstruct_hga.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgsstruct_mager.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext22.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext22_ipng_mgs95j.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext23.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext23_ipng_mgs95j.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext24.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext24_ipng_mgs95j.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext25.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext25_ipng_mgs95j.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext26.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_ext26_ipng_mgs95j.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mgs_50year_nominal.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_hga_hinge_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_hga_ext22.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_hga_ext23.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_hga_ext24.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_hga_ext25.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_hga_ext26.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sa_hinge_steady_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sa_ext22.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sa_ext23.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sa_ext24.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sa_ext25.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sa_ext26.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_ext_roto_all_v9.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sc_ext22.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sc_ext23.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sc_ext24.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sc_ext25.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/ck/mgs_sc_ext26.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/extras/mk/mgs_2006_v02.tm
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
		"${DISTDIR}"/mgs_sclkscet_00061.tsc \
		"${DISTDIR}"/mgs_v10.tf \
		"${DISTDIR}"/mgs_mager_v12.ti \
		"${DISTDIR}"/mgs_mhsa_v23.ti \
		"${DISTDIR}"/mgs_moc_v20.ti \
		"${DISTDIR}"/mgs_mola_v26.ti \
		"${DISTDIR}"/mgs_tes_v12.ti \
		"${DISTDIR}"/mgsstruct_hga.bsp \
		"${DISTDIR}"/mgsstruct_mager.bsp \
		"${DISTDIR}"/mgs_ext22.bsp \
		"${DISTDIR}"/mgs_ext22_ipng_mgs95j.bsp \
		"${DISTDIR}"/mgs_ext23.bsp \
		"${DISTDIR}"/mgs_ext23_ipng_mgs95j.bsp \
		"${DISTDIR}"/mgs_ext24.bsp \
		"${DISTDIR}"/mgs_ext24_ipng_mgs95j.bsp \
		"${DISTDIR}"/mgs_ext25.bsp \
		"${DISTDIR}"/mgs_ext25_ipng_mgs95j.bsp \
		"${DISTDIR}"/mgs_ext26.bsp \
		"${DISTDIR}"/mgs_ext26_ipng_mgs95j.bsp \
		"${DISTDIR}"/mgs_50year_nominal.bsp \
		"${DISTDIR}"/mgs_hga_hinge_v2.bc \
		"${DISTDIR}"/mgs_hga_ext22.bc \
		"${DISTDIR}"/mgs_hga_ext23.bc \
		"${DISTDIR}"/mgs_hga_ext24.bc \
		"${DISTDIR}"/mgs_hga_ext25.bc \
		"${DISTDIR}"/mgs_hga_ext26.bc \
		"${DISTDIR}"/mgs_sa_hinge_steady_v2.bc \
		"${DISTDIR}"/mgs_sa_ext22.bc \
		"${DISTDIR}"/mgs_sa_ext23.bc \
		"${DISTDIR}"/mgs_sa_ext24.bc \
		"${DISTDIR}"/mgs_sa_ext25.bc \
		"${DISTDIR}"/mgs_sa_ext26.bc \
		"${DISTDIR}"/mgs_ext_roto_all_v9.bc \
		"${DISTDIR}"/mgs_sc_ext22.bc \
		"${DISTDIR}"/mgs_sc_ext23.bc \
		"${DISTDIR}"/mgs_sc_ext24.bc \
		"${DISTDIR}"/mgs_sc_ext25.bc \
		"${DISTDIR}"/mgs_sc_ext26.bc \
		"${DISTDIR}"/mgs_2006_v02.tm
}
