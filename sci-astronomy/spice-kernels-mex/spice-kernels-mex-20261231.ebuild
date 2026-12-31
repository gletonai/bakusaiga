# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE MEX mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORHM_PSTPIX_DB______________00017.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORHM_PSTPIX_DB______________00021.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORHM_PSTPIX_DB______________00027.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMF_PSTPIX_DB______________00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMF_PSTPIX_DB______________00001.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031222180906_00037.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031222180906_00038.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031222180906_00039.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031222180906_00041.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031222180906_00042.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031222180906_00044.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031222180906_00047.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031222180906_00049.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031222180906_00051.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031223062213_00030.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_031230000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040201000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040201000000_00044.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040201000000_00047.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040201000000_00049.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040201000000_00051.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040201000000_00052.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040201000000_00055.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040201000000_00056.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040201000000_00057.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040301000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040301000000_00055.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040301000000_00056.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040301000000_00057.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040301000000_00060.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040401000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040501000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040601000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040701000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040801000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_040901000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_041001000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_041101000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_041201000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_050101000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_050201000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/ORMM_PSTPIX_DB_050301000000_00000.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/beagle2_sample_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/spk/former_versions/mex_cruise.cmt
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/sclk/former_versions/mex_030618_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/sclk/former_versions/mex_030714_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/sclk/former_versions/mex_030722_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/sclk/former_versions/mex_030915_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/sclk/former_versions/mex_031209_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/sclk/former_versions/mex_fake.tsc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/sclk/former_versions/mex_fake_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/pck/former_versions/EarthHighPrecision_2003Jun10.bpc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/pck/former_versions/EarthHighPrecision_2003Jun29.bpc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/pck/former_versions/EarthHighPrecision_2003Jun29.cmt
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ik/former_versions/mex_aspera_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ik/former_versions/mex_hrsc_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ik/former_versions/mex_hrsc_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/fk/former_versions/mex_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/fk/former_versions/mex_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/fk/former_versions/mex_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/fk/former_versions/mex_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/fk/former_versions/mex_v04.tf
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00017.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00018.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00019.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00020.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00021.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00027.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00032.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00032_sclk0915.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00037.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00038.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00039.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00040.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00041.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00042.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00044.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00045.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00046.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00047.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00048.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00050.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00052.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00055.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00056.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00057.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00060.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00061.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP030602191822_00062.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/ATNM_PSTPIX_DBP040111000000_00000.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/mex_map_pred_030408.bc
	https://naif.jpl.nasa.gov/pub/naif/MEX/kernels/ck/former_versions/mex_map_sample_v3.cmt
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
		"${DISTDIR}"/ORHM_PSTPIX_DB______________00017.bsp \
		"${DISTDIR}"/ORHM_PSTPIX_DB______________00021.bsp \
		"${DISTDIR}"/ORHM_PSTPIX_DB______________00027.bsp \
		"${DISTDIR}"/ORMF_PSTPIX_DB______________00000.bsp \
		"${DISTDIR}"/ORMF_PSTPIX_DB______________00001.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031222180906_00037.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031222180906_00038.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031222180906_00039.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031222180906_00041.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031222180906_00042.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031222180906_00044.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031222180906_00047.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031222180906_00049.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031222180906_00051.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031223062213_00030.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_031230000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040201000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040201000000_00044.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040201000000_00047.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040201000000_00049.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040201000000_00051.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040201000000_00052.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040201000000_00055.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040201000000_00056.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040201000000_00057.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040301000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040301000000_00055.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040301000000_00056.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040301000000_00057.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040301000000_00060.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040401000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040501000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040601000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040701000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040801000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_040901000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_041001000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_041101000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_041201000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_050101000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_050201000000_00000.bsp \
		"${DISTDIR}"/ORMM_PSTPIX_DB_050301000000_00000.bsp \
		"${DISTDIR}"/beagle2_sample_v2.bsp \
		"${DISTDIR}"/mex_cruise.cmt \
		"${DISTDIR}"/mex_030618_step.tsc \
		"${DISTDIR}"/mex_030714_step.tsc \
		"${DISTDIR}"/mex_030722_step.tsc \
		"${DISTDIR}"/mex_030915_step.tsc \
		"${DISTDIR}"/mex_031209_step.tsc \
		"${DISTDIR}"/mex_fake.tsc \
		"${DISTDIR}"/mex_fake_v2.tsc \
		"${DISTDIR}"/EarthHighPrecision_2003Jun10.bpc \
		"${DISTDIR}"/EarthHighPrecision_2003Jun29.bpc \
		"${DISTDIR}"/EarthHighPrecision_2003Jun29.cmt \
		"${DISTDIR}"/mex_aspera_v01.ti \
		"${DISTDIR}"/mex_hrsc_v00.ti \
		"${DISTDIR}"/mex_hrsc_v01.ti \
		"${DISTDIR}"/mex_v00.tf \
		"${DISTDIR}"/mex_v01.tf \
		"${DISTDIR}"/mex_v02.tf \
		"${DISTDIR}"/mex_v03.tf \
		"${DISTDIR}"/mex_v04.tf \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00017.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00018.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00019.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00020.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00021.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00027.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00032.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00032_sclk0915.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00037.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00038.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00039.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00040.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00041.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00042.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00044.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00045.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00046.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00047.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00048.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00050.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00052.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00055.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00056.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00057.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00060.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00061.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP030602191822_00062.bc \
		"${DISTDIR}"/ATNM_PSTPIX_DBP040111000000_00000.bc \
		"${DISTDIR}"/mex_map_pred_030408.bc \
		"${DISTDIR}"/mex_map_sample_v3.cmt
}
