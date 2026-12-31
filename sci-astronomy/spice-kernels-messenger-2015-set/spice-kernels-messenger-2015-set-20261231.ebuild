# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE MESSENGER 2015 metakernel kernel set (PDS archive)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/pck/pck00010_msgr_v23.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/sclk/messenger_2548.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/fk/msgr_dyn_v600.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/fk/msgr_v231.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ik/msgr_epps_v100.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ik/msgr_grns_v110.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ik/msgr_mag_v021.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ik/msgr_mascs_v100.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ik/msgr_mdis_v160.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ik/msgr_mla_v010.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ik/msgr_rs_v111.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ik/msgr_xrs_v001.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/spk/msgr_antenna_v000.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/spk/msgr_040803_150430_150430_od431sc_2.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ck/msgr_1501_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ck/msgr_1502_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ck/msgr_1503_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ck/msgr_1504_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/ck/msgr_mdis_gm040819_150430v1.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/extras/mk/msgr_2015_v02.tm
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
		"${DISTDIR}"/pck00010_msgr_v23.tpc \
		"${DISTDIR}"/messenger_2548.tsc \
		"${DISTDIR}"/msgr_dyn_v600.tf \
		"${DISTDIR}"/msgr_v231.tf \
		"${DISTDIR}"/msgr_epps_v100.ti \
		"${DISTDIR}"/msgr_grns_v110.ti \
		"${DISTDIR}"/msgr_mag_v021.ti \
		"${DISTDIR}"/msgr_mascs_v100.ti \
		"${DISTDIR}"/msgr_mdis_v160.ti \
		"${DISTDIR}"/msgr_mla_v010.ti \
		"${DISTDIR}"/msgr_rs_v111.ti \
		"${DISTDIR}"/msgr_xrs_v001.ti \
		"${DISTDIR}"/msgr_antenna_v000.bsp \
		"${DISTDIR}"/msgr_040803_150430_150430_od431sc_2.bsp \
		"${DISTDIR}"/msgr_1501_v01.bc \
		"${DISTDIR}"/msgr_1502_v01.bc \
		"${DISTDIR}"/msgr_1503_v01.bc \
		"${DISTDIR}"/msgr_1504_v01.bc \
		"${DISTDIR}"/msgr_mdis_gm040819_150430v1.bc \
		"${DISTDIR}"/msgr_2015_v02.tm
}
