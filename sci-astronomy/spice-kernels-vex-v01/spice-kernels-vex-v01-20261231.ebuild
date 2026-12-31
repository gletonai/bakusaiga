# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Venus Express PDS SPICE kernel set (VEX_V01.TM)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_T6_P051109051109_00570.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2005_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2006_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2007_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2008_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2009_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2010_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2011_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2012_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2013_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/ATNV_MEASURED_2014_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_ASPERA_SAF_051109_01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_BOOM_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_SA_2006_V0001.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_SA_2007_V0001.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_SA_2008_V0033.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_SA_2009_V0032.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_SA_2010_V0048.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_SA_2011_V0052.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_SA_2012_V0046.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_SA_2013_V0048.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_SA_2014_V0044.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2005_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2006_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2007_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2008_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2009_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2010_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2011_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2012_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2013_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/CK/VEX_VIRTIS_2014_V01.BC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/FK/EARTH_TOPO_050714.TF
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/FK/EARTHFIXEDITRF93.TF
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/FK/ESTRACK_V03.TF
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/FK/RSSD0003.TF
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/FK/VEX_V11.TF
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/IK/VEX_ASPERA4_V03.TI
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/IK/VEX_PFS_V02.TI
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/IK/VEX_SOIR_V02.TI
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/IK/VEX_VIRTIS_V04.TI
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/IK/VEX_VMC_V05.TI
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/LSK/NAIF0011.TLS
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/PCK/PCK00010.TPC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/PCK/DE403_MASSES.TPC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/PCK/EARTH_000101_150330_150107.BPC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/SCLK/VEX_141112_STEP.TSC
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/SPK/DE405.BSP
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/SPK/EARTHSTNS_ITRF93_050714.BSP
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/SPK/ESTRACK_V03.BSP
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/SPK/ORVM_T19___________00001.BSP
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/SPK/VEX_STRUCT_V01.BSP
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/DATA/SPK/OUTERPLANETS_V0003.BSP
	https://naif.jpl.nasa.gov/pub/naif/pds/data/vex-e_v-spice-6-v2.0/vexsp_2000/EXTRAS/MK/VEX_V01.TM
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
		"${DISTDIR}"/ATNV_T6_P051109051109_00570.BC \
		"${DISTDIR}"/ATNV_MEASURED_2005_V01.BC \
		"${DISTDIR}"/ATNV_MEASURED_2006_V01.BC \
		"${DISTDIR}"/ATNV_MEASURED_2007_V01.BC \
		"${DISTDIR}"/ATNV_MEASURED_2008_V01.BC \
		"${DISTDIR}"/ATNV_MEASURED_2009_V01.BC \
		"${DISTDIR}"/ATNV_MEASURED_2010_V01.BC \
		"${DISTDIR}"/ATNV_MEASURED_2011_V01.BC \
		"${DISTDIR}"/ATNV_MEASURED_2012_V01.BC \
		"${DISTDIR}"/ATNV_MEASURED_2013_V01.BC \
		"${DISTDIR}"/ATNV_MEASURED_2014_V01.BC \
		"${DISTDIR}"/VEX_ASPERA_SAF_051109_01.BC \
		"${DISTDIR}"/VEX_BOOM_V01.BC \
		"${DISTDIR}"/VEX_SA_2006_V0001.BC \
		"${DISTDIR}"/VEX_SA_2007_V0001.BC \
		"${DISTDIR}"/VEX_SA_2008_V0033.BC \
		"${DISTDIR}"/VEX_SA_2009_V0032.BC \
		"${DISTDIR}"/VEX_SA_2010_V0048.BC \
		"${DISTDIR}"/VEX_SA_2011_V0052.BC \
		"${DISTDIR}"/VEX_SA_2012_V0046.BC \
		"${DISTDIR}"/VEX_SA_2013_V0048.BC \
		"${DISTDIR}"/VEX_SA_2014_V0044.BC \
		"${DISTDIR}"/VEX_VIRTIS_2005_V01.BC \
		"${DISTDIR}"/VEX_VIRTIS_2006_V01.BC \
		"${DISTDIR}"/VEX_VIRTIS_2007_V01.BC \
		"${DISTDIR}"/VEX_VIRTIS_2008_V01.BC \
		"${DISTDIR}"/VEX_VIRTIS_2009_V01.BC \
		"${DISTDIR}"/VEX_VIRTIS_2010_V01.BC \
		"${DISTDIR}"/VEX_VIRTIS_2011_V01.BC \
		"${DISTDIR}"/VEX_VIRTIS_2012_V01.BC \
		"${DISTDIR}"/VEX_VIRTIS_2013_V01.BC \
		"${DISTDIR}"/VEX_VIRTIS_2014_V01.BC \
		"${DISTDIR}"/EARTH_TOPO_050714.TF \
		"${DISTDIR}"/EARTHFIXEDITRF93.TF \
		"${DISTDIR}"/ESTRACK_V03.TF \
		"${DISTDIR}"/RSSD0003.TF \
		"${DISTDIR}"/VEX_V11.TF \
		"${DISTDIR}"/VEX_ASPERA4_V03.TI \
		"${DISTDIR}"/VEX_PFS_V02.TI \
		"${DISTDIR}"/VEX_SOIR_V02.TI \
		"${DISTDIR}"/VEX_VIRTIS_V04.TI \
		"${DISTDIR}"/VEX_VMC_V05.TI \
		"${DISTDIR}"/NAIF0011.TLS \
		"${DISTDIR}"/PCK00010.TPC \
		"${DISTDIR}"/DE403_MASSES.TPC \
		"${DISTDIR}"/EARTH_000101_150330_150107.BPC \
		"${DISTDIR}"/VEX_141112_STEP.TSC \
		"${DISTDIR}"/DE405.BSP \
		"${DISTDIR}"/EARTHSTNS_ITRF93_050714.BSP \
		"${DISTDIR}"/ESTRACK_V03.BSP \
		"${DISTDIR}"/ORVM_T19___________00001.BSP \
		"${DISTDIR}"/VEX_STRUCT_V01.BSP \
		"${DISTDIR}"/OUTERPLANETS_V0003.BSP \
		"${DISTDIR}"/VEX_V01.TM
}
