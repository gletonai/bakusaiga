# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE generic kernels: PCK, FK, stars, small bodies and DSK shape models"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data_generic.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/Gravity.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/earth_000101_270328_261230.bpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/earth_000101_270328_261230.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/earth_1962_260806_2126_combined.bpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/earth_1962_260806_2126_combined.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/earth_2026_260806_2126_predict.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/earth_620120_260806.bpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/earth_620120_260806.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/earth_fixed.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/geophysical.ker
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/mars_iau2000_v1.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/mars_konopliv_2026_n0066_v1.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/mars_konopliv_2026_v1.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/mars_rotation_reset_v1.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/moon_pa_de403_1950-2198.bpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/moon_pa_de403_1950-2198.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/moon_pa_de418_1950-2050.bpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/moon_pa_de418_1950-2050.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/moon_pa_de421_1900-2050.bpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/moon_pa_de421_1900-2050.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/moon_pa_de440_200625.bpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/moon_pa_de440_200625.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/pck00011_n0066.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/planets/earth_assoc_itrf93.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/jup347_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/jup348_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/jup349_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/moon_assoc_pa.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/moon_de440_250416.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/nep098_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/nep104_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/sat455_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/sat456_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/sat457_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/sat458_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/sat459_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/sat480_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/ura117_nameid.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/stations/dss_17_prelim_itrf93_161110.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/stations/dss_17_prelim_itrf93_190814.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/stations/dss_30_itrf93_210201.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/stations/dss_59_prelim_itrf93_220921.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/stations/dss_69_prelim_itrf93_201215.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/stations/ndosl_140530_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/stations/ndosl_190716_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/stations/ndosl_190716_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/stars/hipparcos.xdb.Z
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/stars/ppm.xdb.Z
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/stars/tycho2.xdb.Z
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/asteroids/codes_300ast_20100725.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/asteroids/codes_300ast_20100725.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/asteroids/codes_300ast_20100725.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/comets/C_G_1000012_2012_2017.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/comets/c2013a1_s105_merged.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/comets/ison.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/comets/siding_spring_8-19-14.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/comets/siding_spring_s46.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/lagrange_point/L1_de441.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/lagrange_point/L2_de441.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/lagrange_point/L4_de441.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/lagrange_point/L5_de441.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/dss_17_prelim_itrf93_190814.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/dss_17_prelim_itrf93_190814.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/dss_30_itrf93_210201.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/dss_30_itrf93_210201.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/dss_59_prelim_itrf93_220921.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/dss_59_prelim_itrf93_220921.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/dss_69_prelim_itrf93_201215.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/dss_69_prelim_itrf93_201215.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/earthstns_fx_260814.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/earthstns_fx_260814.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/earthstns_itrf93_260814.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/earthstns_itrf93_260814.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/ndosl_140530_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/ndosl_140530_v01.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/ndosl_190716_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/ndosl_190716_v01.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/ndosl_190716_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/stations/ndosl_190716_v02.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/satellites/phobos512.bds
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/satellites/phobos512.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/satellites/phobos_2014_09_22.bds
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/satellites/phobos_2014_09_22.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/satellites/phobos_3_3.bds
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/satellites/phobos_3_3.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/eros/near-a-msi-5-erosshape-v1_0_512q.bds
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/eros/near-a-msi-5-erosshape-v1_0_512q.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/eros/near-a-msi-5-erosshape-v1_0_64q.bds
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/eros/near-a-msi-5-erosshape-v1_0_64q.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/itokawa/hay_a_amica_5_itokawashape_v1_0_512q.bds
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/itokawa/hay_a_amica_5_itokawashape_v1_0_512q.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/itokawa/hay_a_amica_5_itokawashape_v1_0_64q.bds
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/itokawa/hay_a_amica_5_itokawashape_v1_0_64q.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/vesta/vesta_gaskell_256.bds
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/vesta/vesta_gaskell_256.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/vesta/vesta_thomas_1997.bds
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/dsk/asteroids/vesta/vesta_thomas_1997.cmt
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
		"${DISTDIR}"/Gravity.tpc \
		"${DISTDIR}"/earth_000101_270328_261230.bpc \
		"${DISTDIR}"/earth_000101_270328_261230.cmt \
		"${DISTDIR}"/earth_1962_260806_2126_combined.bpc \
		"${DISTDIR}"/earth_1962_260806_2126_combined.cmt \
		"${DISTDIR}"/earth_2026_260806_2126_predict.cmt \
		"${DISTDIR}"/earth_620120_260806.bpc \
		"${DISTDIR}"/earth_620120_260806.cmt \
		"${DISTDIR}"/earth_fixed.tf \
		"${DISTDIR}"/geophysical.ker \
		"${DISTDIR}"/mars_iau2000_v1.tpc \
		"${DISTDIR}"/mars_konopliv_2026_n0066_v1.tpc \
		"${DISTDIR}"/mars_konopliv_2026_v1.tpc \
		"${DISTDIR}"/mars_rotation_reset_v1.tpc \
		"${DISTDIR}"/moon_pa_de403_1950-2198.bpc \
		"${DISTDIR}"/moon_pa_de403_1950-2198.cmt \
		"${DISTDIR}"/moon_pa_de418_1950-2050.bpc \
		"${DISTDIR}"/moon_pa_de418_1950-2050.cmt \
		"${DISTDIR}"/moon_pa_de421_1900-2050.bpc \
		"${DISTDIR}"/moon_pa_de421_1900-2050.cmt \
		"${DISTDIR}"/moon_pa_de440_200625.bpc \
		"${DISTDIR}"/moon_pa_de440_200625.cmt \
		"${DISTDIR}"/pck00011_n0066.tpc \
		"${DISTDIR}"/earth_assoc_itrf93.tf \
		"${DISTDIR}"/jup347_nameid.tf \
		"${DISTDIR}"/jup348_nameid.tf \
		"${DISTDIR}"/jup349_nameid.tf \
		"${DISTDIR}"/moon_assoc_pa.tf \
		"${DISTDIR}"/moon_de440_250416.tf \
		"${DISTDIR}"/nep098_nameid.tf \
		"${DISTDIR}"/nep104_nameid.tf \
		"${DISTDIR}"/sat455_nameid.tf \
		"${DISTDIR}"/sat456_nameid.tf \
		"${DISTDIR}"/sat457_nameid.tf \
		"${DISTDIR}"/sat458_nameid.tf \
		"${DISTDIR}"/sat459_nameid.tf \
		"${DISTDIR}"/sat480_nameid.tf \
		"${DISTDIR}"/ura117_nameid.tf \
		"${DISTDIR}"/dss_17_prelim_itrf93_161110.tf \
		"${DISTDIR}"/dss_17_prelim_itrf93_190814.tf \
		"${DISTDIR}"/dss_30_itrf93_210201.tf \
		"${DISTDIR}"/dss_59_prelim_itrf93_220921.tf \
		"${DISTDIR}"/dss_69_prelim_itrf93_201215.tf \
		"${DISTDIR}"/ndosl_140530_v01.tf \
		"${DISTDIR}"/ndosl_190716_v01.tf \
		"${DISTDIR}"/ndosl_190716_v02.tf \
		"${DISTDIR}"/hipparcos.xdb.Z \
		"${DISTDIR}"/ppm.xdb.Z \
		"${DISTDIR}"/tycho2.xdb.Z \
		"${DISTDIR}"/codes_300ast_20100725.bsp \
		"${DISTDIR}"/codes_300ast_20100725.cmt \
		"${DISTDIR}"/codes_300ast_20100725.tf \
		"${DISTDIR}"/C_G_1000012_2012_2017.bsp \
		"${DISTDIR}"/c2013a1_s105_merged.bsp \
		"${DISTDIR}"/ison.bsp \
		"${DISTDIR}"/siding_spring_8-19-14.bsp \
		"${DISTDIR}"/siding_spring_s46.bsp \
		"${DISTDIR}"/L1_de441.bsp \
		"${DISTDIR}"/L2_de441.bsp \
		"${DISTDIR}"/L4_de441.bsp \
		"${DISTDIR}"/L5_de441.bsp \
		"${DISTDIR}"/dss_17_prelim_itrf93_190814.bsp \
		"${DISTDIR}"/dss_17_prelim_itrf93_190814.cmt \
		"${DISTDIR}"/dss_30_itrf93_210201.bsp \
		"${DISTDIR}"/dss_30_itrf93_210201.cmt \
		"${DISTDIR}"/dss_59_prelim_itrf93_220921.bsp \
		"${DISTDIR}"/dss_59_prelim_itrf93_220921.cmt \
		"${DISTDIR}"/dss_69_prelim_itrf93_201215.bsp \
		"${DISTDIR}"/dss_69_prelim_itrf93_201215.cmt \
		"${DISTDIR}"/earthstns_fx_260814.bsp \
		"${DISTDIR}"/earthstns_fx_260814.cmt \
		"${DISTDIR}"/earthstns_itrf93_260814.bsp \
		"${DISTDIR}"/earthstns_itrf93_260814.cmt \
		"${DISTDIR}"/ndosl_140530_v01.bsp \
		"${DISTDIR}"/ndosl_140530_v01.cmt \
		"${DISTDIR}"/ndosl_190716_v01.bsp \
		"${DISTDIR}"/ndosl_190716_v01.cmt \
		"${DISTDIR}"/ndosl_190716_v02.bsp \
		"${DISTDIR}"/ndosl_190716_v02.cmt \
		"${DISTDIR}"/phobos512.bds \
		"${DISTDIR}"/phobos512.cmt \
		"${DISTDIR}"/phobos_2014_09_22.bds \
		"${DISTDIR}"/phobos_2014_09_22.cmt \
		"${DISTDIR}"/phobos_3_3.bds \
		"${DISTDIR}"/phobos_3_3.cmt \
		"${DISTDIR}"/near-a-msi-5-erosshape-v1_0_512q.bds \
		"${DISTDIR}"/near-a-msi-5-erosshape-v1_0_512q.cmt \
		"${DISTDIR}"/near-a-msi-5-erosshape-v1_0_64q.bds \
		"${DISTDIR}"/near-a-msi-5-erosshape-v1_0_64q.cmt \
		"${DISTDIR}"/hay_a_amica_5_itokawashape_v1_0_512q.bds \
		"${DISTDIR}"/hay_a_amica_5_itokawashape_v1_0_512q.cmt \
		"${DISTDIR}"/hay_a_amica_5_itokawashape_v1_0_64q.bds \
		"${DISTDIR}"/hay_a_amica_5_itokawashape_v1_0_64q.cmt \
		"${DISTDIR}"/vesta_gaskell_256.bds \
		"${DISTDIR}"/vesta_gaskell_256.cmt \
		"${DISTDIR}"/vesta_thomas_1997.bds \
		"${DISTDIR}"/vesta_thomas_1997.cmt
}
