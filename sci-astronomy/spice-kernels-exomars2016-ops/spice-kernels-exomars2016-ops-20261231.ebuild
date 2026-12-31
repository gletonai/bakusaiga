# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE EXOMARS2016 operational metakernel set v535_20261230_001"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_edm_sop_axis_20161016_20161019_f20160921_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_edm_sop_spin_20161016_20161019_f20160921_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_acs_sop_default_20160314_21000101_s20160719_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_acs_scm_20160314_20161101_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_acs_spm_20161101_20170301_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_acs_sam_20170301_20180311_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_acs_ssm_20180311_20190101_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_acs_ssm_20190101_20200101_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_acs_ssm_20200101_20210101_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_cassis_tel_20160407_20281231_s20261026_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_sop_default_20160404_21000101_s20160719_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_scp_20160404_20161019_s20160414_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_scm_20160404_20161121_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_spm_20161121_20170302_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_sam_20170301_20180314_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_ssm_20180314_20190101_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_ssm_20190101_20200101_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_ssm_20200101_20201231_s20210611_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_ssm_20210101_20220101_s20220103_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_ssm_20220101_20230101_s20221220_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_nomad_ssm_20230101_20240101_s20240603_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_scm_20160315_20161101_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_spm_20161101_20170301_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_sam_20170301_20180311_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_ssm_20180311_20190101_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_ssm_20190101_20200101_s20191109_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_ssm_20200101_20210101_s20210113_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_ssm_20210101_20220101_s20220214_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_ssm_20220101_20230101_s20221220_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_ssm_20230101_20240101_s20240104_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_ssm_20240101_20250101_s20250126_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_ssm_20250101_20260101_s20260205_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_hga_ssm_20260101_20261227_s20261201_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_scm_20160315_20161101_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_spm_20161101_20170301_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_sam_20170301_20180311_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_ssm_20180311_20190101_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_ssm_20190101_20200101_s20191109_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_ssm_20200101_20210101_s20210113_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_ssm_20210101_20220101_s20220214_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_ssm_20220101_20230101_s20221220_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_ssm_20230101_20240101_s20240104_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_ssm_20240101_20250101_s20250126_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_ssm_20250101_20260101_s20260205_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sa_ssm_20260101_20261227_s20261201_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_fpp_015_01_20160314_20170315_s20200821_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_fsp_276_01_20180222_20230422_s20230330_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_fsp_470_01_20260731_20270109_s20261201_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_scm_20160315_20161101_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_spm_20161101_20170301_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_sam_20170301_20180311_s20191109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_ssm_20180311_20190101_s20191109_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_ssm_20190101_20200101_s20191109_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_ssm_20200101_20210101_s20210113_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_ssm_20210101_20220101_s20220214_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_ssm_20220101_20230101_s20221220_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_ssm_20230101_20240101_s20240104_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_ssm_20240101_20250101_s20241207_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_ssm_20250101_20260101_s20260205_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ck/em16_tgo_sc_ssm_20260101_20261227_s20261201_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/fk/em16_tgo_v27.tf
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/fk/em16_edm_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/fk/em16_tgo_ops_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/fk/em16_tgo_sci_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/fk/em16_dsk_surfaces_v04.tf
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/fk/earthstns_ru_20210706.tf
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/fk/em16_tgo_relay_locations_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ik/em16_tgo_acs_v09.ti
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ik/em16_tgo_cassis_v09.ti
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ik/em16_tgo_frend_v06.ti
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ik/em16_tgo_nomad_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ik/em16_tgo_str_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/ik/em16_edm_deca_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/pck/pck00011_n0066_mars_moons_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/pck/earth_000101_270327_261229.bpc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/sclk/em16_tgo_fict_20180215.tsc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/sclk/em16_tgo_step_20261229.tsc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/sclk/em16_edm_fict_20160921.tsc
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_struct_v05.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_cog_000_20160314_20300101_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_cog_276_01_20180220_20230422_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_cog_454_01_20220101_20260919_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_cog_470_01_20260801_20270109_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_048_01_20180227_20181231_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_065_01_20181120_20190429_v03.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_082_01_20190318_20190903_v03.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_099_01_20190716_20191228_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_116_01_20191111_20200425_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_133_01_20200309_20200822_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_150_01_20200706_20201219_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_167_01_20201102_20210417_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_184_01_20210301_20211002_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_201_01_20210628_20211211_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_218_01_20211025_20220409_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_235_01_20220221_20220806_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_252_01_20220620_20221203_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_267_01_20221004_20230318_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_284_01_20230124_20230805_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_301_01_20230527_20231111_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_318_01_20230925_20240309_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_335_01_20240113_20240706_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_352_01_20240520_20241102_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_369_01_20240916_20250301_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_386_01_20250113_20250628_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_403_01_20250512_20251025_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_420_01_20250811_20260221_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_437_01_20251229_20260620_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_454_01_20260504_20261017_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_fsp_470_01_20260810_20270206_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_edm_sot_landing_site_20161020_21000101_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_edm_fpd_028_01_20161016_20161020_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/mar097_20160314_20500101.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/outerplanets_v0004.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/c2025_n1_atlas_hor_20250921_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/earthstns_ru_20210706.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/spk/em16_tgo_relay_locations_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/EXOMARS2016/kernels/mk/em16_ops_v535_20261230_001.tm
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
		"${DISTDIR}"/em16_edm_sop_axis_20161016_20161019_f20160921_v02.bc \
		"${DISTDIR}"/em16_edm_sop_spin_20161016_20161019_f20160921_v01.bc \
		"${DISTDIR}"/em16_tgo_acs_sop_default_20160314_21000101_s20160719_v01.bc \
		"${DISTDIR}"/em16_tgo_acs_scm_20160314_20161101_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_acs_spm_20161101_20170301_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_acs_sam_20170301_20180311_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_acs_ssm_20180311_20190101_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_acs_ssm_20190101_20200101_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_acs_ssm_20200101_20210101_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_cassis_tel_20160407_20281231_s20261026_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_sop_default_20160404_21000101_s20160719_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_scp_20160404_20161019_s20160414_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_scm_20160404_20161121_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_spm_20161121_20170302_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_sam_20170301_20180314_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_ssm_20180314_20190101_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_ssm_20190101_20200101_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_ssm_20200101_20201231_s20210611_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_ssm_20210101_20220101_s20220103_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_ssm_20220101_20230101_s20221220_v01.bc \
		"${DISTDIR}"/em16_tgo_nomad_ssm_20230101_20240101_s20240603_v01.bc \
		"${DISTDIR}"/em16_tgo_hga_scm_20160315_20161101_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_hga_spm_20161101_20170301_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_hga_sam_20170301_20180311_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_hga_ssm_20180311_20190101_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_hga_ssm_20190101_20200101_s20191109_v02.bc \
		"${DISTDIR}"/em16_tgo_hga_ssm_20200101_20210101_s20210113_v03.bc \
		"${DISTDIR}"/em16_tgo_hga_ssm_20210101_20220101_s20220214_v02.bc \
		"${DISTDIR}"/em16_tgo_hga_ssm_20220101_20230101_s20221220_v02.bc \
		"${DISTDIR}"/em16_tgo_hga_ssm_20230101_20240101_s20240104_v02.bc \
		"${DISTDIR}"/em16_tgo_hga_ssm_20240101_20250101_s20250126_v01.bc \
		"${DISTDIR}"/em16_tgo_hga_ssm_20250101_20260101_s20260205_v01.bc \
		"${DISTDIR}"/em16_tgo_hga_ssm_20260101_20261227_s20261201_v01.bc \
		"${DISTDIR}"/em16_tgo_sa_scm_20160315_20161101_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_sa_spm_20161101_20170301_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_sa_sam_20170301_20180311_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_sa_ssm_20180311_20190101_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_sa_ssm_20190101_20200101_s20191109_v02.bc \
		"${DISTDIR}"/em16_tgo_sa_ssm_20200101_20210101_s20210113_v03.bc \
		"${DISTDIR}"/em16_tgo_sa_ssm_20210101_20220101_s20220214_v02.bc \
		"${DISTDIR}"/em16_tgo_sa_ssm_20220101_20230101_s20221220_v02.bc \
		"${DISTDIR}"/em16_tgo_sa_ssm_20230101_20240101_s20240104_v02.bc \
		"${DISTDIR}"/em16_tgo_sa_ssm_20240101_20250101_s20250126_v01.bc \
		"${DISTDIR}"/em16_tgo_sa_ssm_20250101_20260101_s20260205_v01.bc \
		"${DISTDIR}"/em16_tgo_sa_ssm_20260101_20261227_s20261201_v01.bc \
		"${DISTDIR}"/em16_tgo_sc_fpp_015_01_20160314_20170315_s20200821_v01.bc \
		"${DISTDIR}"/em16_tgo_sc_fsp_276_01_20180222_20230422_s20230330_v01.bc \
		"${DISTDIR}"/em16_tgo_sc_fsp_470_01_20260731_20270109_s20261201_v01.bc \
		"${DISTDIR}"/em16_tgo_sc_scm_20160315_20161101_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_sc_spm_20161101_20170301_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_sc_sam_20170301_20180311_s20191109_v01.bc \
		"${DISTDIR}"/em16_tgo_sc_ssm_20180311_20190101_s20191109_v02.bc \
		"${DISTDIR}"/em16_tgo_sc_ssm_20190101_20200101_s20191109_v02.bc \
		"${DISTDIR}"/em16_tgo_sc_ssm_20200101_20210101_s20210113_v03.bc \
		"${DISTDIR}"/em16_tgo_sc_ssm_20210101_20220101_s20220214_v02.bc \
		"${DISTDIR}"/em16_tgo_sc_ssm_20220101_20230101_s20221220_v02.bc \
		"${DISTDIR}"/em16_tgo_sc_ssm_20230101_20240101_s20240104_v02.bc \
		"${DISTDIR}"/em16_tgo_sc_ssm_20240101_20250101_s20241207_v01.bc \
		"${DISTDIR}"/em16_tgo_sc_ssm_20250101_20260101_s20260205_v01.bc \
		"${DISTDIR}"/em16_tgo_sc_ssm_20260101_20261227_s20261201_v01.bc \
		"${DISTDIR}"/em16_tgo_v27.tf \
		"${DISTDIR}"/em16_edm_v02.tf \
		"${DISTDIR}"/em16_tgo_ops_v03.tf \
		"${DISTDIR}"/em16_tgo_sci_v01.tf \
		"${DISTDIR}"/em16_dsk_surfaces_v04.tf \
		"${DISTDIR}"/earthstns_ru_20210706.tf \
		"${DISTDIR}"/em16_tgo_relay_locations_v02.tf \
		"${DISTDIR}"/em16_tgo_acs_v09.ti \
		"${DISTDIR}"/em16_tgo_cassis_v09.ti \
		"${DISTDIR}"/em16_tgo_frend_v06.ti \
		"${DISTDIR}"/em16_tgo_nomad_v05.ti \
		"${DISTDIR}"/em16_tgo_str_v03.ti \
		"${DISTDIR}"/em16_edm_deca_v00.ti \
		"${DISTDIR}"/pck00011_n0066_mars_moons_v01.tpc \
		"${DISTDIR}"/earth_000101_270327_261229.bpc \
		"${DISTDIR}"/em16_tgo_fict_20180215.tsc \
		"${DISTDIR}"/em16_tgo_step_20261229.tsc \
		"${DISTDIR}"/em16_edm_fict_20160921.tsc \
		"${DISTDIR}"/em16_tgo_struct_v05.bsp \
		"${DISTDIR}"/em16_tgo_cog_000_20160314_20300101_v01.bsp \
		"${DISTDIR}"/em16_tgo_cog_276_01_20180220_20230422_v01.bsp \
		"${DISTDIR}"/em16_tgo_cog_454_01_20220101_20260919_v01.bsp \
		"${DISTDIR}"/em16_tgo_cog_470_01_20260801_20270109_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_048_01_20180227_20181231_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_065_01_20181120_20190429_v03.bsp \
		"${DISTDIR}"/em16_tgo_fsp_082_01_20190318_20190903_v03.bsp \
		"${DISTDIR}"/em16_tgo_fsp_099_01_20190716_20191228_v02.bsp \
		"${DISTDIR}"/em16_tgo_fsp_116_01_20191111_20200425_v02.bsp \
		"${DISTDIR}"/em16_tgo_fsp_133_01_20200309_20200822_v02.bsp \
		"${DISTDIR}"/em16_tgo_fsp_150_01_20200706_20201219_v02.bsp \
		"${DISTDIR}"/em16_tgo_fsp_167_01_20201102_20210417_v02.bsp \
		"${DISTDIR}"/em16_tgo_fsp_184_01_20210301_20211002_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_201_01_20210628_20211211_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_218_01_20211025_20220409_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_235_01_20220221_20220806_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_252_01_20220620_20221203_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_267_01_20221004_20230318_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_284_01_20230124_20230805_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_301_01_20230527_20231111_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_318_01_20230925_20240309_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_335_01_20240113_20240706_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_352_01_20240520_20241102_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_369_01_20240916_20250301_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_386_01_20250113_20250628_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_403_01_20250512_20251025_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_420_01_20250811_20260221_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_437_01_20251229_20260620_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_454_01_20260504_20261017_v01.bsp \
		"${DISTDIR}"/em16_tgo_fsp_470_01_20260810_20270206_v01.bsp \
		"${DISTDIR}"/em16_edm_sot_landing_site_20161020_21000101_v01.bsp \
		"${DISTDIR}"/em16_edm_fpd_028_01_20161016_20161020_v01.bsp \
		"${DISTDIR}"/mar097_20160314_20500101.bsp \
		"${DISTDIR}"/outerplanets_v0004.bsp \
		"${DISTDIR}"/c2025_n1_atlas_hor_20250921_v01.bsp \
		"${DISTDIR}"/earthstns_ru_20210706.bsp \
		"${DISTDIR}"/em16_tgo_relay_locations_v02.bsp \
		"${DISTDIR}"/em16_ops_v535_20261230_001.tm
}
