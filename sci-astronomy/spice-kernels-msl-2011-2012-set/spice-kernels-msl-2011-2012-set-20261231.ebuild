# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Mars Science Laboratory launch and Curiosity landing windows"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/de418.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/de424s.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/de425s.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/mar085s.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_atls_gc120806_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_atls_gc120806_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_atls_gc120806_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_atls_ops120808_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_cruise.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_cruise_merged_120808.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_cruise_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_edl_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_ls_gc120806_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_ls_gc120806_iau2000_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_ls_gc120806_iau2000_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_ls_ops120808_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_spk_cruise_od057_v1-tcm2_eph-edl-landed.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_still_at_ls_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_struct_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_struct_v01.cmt
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_struct_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_struct_v02.cmt
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_0000_2003_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_2003_2127_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_2127_2224_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_2224_2358_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_2358_2482_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_2482_2579_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_2579_2713_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_2713_2837_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_2837_2934_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_2934_3068_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_3068_3192_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_3192_3289_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_3289_3423_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_3423_3547_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_3547_3644_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_3644_3778_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_3778_3902_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_3902_3999_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_3999_4133_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_4133_4257_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_4257_4354_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_4354_4488_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_4488_4612_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_4612_4709_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_4709_4843_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_4843_4967_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_loc_runout.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_runout.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0000_0089_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0089_0179_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0179_0269_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0269_0359_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0359_0449_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0449_0583_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0583_0707_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0707_0804_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0804_0938_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_0938_1062_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_1062_1159_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_1159_1293_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_1293_1417_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_1417_1514_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_1514_1648_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_1648_1772_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_1772_1869_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_1869_2003_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_2003_2127_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_2127_2224_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_2224_2358_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_2358_2482_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_2482_2579_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_2579_2713_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_2713_2837_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_2837_2934_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_2934_3068_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_3068_3192_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_3192_3289_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_3289_3423_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_3423_3547_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_3547_3644_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_3644_3778_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_3778_3902_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_3902_3999_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_3999_4133_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_4133_4257_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_4257_4354_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_4354_4488_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_4488_4612_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_4612_4709_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_4709_4843_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/msl_surf_rover_tlm_4843_4967_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_atls_cs0n45e120806_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_atls_ec120806_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_atls_hc120806_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_atls_mv120806_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_cru_cs0n45e120806_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_edl_cs0n45e120806_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_ls_cs0n45e120806_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_ls_ec120806_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_ls_hc120806_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/spk/superseded/msl_ls_mv120806_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/MSL_76_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/msl.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/msl_lmst_gc120806_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/msl_lmst_gc120806_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/msl_lmst_gc120806_v3.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/msl_lmst_ops120808_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/superseded/msl_lmst_cs0n45e120806_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/superseded/msl_lmst_cs0n45e120806_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/superseded/msl_lmst_ec120806_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/superseded/msl_lmst_hc120806_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/superseded/msl_lmst_mv120806_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/sclk/superseded/msl_lmst_mvs1p100710_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/lsk/msl.tls
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_aux_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_chrmi_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_hbla_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_hblb_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_hbra_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_hbrb_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_hfla_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_hflb_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_hfra_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_hfrb_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_mahli_20120731_c02.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_mardi_20120731_c02.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_ml_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_mr_20120731_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_nla_20120731_c04.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_nlb_20120731_c04.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_nlb_20130530_c05.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_nra_20120731_c04.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_nrb_20120731_c04.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_nrb_20130530_c05.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ik/msl_struct_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_tp_gc120806_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_tp_gc120806_iau2000_v2.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_tp_gc120806_iau2000_v3.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_tp_ops120808_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_v05.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_v06.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_v07.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/msl_v08.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/superseded/msl_tp_cs0n45e120806_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/superseded/msl_tp_cs0n45e120806_iau2000_v2.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/superseded/msl_tp_ec120806_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/superseded/msl_tp_hc120806_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/superseded/msl_tp_mv120806_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/fk/superseded/msl_tp_mvs1p100710_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_cruise_recon_nospin.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_cruise_recon_raweng_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_cruise_recon_rawrt_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_edl_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_hga_zero_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_hga_zero_v3.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_ra_straight_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_ra_toolsref_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_rover2cacs_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_rsm_calpose_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_still_at_ls_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0000_0089_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0089_0179_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0179_0269_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0179_0269_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0269_0359_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0269_0359_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0359_0449_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0359_0449_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0449_0583_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0449_0583_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0583_0707_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0583_0707_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0707_0804_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0804_0938_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_0938_1062_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_1062_1159_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_1159_1293_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_1293_1417_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_1417_1514_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_1514_1648_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_1648_1772_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_1772_1869_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_1869_2003_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_2003_2127_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_2127_2224_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_2224_2358_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_2358_2482_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_2482_2579_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_2579_2713_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_2713_2837_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_2837_2934_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_2934_3068_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_3068_3192_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_3192_3289_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_3289_3423_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_3423_3547_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_3547_3644_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_3644_3778_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_3778_3902_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_3902_3999_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_3999_4133_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_4133_4257_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_4257_4354_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_4354_4488_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_4488_4612_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_4612_4709_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_4709_4843_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_4843_4967_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_hga_tlm_spanned.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0000_0089_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0089_0179_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0179_0269_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0179_0269_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0269_0359_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0269_0359_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0359_0449_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0359_0449_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0449_0583_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0449_0583_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0583_0707_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0583_0707_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0707_0804_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0804_0938_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_0938_1062_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_1062_1159_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_1159_1293_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_1293_1417_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_1417_1514_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_1514_1648_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_1648_1772_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_1772_1869_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_1869_2003_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_2003_2127_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_2127_2224_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_2224_2358_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_2358_2482_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_2482_2579_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_2579_2713_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_2713_2837_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_2837_2934_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_2934_3068_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_3068_3192_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_3192_3289_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_3289_3423_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_3423_3547_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_3547_3644_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_3644_3778_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_3778_3902_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_3902_3999_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_3999_4133_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_4133_4257_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_4257_4354_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_4354_4488_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_4488_4612_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_4612_4709_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_4709_4843_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_4843_4967_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmenc_spanned.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0000_0089_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0089_0179_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0179_0269_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0179_0269_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0269_0359_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0269_0359_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0359_0449_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0359_0449_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0449_0583_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0449_0583_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0583_0707_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0583_0707_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0707_0804_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0804_0938_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_0938_1062_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_1062_1159_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_1159_1293_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_1293_1417_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_1417_1514_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_1514_1648_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_1648_1772_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_1772_1869_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_1869_2003_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_2003_2127_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_2127_2224_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_2224_2358_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_2358_2482_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_2482_2579_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_2579_2713_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_2713_2837_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_2837_2934_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_2934_3068_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_3068_3192_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_3192_3289_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_3289_3423_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_3423_3547_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_3547_3644_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_3644_3778_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_3778_3902_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_3902_3999_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_3999_4133_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_4133_4257_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_4257_4354_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_4354_4488_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_4488_4612_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_4612_4709_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_4709_4843_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_4843_4967_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_ra_tlmres_spanned.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_runout.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0179_0269_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0269_0359_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0359_0449_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0449_0583_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0583_0707_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0707_0804_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0804_0938_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_0938_1062_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_1062_1159_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_1159_1293_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_1293_1417_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_1417_1514_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_1514_1648_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_1648_1772_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_1772_1869_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_1869_2003_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_2003_2127_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_2127_2224_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_2224_2358_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_2358_2482_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_2482_2579_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_2579_2713_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_2713_2837_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_2837_2934_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_2934_3068_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_3068_3192_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_3192_3289_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_3289_3423_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_3423_3547_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_3547_3644_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_3644_3778_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_3778_3902_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_3902_3999_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_3999_4133_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_4133_4257_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_4257_4354_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_4354_4488_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_4488_4612_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_4612_4709_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_4709_4843_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_4843_4967_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rover_tlm_spanned.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0000_0089_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0089_0179_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0179_0269_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0179_0269_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0269_0359_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0269_0359_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0359_0449_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0359_0449_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0449_0583_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0449_0583_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0583_0707_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0583_0707_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0707_0804_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0804_0938_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_0938_1062_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_1062_1159_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_1159_1293_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_1293_1417_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_1417_1514_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_1514_1648_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_1648_1772_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_1772_1869_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_1869_2003_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_2003_2127_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_2127_2224_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_2224_2358_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_2358_2482_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_2482_2579_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_2579_2713_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_2713_2837_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_2837_2934_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_2934_3068_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_3068_3192_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_3192_3289_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_3289_3423_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_3423_3547_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_3547_3644_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_3644_3778_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_3778_3902_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_3902_3999_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_3999_4133_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_4133_4257_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_4257_4354_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_4354_4488_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_4488_4612_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_4612_4709_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_4709_4843_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_4843_4967_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmenc_spanned.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0000_0089_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0089_0179_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0179_0269_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0179_0269_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0269_0359_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0269_0359_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0359_0449_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0359_0449_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0449_0583_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0449_0583_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0583_0707_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0583_0707_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0707_0804_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0804_0938_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_0938_1062_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_1062_1159_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_1159_1293_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_1293_1417_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_1417_1514_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_1514_1648_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_1648_1772_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_1772_1869_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_1869_2003_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_2003_2127_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_2127_2224_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_2224_2358_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_2358_2482_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_2482_2579_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_2579_2713_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_2713_2837_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_2837_2934_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_2934_3068_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_3068_3192_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_3192_3289_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_3289_3423_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_3423_3547_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_3547_3644_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_3644_3778_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_3778_3902_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_3902_3999_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_3999_4133_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_4133_4257_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_4257_4354_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_4354_4488_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_4488_4612_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_4612_4709_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_4709_4843_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_4843_4967_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MSL/kernels/ck/msl_surf_rsm_tlmres_spanned.bc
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
		"${DISTDIR}"/de418.bsp \
		"${DISTDIR}"/de424s.bsp \
		"${DISTDIR}"/de425s.bsp \
		"${DISTDIR}"/mar085s.bsp \
		"${DISTDIR}"/msl_atls_gc120806_v1.bsp \
		"${DISTDIR}"/msl_atls_gc120806_v2.bsp \
		"${DISTDIR}"/msl_atls_gc120806_v3.bsp \
		"${DISTDIR}"/msl_atls_ops120808_v1.bsp \
		"${DISTDIR}"/msl_cruise.bsp \
		"${DISTDIR}"/msl_cruise_merged_120808.bsp \
		"${DISTDIR}"/msl_cruise_v1.bsp \
		"${DISTDIR}"/msl_edl_v01.bsp \
		"${DISTDIR}"/msl_ls_gc120806_iau2000_v1.bsp \
		"${DISTDIR}"/msl_ls_gc120806_iau2000_v2.bsp \
		"${DISTDIR}"/msl_ls_gc120806_iau2000_v3.bsp \
		"${DISTDIR}"/msl_ls_ops120808_iau2000_v1.bsp \
		"${DISTDIR}"/msl_spk_cruise_od057_v1-tcm2_eph-edl-landed.bsp \
		"${DISTDIR}"/msl_still_at_ls_v1.bsp \
		"${DISTDIR}"/msl_struct_v01.bsp \
		"${DISTDIR}"/msl_struct_v01.cmt \
		"${DISTDIR}"/msl_struct_v02.bsp \
		"${DISTDIR}"/msl_struct_v02.cmt \
		"${DISTDIR}"/msl_surf_rover_loc.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_0000_2003_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_2003_2127_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_2127_2224_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_2224_2358_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_2358_2482_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_2482_2579_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_2579_2713_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_2713_2837_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_2837_2934_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_2934_3068_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_3068_3192_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_3192_3289_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_3289_3423_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_3423_3547_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_3547_3644_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_3644_3778_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_3778_3902_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_3902_3999_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_3999_4133_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_4133_4257_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_4257_4354_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_4354_4488_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_4488_4612_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_4612_4709_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_4709_4843_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_4843_4967_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_loc_runout.bsp \
		"${DISTDIR}"/msl_surf_rover_runout.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0000_0089_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0089_0179_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0179_0269_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0269_0359_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0359_0449_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0449_0583_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0583_0707_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0707_0804_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0804_0938_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_0938_1062_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_1062_1159_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_1159_1293_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_1293_1417_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_1417_1514_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_1514_1648_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_1648_1772_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_1772_1869_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_1869_2003_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_2003_2127_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_2127_2224_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_2224_2358_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_2358_2482_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_2482_2579_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_2579_2713_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_2713_2837_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_2837_2934_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_2934_3068_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_3068_3192_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_3192_3289_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_3289_3423_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_3423_3547_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_3547_3644_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_3644_3778_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_3778_3902_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_3902_3999_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_3999_4133_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_4133_4257_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_4257_4354_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_4354_4488_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_4488_4612_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_4612_4709_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_4709_4843_v1.bsp \
		"${DISTDIR}"/msl_surf_rover_tlm_4843_4967_v1.bsp \
		"${DISTDIR}"/msl_atls_cs0n45e120806_v1.bsp \
		"${DISTDIR}"/msl_atls_ec120806_v1.bsp \
		"${DISTDIR}"/msl_atls_hc120806_v1.bsp \
		"${DISTDIR}"/msl_atls_mv120806_v1.bsp \
		"${DISTDIR}"/msl_cru_cs0n45e120806_v1.bsp \
		"${DISTDIR}"/msl_edl_cs0n45e120806_v1.bsp \
		"${DISTDIR}"/msl_ls_cs0n45e120806_iau2000_v1.bsp \
		"${DISTDIR}"/msl_ls_ec120806_iau2000_v1.bsp \
		"${DISTDIR}"/msl_ls_hc120806_iau2000_v1.bsp \
		"${DISTDIR}"/msl_ls_mv120806_iau2000_v1.bsp \
		"${DISTDIR}"/MSL_76_SCLKSCET.00002.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00007.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00009.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00010.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00011.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00012.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00013.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00014.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00015.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00016.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00017.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00018.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00019.tsc \
		"${DISTDIR}"/MSL_76_SCLKSCET.00020.tsc \
		"${DISTDIR}"/msl.tsc \
		"${DISTDIR}"/msl_lmst_gc120806_v1.tsc \
		"${DISTDIR}"/msl_lmst_gc120806_v2.tsc \
		"${DISTDIR}"/msl_lmst_gc120806_v3.tsc \
		"${DISTDIR}"/msl_lmst_ops120808_v1.tsc \
		"${DISTDIR}"/msl_lmst_cs0n45e120806_v1.tsc \
		"${DISTDIR}"/msl_lmst_cs0n45e120806_v2.tsc \
		"${DISTDIR}"/msl_lmst_ec120806_v1.tsc \
		"${DISTDIR}"/msl_lmst_hc120806_v1.tsc \
		"${DISTDIR}"/msl_lmst_mv120806_v1.tsc \
		"${DISTDIR}"/msl_lmst_mvs1p100710_v1.tsc \
		"${DISTDIR}"/msl.tls \
		"${DISTDIR}"/msl_aux_v00.ti \
		"${DISTDIR}"/msl_chrmi_20120731_c03.ti \
		"${DISTDIR}"/msl_hbla_20120731_c03.ti \
		"${DISTDIR}"/msl_hblb_20120731_c03.ti \
		"${DISTDIR}"/msl_hbra_20120731_c03.ti \
		"${DISTDIR}"/msl_hbrb_20120731_c03.ti \
		"${DISTDIR}"/msl_hfla_20120731_c03.ti \
		"${DISTDIR}"/msl_hflb_20120731_c03.ti \
		"${DISTDIR}"/msl_hfra_20120731_c03.ti \
		"${DISTDIR}"/msl_hfrb_20120731_c03.ti \
		"${DISTDIR}"/msl_mahli_20120731_c02.ti \
		"${DISTDIR}"/msl_mardi_20120731_c02.ti \
		"${DISTDIR}"/msl_ml_20120731_c03.ti \
		"${DISTDIR}"/msl_mr_20120731_c03.ti \
		"${DISTDIR}"/msl_nla_20120731_c04.ti \
		"${DISTDIR}"/msl_nlb_20120731_c04.ti \
		"${DISTDIR}"/msl_nlb_20130530_c05.ti \
		"${DISTDIR}"/msl_nra_20120731_c04.ti \
		"${DISTDIR}"/msl_nrb_20120731_c04.ti \
		"${DISTDIR}"/msl_nrb_20130530_c05.ti \
		"${DISTDIR}"/msl_struct_v01.ti \
		"${DISTDIR}"/msl.tf \
		"${DISTDIR}"/msl_tp_gc120806_iau2000_v1.tf \
		"${DISTDIR}"/msl_tp_gc120806_iau2000_v2.tf \
		"${DISTDIR}"/msl_tp_gc120806_iau2000_v3.tf \
		"${DISTDIR}"/msl_tp_ops120808_iau2000_v1.tf \
		"${DISTDIR}"/msl_v01.tf \
		"${DISTDIR}"/msl_v02.tf \
		"${DISTDIR}"/msl_v03.tf \
		"${DISTDIR}"/msl_v05.tf \
		"${DISTDIR}"/msl_v06.tf \
		"${DISTDIR}"/msl_v07.tf \
		"${DISTDIR}"/msl_v08.tf \
		"${DISTDIR}"/msl_tp_cs0n45e120806_iau2000_v1.tf \
		"${DISTDIR}"/msl_tp_cs0n45e120806_iau2000_v2.tf \
		"${DISTDIR}"/msl_tp_ec120806_iau2000_v1.tf \
		"${DISTDIR}"/msl_tp_hc120806_iau2000_v1.tf \
		"${DISTDIR}"/msl_tp_mv120806_iau2000_v1.tf \
		"${DISTDIR}"/msl_tp_mvs1p100710_iau2000_v1.tf \
		"${DISTDIR}"/msl_cruise_recon_nospin.bc \
		"${DISTDIR}"/msl_cruise_recon_raweng_v1.bc \
		"${DISTDIR}"/msl_cruise_recon_rawrt_v2.bc \
		"${DISTDIR}"/msl_edl_v01.bc \
		"${DISTDIR}"/msl_hga_zero_v1.bc \
		"${DISTDIR}"/msl_hga_zero_v3.bc \
		"${DISTDIR}"/msl_ra_straight_v1.bc \
		"${DISTDIR}"/msl_ra_toolsref_v1.bc \
		"${DISTDIR}"/msl_rover2cacs_v1.bc \
		"${DISTDIR}"/msl_rsm_calpose_v2.bc \
		"${DISTDIR}"/msl_still_at_ls_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0000_0089_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0000_0089_v2.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0089_0179_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0089_0179_v2.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0179_0269_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0179_0269_v2.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0269_0359_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0269_0359_v2.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0359_0449_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0359_0449_v2.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0449_0583_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0449_0583_v2.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0583_0707_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0583_0707_v2.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0707_0804_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0804_0938_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_0938_1062_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_1062_1159_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_1159_1293_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_1293_1417_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_1417_1514_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_1514_1648_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_1648_1772_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_1772_1869_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_1869_2003_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_2003_2127_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_2127_2224_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_2224_2358_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_2358_2482_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_2482_2579_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_2579_2713_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_2713_2837_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_2837_2934_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_2934_3068_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_3068_3192_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_3192_3289_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_3289_3423_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_3423_3547_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_3547_3644_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_3644_3778_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_3778_3902_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_3902_3999_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_3999_4133_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_4133_4257_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_4257_4354_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_4354_4488_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_4488_4612_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_4612_4709_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_4709_4843_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_4843_4967_v1.bc \
		"${DISTDIR}"/msl_surf_hga_tlm_spanned.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0000_0089_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0000_0089_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0089_0179_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0089_0179_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0179_0269_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0179_0269_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0269_0359_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0269_0359_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0359_0449_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0359_0449_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0449_0583_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0449_0583_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0583_0707_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0583_0707_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0707_0804_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0804_0938_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_0938_1062_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_1062_1159_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_1159_1293_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_1293_1417_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_1417_1514_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_1514_1648_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_1648_1772_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_1772_1869_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_1869_2003_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_2003_2127_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_2127_2224_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_2224_2358_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_2358_2482_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_2482_2579_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_2579_2713_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_2713_2837_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_2837_2934_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_2934_3068_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_3068_3192_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_3192_3289_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_3289_3423_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_3423_3547_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_3547_3644_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_3644_3778_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_3778_3902_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_3902_3999_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_3999_4133_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_4133_4257_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_4257_4354_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_4354_4488_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_4488_4612_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_4612_4709_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_4709_4843_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_4843_4967_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmenc_spanned.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0000_0089_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0000_0089_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0089_0179_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0089_0179_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0179_0269_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0179_0269_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0269_0359_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0269_0359_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0359_0449_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0359_0449_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0449_0583_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0449_0583_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0583_0707_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0583_0707_v2.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0707_0804_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0804_0938_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_0938_1062_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_1062_1159_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_1159_1293_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_1293_1417_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_1417_1514_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_1514_1648_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_1648_1772_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_1772_1869_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_1869_2003_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_2003_2127_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_2127_2224_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_2224_2358_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_2358_2482_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_2482_2579_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_2579_2713_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_2713_2837_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_2837_2934_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_2934_3068_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_3068_3192_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_3192_3289_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_3289_3423_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_3423_3547_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_3547_3644_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_3644_3778_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_3778_3902_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_3902_3999_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_3999_4133_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_4133_4257_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_4257_4354_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_4354_4488_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_4488_4612_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_4612_4709_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_4709_4843_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_4843_4967_v1.bc \
		"${DISTDIR}"/msl_surf_ra_tlmres_spanned.bc \
		"${DISTDIR}"/msl_surf_rover_runout.bc \
		"${DISTDIR}"/msl_surf_rover_tlm.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0000_0089_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0089_0179_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0179_0269_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0269_0359_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0359_0449_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0449_0583_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0583_0707_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0707_0804_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0804_0938_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_0938_1062_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_1062_1159_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_1159_1293_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_1293_1417_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_1417_1514_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_1514_1648_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_1648_1772_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_1772_1869_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_1869_2003_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_2003_2127_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_2127_2224_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_2224_2358_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_2358_2482_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_2482_2579_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_2579_2713_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_2713_2837_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_2837_2934_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_2934_3068_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_3068_3192_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_3192_3289_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_3289_3423_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_3423_3547_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_3547_3644_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_3644_3778_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_3778_3902_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_3902_3999_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_3999_4133_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_4133_4257_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_4257_4354_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_4354_4488_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_4488_4612_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_4612_4709_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_4709_4843_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_4843_4967_v1.bc \
		"${DISTDIR}"/msl_surf_rover_tlm_spanned.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0000_0089_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0000_0089_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0089_0179_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0089_0179_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0179_0269_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0179_0269_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0269_0359_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0269_0359_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0359_0449_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0359_0449_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0449_0583_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0449_0583_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0583_0707_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0583_0707_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0707_0804_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0804_0938_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_0938_1062_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_1062_1159_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_1159_1293_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_1293_1417_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_1417_1514_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_1514_1648_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_1648_1772_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_1772_1869_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_1869_2003_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_2003_2127_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_2127_2224_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_2224_2358_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_2358_2482_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_2482_2579_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_2579_2713_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_2713_2837_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_2837_2934_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_2934_3068_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_3068_3192_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_3192_3289_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_3289_3423_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_3423_3547_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_3547_3644_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_3644_3778_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_3778_3902_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_3902_3999_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_3999_4133_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_4133_4257_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_4257_4354_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_4354_4488_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_4488_4612_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_4612_4709_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_4709_4843_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_4843_4967_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmenc_spanned.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0000_0089_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0000_0089_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0089_0179_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0089_0179_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0179_0269_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0179_0269_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0269_0359_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0269_0359_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0359_0449_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0359_0449_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0449_0583_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0449_0583_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0583_0707_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0583_0707_v2.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0707_0804_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0804_0938_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_0938_1062_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_1062_1159_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_1159_1293_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_1293_1417_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_1417_1514_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_1514_1648_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_1648_1772_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_1772_1869_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_1869_2003_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_2003_2127_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_2127_2224_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_2224_2358_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_2358_2482_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_2482_2579_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_2579_2713_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_2713_2837_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_2837_2934_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_2934_3068_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_3068_3192_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_3192_3289_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_3289_3423_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_3423_3547_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_3547_3644_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_3644_3778_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_3778_3902_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_3902_3999_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_3999_4133_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_4133_4257_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_4257_4354_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_4354_4488_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_4488_4612_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_4612_4709_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_4709_4843_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_4843_4967_v1.bc \
		"${DISTDIR}"/msl_surf_rsm_tlmres_spanned.bc
}
