# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE ROSETTA mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORER_050302_050307_00008.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORER_050302_050307_00009.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORER_050302_050307_00012.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORER_050302_050307_00014.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORER_050302_050307_00016.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORER_051129_051129_00001.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORFR_071112_071114_00008.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORFR_071112_071114_00009.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORFR_071112_071114_00012.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORFR_071112_071114_00013.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORFR_071112_071115_00014.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORFR_071112_071115_00016.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORFR_071114_071116_00001.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORHR_040226_140523_00001.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORHR_040302_140524_00008.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORHR_040302_140524_00009.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORHR_040302_140524_00012.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORHR_040302_140524_00013.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORHR_040302_140524_00014.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORHR_040302_140524_00016.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORMR_070224_070225_00008.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORMR_070224_070225_00009.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORMR_070224_070225_00012.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORMR_070224_070225_00013.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORMR_070224_070225_00014.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORMR_070224_070225_00016.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/ORMR_070227_070228_00001.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/spk/former_versions/PAN_1998-2010.bsp
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/ros_triv.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/churyumov.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_040331_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_040415_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_040505_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_040513_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_040521_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_040724_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_040827_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_040913_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_041009_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_041102_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_041203_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_041224_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_050331_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_050420_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_050519_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/sclk/former_versions/ros_050615_step.tsc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_040302_050301_00019.bc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_040302_050301_00021.bc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_040302_050303_00013.bc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_040302_050303_00014.bc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_040302_050303_00016.bc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_040302_050305_00022.bc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_FDLRMA_DAP040302093352_00008.bc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_FDLRMA_DAP040302093352_00010.bc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_FDLRMA_DAP040302093352_00011.bc
	https://naif.jpl.nasa.gov/pub/naif/ROSETTA/kernels/ck/former_versions/ATNR_FDLRMA_DAP040302093352_00012.bc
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
		"${DISTDIR}"/ORER_050302_050307_00008.bsp \
		"${DISTDIR}"/ORER_050302_050307_00009.bsp \
		"${DISTDIR}"/ORER_050302_050307_00012.bsp \
		"${DISTDIR}"/ORER_050302_050307_00014.bsp \
		"${DISTDIR}"/ORER_050302_050307_00016.bsp \
		"${DISTDIR}"/ORER_051129_051129_00001.bsp \
		"${DISTDIR}"/ORFR_071112_071114_00008.bsp \
		"${DISTDIR}"/ORFR_071112_071114_00009.bsp \
		"${DISTDIR}"/ORFR_071112_071114_00012.bsp \
		"${DISTDIR}"/ORFR_071112_071114_00013.bsp \
		"${DISTDIR}"/ORFR_071112_071115_00014.bsp \
		"${DISTDIR}"/ORFR_071112_071115_00016.bsp \
		"${DISTDIR}"/ORFR_071114_071116_00001.bsp \
		"${DISTDIR}"/ORHR_040226_140523_00001.bsp \
		"${DISTDIR}"/ORHR_040302_140524_00008.bsp \
		"${DISTDIR}"/ORHR_040302_140524_00009.bsp \
		"${DISTDIR}"/ORHR_040302_140524_00012.bsp \
		"${DISTDIR}"/ORHR_040302_140524_00013.bsp \
		"${DISTDIR}"/ORHR_040302_140524_00014.bsp \
		"${DISTDIR}"/ORHR_040302_140524_00016.bsp \
		"${DISTDIR}"/ORMR_070224_070225_00008.bsp \
		"${DISTDIR}"/ORMR_070224_070225_00009.bsp \
		"${DISTDIR}"/ORMR_070224_070225_00012.bsp \
		"${DISTDIR}"/ORMR_070224_070225_00013.bsp \
		"${DISTDIR}"/ORMR_070224_070225_00014.bsp \
		"${DISTDIR}"/ORMR_070224_070225_00016.bsp \
		"${DISTDIR}"/ORMR_070227_070228_00001.bsp \
		"${DISTDIR}"/PAN_1998-2010.bsp \
		"${DISTDIR}"/ros_triv.tsc \
		"${DISTDIR}"/churyumov.tsc \
		"${DISTDIR}"/ros_040331_step.tsc \
		"${DISTDIR}"/ros_040415_step.tsc \
		"${DISTDIR}"/ros_040505_step.tsc \
		"${DISTDIR}"/ros_040513_step.tsc \
		"${DISTDIR}"/ros_040521_step.tsc \
		"${DISTDIR}"/ros_040724_step.tsc \
		"${DISTDIR}"/ros_040827_step.tsc \
		"${DISTDIR}"/ros_040913_step.tsc \
		"${DISTDIR}"/ros_041009_step.tsc \
		"${DISTDIR}"/ros_041102_step.tsc \
		"${DISTDIR}"/ros_041203_step.tsc \
		"${DISTDIR}"/ros_041224_step.tsc \
		"${DISTDIR}"/ros_050331_step.tsc \
		"${DISTDIR}"/ros_050420_step.tsc \
		"${DISTDIR}"/ros_050519_step.tsc \
		"${DISTDIR}"/ros_050615_step.tsc \
		"${DISTDIR}"/ATNR_040302_050301_00019.bc \
		"${DISTDIR}"/ATNR_040302_050301_00021.bc \
		"${DISTDIR}"/ATNR_040302_050303_00013.bc \
		"${DISTDIR}"/ATNR_040302_050303_00014.bc \
		"${DISTDIR}"/ATNR_040302_050303_00016.bc \
		"${DISTDIR}"/ATNR_040302_050305_00022.bc \
		"${DISTDIR}"/ATNR_FDLRMA_DAP040302093352_00008.bc \
		"${DISTDIR}"/ATNR_FDLRMA_DAP040302093352_00010.bc \
		"${DISTDIR}"/ATNR_FDLRMA_DAP040302093352_00011.bc \
		"${DISTDIR}"/ATNR_FDLRMA_DAP040302093352_00012.bc
}
