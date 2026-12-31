# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE NEAR Shoemaker PDS SPICE kernel set (near_v01.tm)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/pck/erosatt_1998329_2001157_v01.bpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/pck/erosatt_1999304_2001151.bpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/sclk/near_171.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ik/grs12.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ik/msi15.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ik/nis14.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ik/nlr04.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ik/xrs12.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/fk/eros_fixed.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/spk/stations.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/spk/eros80.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/spk/erosephem_1999004_2002181.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/spk/math9749.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/spk/near_cruise_nav_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/spk/near_erosorbit_nav_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/spk/near_eroslanded_nav_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19960220_19960401_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19960401_19960628_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19960701_19961001_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19961001_19970101_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19961231_19970401_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19970331_19970701_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19970630_19971001_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19970930_19980101_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19980101_19980401_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19980401_19980630_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19980630_19981001_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19980930_19990101_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19981231_19990401_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19990331_19990701_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19990630_19991001_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19990930_20000101_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_19991231_20000401_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_20000331_20000701_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_20000630_20001001_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_20000930_20001231_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/ck/near_20010101_20010228_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/extras/mk/near_v01.tm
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
		"${DISTDIR}"/erosatt_1998329_2001157_v01.bpc \
		"${DISTDIR}"/erosatt_1999304_2001151.bpc \
		"${DISTDIR}"/near_171.tsc \
		"${DISTDIR}"/grs12.ti \
		"${DISTDIR}"/msi15.ti \
		"${DISTDIR}"/nis14.ti \
		"${DISTDIR}"/nlr04.ti \
		"${DISTDIR}"/xrs12.ti \
		"${DISTDIR}"/eros_fixed.tf \
		"${DISTDIR}"/stations.bsp \
		"${DISTDIR}"/eros80.bsp \
		"${DISTDIR}"/erosephem_1999004_2002181.bsp \
		"${DISTDIR}"/math9749.bsp \
		"${DISTDIR}"/near_cruise_nav_v1.bsp \
		"${DISTDIR}"/near_erosorbit_nav_v1.bsp \
		"${DISTDIR}"/near_eroslanded_nav_v1.bsp \
		"${DISTDIR}"/near_19960220_19960401_v01.bc \
		"${DISTDIR}"/near_19960401_19960628_v01.bc \
		"${DISTDIR}"/near_19960701_19961001_v01.bc \
		"${DISTDIR}"/near_19961001_19970101_v01.bc \
		"${DISTDIR}"/near_19961231_19970401_v01.bc \
		"${DISTDIR}"/near_19970331_19970701_v01.bc \
		"${DISTDIR}"/near_19970630_19971001_v01.bc \
		"${DISTDIR}"/near_19970930_19980101_v01.bc \
		"${DISTDIR}"/near_19980101_19980401_v01.bc \
		"${DISTDIR}"/near_19980401_19980630_v01.bc \
		"${DISTDIR}"/near_19980630_19981001_v01.bc \
		"${DISTDIR}"/near_19980930_19990101_v01.bc \
		"${DISTDIR}"/near_19981231_19990401_v01.bc \
		"${DISTDIR}"/near_19990331_19990701_v01.bc \
		"${DISTDIR}"/near_19990630_19991001_v01.bc \
		"${DISTDIR}"/near_19990930_20000101_v01.bc \
		"${DISTDIR}"/near_19991231_20000401_v01.bc \
		"${DISTDIR}"/near_20000331_20000701_v01.bc \
		"${DISTDIR}"/near_20000630_20001001_v01.bc \
		"${DISTDIR}"/near_20000930_20001231_v01.bc \
		"${DISTDIR}"/near_20010101_20010228_v01.bc \
		"${DISTDIR}"/near_v01.tm
}
