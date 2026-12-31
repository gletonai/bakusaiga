# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE New Horizons PDS SPICE kernel set (nh_v11.tm)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/pck/nh_stars_kbo_centaur_v005.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/pck/nh_pcnh_010.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/pck/nh_arrokoth_002.tpc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/sclk/new_horizons_3381.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/dsk/mu69_porter_2024_v01.bds
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/fk/nh_v220.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/fk/nh_soc_misc_v003.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/fk/heliospheric_v004u.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/fk/nh_shape_v002u.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ik/nh_alice_v200.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ik/nh_lorri_v201.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ik/nh_pepssi_v110.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ik/nh_ralph_v100u.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ik/nh_rex_v100.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ik/nh_sdc_v101.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ik/nh_swap_v200.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_de433_od161.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/sat453.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_ura111.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_nep081.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/kbo_centaur_20240729.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_extras.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_stars.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/sb_2002jf56_2.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_plu017.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_plu047_od122.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_pred_alleph_od164.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_recon_e2j_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_recon_j2sep07_prelimv1.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_recon_od077_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_recon_od117_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_recon_pluto_od122_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/spk/nh_recon_arrokoth_od147_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2006_v011.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2007_v006.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2008_v001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2009_v001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2010_v001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2011_v001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2012_v001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2013_v001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2014_v001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2015_v039.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2016_v003.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2017_v014.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2018_v100.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2019_v029.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2020_v016.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2021_v010.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2022_v007.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2023_v004.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2024_v037.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/data/ck/merged_nhpc_2025_v001.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/nh-j_p_ss-spice-6-v1.0/nhsp_1000/extras/mk/nh_v11.tm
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
		"${DISTDIR}"/nh_stars_kbo_centaur_v005.tpc \
		"${DISTDIR}"/nh_pcnh_010.tpc \
		"${DISTDIR}"/nh_arrokoth_002.tpc \
		"${DISTDIR}"/new_horizons_3381.tsc \
		"${DISTDIR}"/mu69_porter_2024_v01.bds \
		"${DISTDIR}"/nh_v220.tf \
		"${DISTDIR}"/nh_soc_misc_v003.tf \
		"${DISTDIR}"/heliospheric_v004u.tf \
		"${DISTDIR}"/nh_shape_v002u.tf \
		"${DISTDIR}"/nh_alice_v200.ti \
		"${DISTDIR}"/nh_lorri_v201.ti \
		"${DISTDIR}"/nh_pepssi_v110.ti \
		"${DISTDIR}"/nh_ralph_v100u.ti \
		"${DISTDIR}"/nh_rex_v100.ti \
		"${DISTDIR}"/nh_sdc_v101.ti \
		"${DISTDIR}"/nh_swap_v200.ti \
		"${DISTDIR}"/nh_de433_od161.bsp \
		"${DISTDIR}"/sat453.bsp \
		"${DISTDIR}"/nh_ura111.bsp \
		"${DISTDIR}"/nh_nep081.bsp \
		"${DISTDIR}"/kbo_centaur_20240729.bsp \
		"${DISTDIR}"/nh_extras.bsp \
		"${DISTDIR}"/nh_stars.bsp \
		"${DISTDIR}"/sb_2002jf56_2.bsp \
		"${DISTDIR}"/nh_plu017.bsp \
		"${DISTDIR}"/nh_plu047_od122.bsp \
		"${DISTDIR}"/nh_pred_alleph_od164.bsp \
		"${DISTDIR}"/nh_recon_e2j_v1.bsp \
		"${DISTDIR}"/nh_recon_j2sep07_prelimv1.bsp \
		"${DISTDIR}"/nh_recon_od077_v01.bsp \
		"${DISTDIR}"/nh_recon_od117_v01.bsp \
		"${DISTDIR}"/nh_recon_pluto_od122_v01.bsp \
		"${DISTDIR}"/nh_recon_arrokoth_od147_v01.bsp \
		"${DISTDIR}"/merged_nhpc_2006_v011.bc \
		"${DISTDIR}"/merged_nhpc_2007_v006.bc \
		"${DISTDIR}"/merged_nhpc_2008_v001.bc \
		"${DISTDIR}"/merged_nhpc_2009_v001.bc \
		"${DISTDIR}"/merged_nhpc_2010_v001.bc \
		"${DISTDIR}"/merged_nhpc_2011_v001.bc \
		"${DISTDIR}"/merged_nhpc_2012_v001.bc \
		"${DISTDIR}"/merged_nhpc_2013_v001.bc \
		"${DISTDIR}"/merged_nhpc_2014_v001.bc \
		"${DISTDIR}"/merged_nhpc_2015_v039.bc \
		"${DISTDIR}"/merged_nhpc_2016_v003.bc \
		"${DISTDIR}"/merged_nhpc_2017_v014.bc \
		"${DISTDIR}"/merged_nhpc_2018_v100.bc \
		"${DISTDIR}"/merged_nhpc_2019_v029.bc \
		"${DISTDIR}"/merged_nhpc_2020_v016.bc \
		"${DISTDIR}"/merged_nhpc_2021_v010.bc \
		"${DISTDIR}"/merged_nhpc_2022_v007.bc \
		"${DISTDIR}"/merged_nhpc_2023_v004.bc \
		"${DISTDIR}"/merged_nhpc_2024_v037.bc \
		"${DISTDIR}"/merged_nhpc_2025_v001.bc \
		"${DISTDIR}"/nh_v11.tm
}
