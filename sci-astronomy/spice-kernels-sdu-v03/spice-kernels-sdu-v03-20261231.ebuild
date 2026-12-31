# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Stardust PDS SPICE kernel set (sdu_v03.tm)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/pck/sdu_annefrank_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/pck/sdu_wild2_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/pck/sdu_tempel1_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/sclk/sdu_sclkscet_00186.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/fk/sdu_v22.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ik/sdu_dfmi_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ik/sdu_navcam_v24.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_ant_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_1999.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2000.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2001.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2002.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2003_w2.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_w2_opnav.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2004.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2005_return.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_s_src.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_tempel1_ssd_s154.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2006.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2007.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2008.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2009.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2010.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2011_t1.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/spk/sdu_l_2011_runout.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_coll_nom_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_nc_rec_v3_type2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_1999_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_2000_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_2001_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_2002_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_2003_w2_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_2004_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_2005_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_next.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_w2_opnav.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/data/ck/sdu_sc_rec_t1_opnav.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/sdu-c-spice-6-v1.0/sdsp_1000/extras/mk/sdu_v03.tm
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
		"${DISTDIR}"/sdu_annefrank_v01.tpc \
		"${DISTDIR}"/sdu_wild2_v01.tpc \
		"${DISTDIR}"/sdu_tempel1_v01.tpc \
		"${DISTDIR}"/sdu_sclkscet_00186.tsc \
		"${DISTDIR}"/sdu_v22.tf \
		"${DISTDIR}"/sdu_dfmi_v10.ti \
		"${DISTDIR}"/sdu_navcam_v24.ti \
		"${DISTDIR}"/sdu_ant_v01.bsp \
		"${DISTDIR}"/sdu_l_1999.bsp \
		"${DISTDIR}"/sdu_l_2000.bsp \
		"${DISTDIR}"/sdu_l_2001.bsp \
		"${DISTDIR}"/sdu_l_2002.bsp \
		"${DISTDIR}"/sdu_l_2003_w2.bsp \
		"${DISTDIR}"/sdu_w2_opnav.bsp \
		"${DISTDIR}"/sdu_l_2004.bsp \
		"${DISTDIR}"/sdu_l_2005_return.bsp \
		"${DISTDIR}"/sdu_s_src.bsp \
		"${DISTDIR}"/sdu_tempel1_ssd_s154.bsp \
		"${DISTDIR}"/sdu_l_2006.bsp \
		"${DISTDIR}"/sdu_l_2007.bsp \
		"${DISTDIR}"/sdu_l_2008.bsp \
		"${DISTDIR}"/sdu_l_2009.bsp \
		"${DISTDIR}"/sdu_l_2010.bsp \
		"${DISTDIR}"/sdu_l_2011_t1.bsp \
		"${DISTDIR}"/sdu_l_2011_runout.bsp \
		"${DISTDIR}"/sdu_coll_nom_v1.bc \
		"${DISTDIR}"/sdu_nc_rec_v3_type2.bc \
		"${DISTDIR}"/sdu_sc_rec_1999_v2.bc \
		"${DISTDIR}"/sdu_sc_rec_2000_v2.bc \
		"${DISTDIR}"/sdu_sc_rec_2001_v2.bc \
		"${DISTDIR}"/sdu_sc_rec_2002_v2.bc \
		"${DISTDIR}"/sdu_sc_rec_2003_w2_v2.bc \
		"${DISTDIR}"/sdu_sc_rec_2004_v2.bc \
		"${DISTDIR}"/sdu_sc_rec_2005_v2.bc \
		"${DISTDIR}"/sdu_sc_rec_next.bc \
		"${DISTDIR}"/sdu_sc_rec_w2_opnav.bc \
		"${DISTDIR}"/sdu_sc_rec_t1_opnav.bc \
		"${DISTDIR}"/sdu_v03.tm
}
