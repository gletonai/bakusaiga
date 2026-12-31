# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Deep Space 1 PDS SPICE kernel set (ds1_v01.tm)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/pck/ds1_borrelly_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/pck/ds1_braille_v02.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/fk/ds1_v70.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ik/ds1_micas_v32.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ik/ds1_pepe_v20.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/sclk/ds1_sclkscet_00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/spk/ds1_radionav.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/spk/ds1_opnav_borrelly.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/spk/ds1_opnav_braille.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ck/ds1_sa_1998.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ck/ds1_sa_1999.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ck/ds1_sa_2000.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ck/ds1_sa_2001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ck/ds1_sc_1998.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ck/ds1_sc_1999.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ck/ds1_sc_2000.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/ck/ds1_sc_2001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/extras/mk/ds1_v01.tm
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
		"${DISTDIR}"/ds1_borrelly_v01.tpc \
		"${DISTDIR}"/ds1_braille_v02.tpc \
		"${DISTDIR}"/ds1_v70.tf \
		"${DISTDIR}"/ds1_micas_v32.ti \
		"${DISTDIR}"/ds1_pepe_v20.ti \
		"${DISTDIR}"/ds1_sclkscet_00071.tsc \
		"${DISTDIR}"/ds1_radionav.bsp \
		"${DISTDIR}"/ds1_opnav_borrelly.bsp \
		"${DISTDIR}"/ds1_opnav_braille.bsp \
		"${DISTDIR}"/ds1_sa_1998.bc \
		"${DISTDIR}"/ds1_sa_1999.bc \
		"${DISTDIR}"/ds1_sa_2000.bc \
		"${DISTDIR}"/ds1_sa_2001.bc \
		"${DISTDIR}"/ds1_sc_1998.bc \
		"${DISTDIR}"/ds1_sc_1999.bc \
		"${DISTDIR}"/ds1_sc_2000.bc \
		"${DISTDIR}"/ds1_sc_2001.bc \
		"${DISTDIR}"/ds1_v01.tm
}
