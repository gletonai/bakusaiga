# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Shared JPL NAIF SPICE kernels used across mission kernel packages"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/de-403-masses.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/spk/de403s.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/de405s.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/de421.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/de421.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/de430s.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/de430s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de432s.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/de438s.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de440.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/de440s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de442s.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/pck/earth_070425_370426_predict.bpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/earth_2026_260806_2126_predict.bpc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/earth_topo_201023.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/stations/earth_topo_260814.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/earthstns_itrf93_201023.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/estrack_v07.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/estrack_v07.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/gm_de431.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup365.bsp
	https://naif.jpl.nasa.gov/pub/naif/M01/kernels/spk/mar033-5.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/mar033-7.bsp
	https://naif.jpl.nasa.gov/pub/naif/M01/kernels/spk/mar033_2000-2025.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mgs-m-spice-6-v1.0/mgsp_1000/data/spk/mar063.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/mar097.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/mar097s.bsp
	https://naif.jpl.nasa.gov/pub/naif/M01/kernels/pck/mars_iau2000_v0.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/moon_080317.tf
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/fk/satellites/moon_assoc_me.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/pck/moon_pa_de421_1900_2050.bpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/near-a-spice-6-v1.0/nearsp_1000/data/lsk/naif0007.tls
	https://naif.jpl.nasa.gov/pub/naif/pds/data/clem1-l-spice-6-v1.0/clsp_1000/data/lsk/naif0008.tls
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/lsk/naif0009.tls
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/lsk/naif0010.tls
	https://naif.jpl.nasa.gov/pub/naif/pds/data/mess-e_v_h-spice-6-v1.0/messsp_1000/data/lsk/naif0011.tls
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/pck/pck00006.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/ds1-a_c-spice-6-v1.0/ds1sp_1000/data/pck/pck00007.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/hay-a-spice-6-v1.0/haysp_1000/data/pck/pck00008.tpc
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/pck/pck00009.tpc
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/pck/pck00010.tpc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/fk/rssd0002.tf
"

S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

src_unpack() {
	:;
}

src_install() {
	insinto /usr/share/spice/kernels
	doins \
		"${DISTDIR}"/de-403-masses.tpc \
		"${DISTDIR}"/de403s.bsp \
		"${DISTDIR}"/de405s.bsp \
		"${DISTDIR}"/de421.bsp \
		"${DISTDIR}"/de421.bsp.lbl \
		"${DISTDIR}"/de430s.bsp \
		"${DISTDIR}"/de430s.bsp.lbl \
		"${DISTDIR}"/de432s.bsp \
		"${DISTDIR}"/de438s.bsp \
		"${DISTDIR}"/de440.bsp \
		"${DISTDIR}"/de440s.bsp.lbl \
		"${DISTDIR}"/de442s.bsp \
		"${DISTDIR}"/earth_070425_370426_predict.bpc \
		"${DISTDIR}"/earth_2026_260806_2126_predict.bpc \
		"${DISTDIR}"/earth_topo_201023.tf \
		"${DISTDIR}"/earth_topo_260814.tf \
		"${DISTDIR}"/earthstns_itrf93_201023.bsp \
		"${DISTDIR}"/estrack_v07.bsp \
		"${DISTDIR}"/estrack_v07.tf \
		"${DISTDIR}"/gm_de431.tpc \
		"${DISTDIR}"/jup365.bsp \
		"${DISTDIR}"/mar033-5.bsp \
		"${DISTDIR}"/mar033-7.bsp \
		"${DISTDIR}"/mar033_2000-2025.bsp \
		"${DISTDIR}"/mar063.bsp \
		"${DISTDIR}"/mar097.bsp \
		"${DISTDIR}"/mar097s.bsp \
		"${DISTDIR}"/mars_iau2000_v0.tpc \
		"${DISTDIR}"/moon_080317.tf \
		"${DISTDIR}"/moon_assoc_me.tf \
		"${DISTDIR}"/moon_pa_de421_1900_2050.bpc \
		"${DISTDIR}"/naif0007.tls \
		"${DISTDIR}"/naif0008.tls \
		"${DISTDIR}"/naif0009.tls \
		"${DISTDIR}"/naif0010.tls \
		"${DISTDIR}"/naif0011.tls \
		"${DISTDIR}"/pck00006.tpc \
		"${DISTDIR}"/pck00007.tpc \
		"${DISTDIR}"/pck00008.tpc \
		"${DISTDIR}"/pck00009.tpc \
		"${DISTDIR}"/pck00010.tpc \
		"${DISTDIR}"/rssd0002.tf
}
