# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Mars 2020 launch and Perseverance landing windows"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_atls_clh_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_atls_clh_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_atls_jez_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_atls_jez_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_atls_jez_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_atls_jez_v4.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_atls_nes_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_atls_nes_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_cruise_nom_clh_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_cruise_nom_jez_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_cruise_nom_nes_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_cruise_od138_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_edl_nom_clh_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_edl_nom_jez_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_edl_nom_nes_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_edl_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_ls_clh_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_ls_clh_iau2000_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_ls_jez_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_ls_jez_iau2000_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_ls_jez_iau2000_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_ls_jez_iau2000_v4.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_ls_nes_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_ls_nes_iau2000_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_struct_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_0000_0089_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_0089_0179_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_0179_0299_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_0299_0419_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_0419_0539_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_0539_0659_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_0659_0779_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_0779_0899_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_0899_1019_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_1019_1139_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_1139_1259_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_1259_1379_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_1379_1499_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_1499_1619_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_1619_1739_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_1739_1859_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_1859_1979_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_loc_runout.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_0000_0089_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_0089_0179_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_0179_0299_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_0299_0419_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_0419_0539_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_0539_0659_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_0659_0779_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_0779_0899_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_0899_1019_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_1019_1139_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_1139_1259_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_1259_1379_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_1379_1499_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_1499_1619_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_1619_1739_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_1739_1859_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_surf_rover_tlm_1859_1979_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_trajCEDLS-6DOF_ops_od020v1_AL23.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/spk/m2020_trajCEDLS-6DOF_ops_od069v1_AL4.bsp
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/M2020_168_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/M2020_168_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/M2020_168_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/M2020_168_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/M2020_168_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/M2020_168_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_TestSurfOnlyJez190404_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_clh_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_clh_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_jez_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_jez_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_jez_v3.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_jez_v4.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_nes_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_nes_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/sclk/m2020_lmst_ops210303_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/lsk/m2020.tls
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ik/m2020_struct_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_tp_clh_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_tp_clh_iau2000_v2.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_tp_jez_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_tp_jez_iau2000_v2.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_tp_jez_iau2000_v3.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_tp_jez_iau2000_v4.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_tp_nes_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_tp_nes_iau2000_v2.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_tp_ops210303_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/fk/m2020_v04.tf
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_cruise_recon_nospin_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_cruise_recon_raweng_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_cruise_recon_rawrt_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_edl_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_0179_0299_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_0299_0419_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_0419_0539_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_0539_0659_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_0659_0779_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_0779_0899_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_0899_1019_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_1019_1139_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_1139_1259_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_1259_1379_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_1379_1499_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_1499_1619_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_1619_1739_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_1739_1859_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmenc_1859_1979_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_0179_0299_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_0299_0419_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_0419_0539_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_0539_0659_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_0659_0779_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_0779_0899_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_0899_1019_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_1019_1139_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_1139_1259_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_1259_1379_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_1379_1499_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_1499_1619_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_1619_1739_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_1739_1859_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_ra_tlmres_1859_1979_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_runout.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_0179_0299_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_0299_0419_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_0419_0539_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_0539_0659_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_0659_0779_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_0779_0899_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_0899_1019_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_1019_1139_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_1139_1259_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_1259_1379_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_1379_1499_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_1499_1619_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_1619_1739_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_1739_1859_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_1859_1979_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rover_tlm_spanned.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_0179_0299_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_0299_0419_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_0419_0539_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_0539_0659_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_0659_0779_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_0779_0899_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_0899_1019_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_1019_1139_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_1139_1259_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_1259_1379_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_1379_1499_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_1499_1619_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_1619_1739_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_1739_1859_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmenc_1859_1979_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_0000_0089_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_0089_0179_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_0179_0299_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_0299_0419_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_0419_0539_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_0539_0659_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_0659_0779_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_0779_0899_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_0899_1019_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_1019_1139_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_1139_1259_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_1259_1379_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_1379_1499_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_1499_1619_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_1619_1739_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_1739_1859_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_surf_rsm_tlmres_1859_1979_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MARS2020/kernels/ck/m2020_turret_tools_v1.bc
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
		"${DISTDIR}"/m2020_atls_clh_v1.bsp \
		"${DISTDIR}"/m2020_atls_clh_v2.bsp \
		"${DISTDIR}"/m2020_atls_jez_v1.bsp \
		"${DISTDIR}"/m2020_atls_jez_v2.bsp \
		"${DISTDIR}"/m2020_atls_jez_v3.bsp \
		"${DISTDIR}"/m2020_atls_jez_v4.bsp \
		"${DISTDIR}"/m2020_atls_nes_v1.bsp \
		"${DISTDIR}"/m2020_atls_nes_v2.bsp \
		"${DISTDIR}"/m2020_cruise_nom_clh_v2.bsp \
		"${DISTDIR}"/m2020_cruise_nom_jez_v2.bsp \
		"${DISTDIR}"/m2020_cruise_nom_nes_v2.bsp \
		"${DISTDIR}"/m2020_cruise_od138_v1.bsp \
		"${DISTDIR}"/m2020_edl_nom_clh_v2.bsp \
		"${DISTDIR}"/m2020_edl_nom_jez_v2.bsp \
		"${DISTDIR}"/m2020_edl_nom_nes_v2.bsp \
		"${DISTDIR}"/m2020_edl_v01.bsp \
		"${DISTDIR}"/m2020_ls_clh_iau2000_v1.bsp \
		"${DISTDIR}"/m2020_ls_clh_iau2000_v2.bsp \
		"${DISTDIR}"/m2020_ls_jez_iau2000_v1.bsp \
		"${DISTDIR}"/m2020_ls_jez_iau2000_v2.bsp \
		"${DISTDIR}"/m2020_ls_jez_iau2000_v3.bsp \
		"${DISTDIR}"/m2020_ls_jez_iau2000_v4.bsp \
		"${DISTDIR}"/m2020_ls_nes_iau2000_v1.bsp \
		"${DISTDIR}"/m2020_ls_nes_iau2000_v2.bsp \
		"${DISTDIR}"/m2020_struct_v01.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_0000_0089_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_0089_0179_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_0179_0299_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_0299_0419_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_0419_0539_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_0539_0659_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_0659_0779_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_0779_0899_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_0899_1019_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_1019_1139_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_1139_1259_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_1259_1379_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_1379_1499_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_1499_1619_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_1619_1739_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_1739_1859_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_1859_1979_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_loc_runout.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_0000_0089_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_0089_0179_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_0179_0299_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_0299_0419_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_0419_0539_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_0539_0659_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_0659_0779_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_0779_0899_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_0899_1019_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_1019_1139_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_1139_1259_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_1259_1379_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_1379_1499_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_1499_1619_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_1619_1739_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_1739_1859_v1.bsp \
		"${DISTDIR}"/m2020_surf_rover_tlm_1859_1979_v1.bsp \
		"${DISTDIR}"/m2020_trajCEDLS-6DOF_ops_od020v1_AL23.bsp \
		"${DISTDIR}"/m2020_trajCEDLS-6DOF_ops_od069v1_AL4.bsp \
		"${DISTDIR}"/M2020_168_SCLKSCET.00003.tsc \
		"${DISTDIR}"/M2020_168_SCLKSCET.00004.tsc \
		"${DISTDIR}"/M2020_168_SCLKSCET.00005.tsc \
		"${DISTDIR}"/M2020_168_SCLKSCET.00006.tsc \
		"${DISTDIR}"/M2020_168_SCLKSCET.00007.tsc \
		"${DISTDIR}"/M2020_168_SCLKSCET.00009.tsc \
		"${DISTDIR}"/m2020.tsc \
		"${DISTDIR}"/m2020_lmst_TestSurfOnlyJez190404_v1.tsc \
		"${DISTDIR}"/m2020_lmst_clh_v1.tsc \
		"${DISTDIR}"/m2020_lmst_clh_v2.tsc \
		"${DISTDIR}"/m2020_lmst_jez_v1.tsc \
		"${DISTDIR}"/m2020_lmst_jez_v2.tsc \
		"${DISTDIR}"/m2020_lmst_jez_v3.tsc \
		"${DISTDIR}"/m2020_lmst_jez_v4.tsc \
		"${DISTDIR}"/m2020_lmst_nes_v1.tsc \
		"${DISTDIR}"/m2020_lmst_nes_v2.tsc \
		"${DISTDIR}"/m2020_lmst_ops210303_v1.tsc \
		"${DISTDIR}"/m2020.tls \
		"${DISTDIR}"/m2020_struct_v00.ti \
		"${DISTDIR}"/m2020.tf \
		"${DISTDIR}"/m2020_tp_clh_iau2000_v1.tf \
		"${DISTDIR}"/m2020_tp_clh_iau2000_v2.tf \
		"${DISTDIR}"/m2020_tp_jez_iau2000_v1.tf \
		"${DISTDIR}"/m2020_tp_jez_iau2000_v2.tf \
		"${DISTDIR}"/m2020_tp_jez_iau2000_v3.tf \
		"${DISTDIR}"/m2020_tp_jez_iau2000_v4.tf \
		"${DISTDIR}"/m2020_tp_nes_iau2000_v1.tf \
		"${DISTDIR}"/m2020_tp_nes_iau2000_v2.tf \
		"${DISTDIR}"/m2020_tp_ops210303_iau2000_v1.tf \
		"${DISTDIR}"/m2020_v01.tf \
		"${DISTDIR}"/m2020_v02.tf \
		"${DISTDIR}"/m2020_v04.tf \
		"${DISTDIR}"/m2020_cruise_recon_nospin_v1.bc \
		"${DISTDIR}"/m2020_cruise_recon_raweng_v1.bc \
		"${DISTDIR}"/m2020_cruise_recon_rawrt_v1.bc \
		"${DISTDIR}"/m2020_edl_v01.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_0000_0089_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_0089_0179_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_0179_0299_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_0299_0419_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_0419_0539_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_0539_0659_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_0659_0779_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_0779_0899_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_0899_1019_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_1019_1139_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_1139_1259_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_1259_1379_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_1379_1499_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_1499_1619_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_1619_1739_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_1739_1859_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmenc_1859_1979_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_0000_0089_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_0089_0179_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_0179_0299_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_0299_0419_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_0419_0539_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_0539_0659_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_0659_0779_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_0779_0899_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_0899_1019_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_1019_1139_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_1139_1259_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_1259_1379_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_1379_1499_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_1499_1619_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_1619_1739_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_1739_1859_v1.bc \
		"${DISTDIR}"/m2020_surf_ra_tlmres_1859_1979_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_runout.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_0000_0089_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_0089_0179_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_0179_0299_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_0299_0419_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_0419_0539_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_0539_0659_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_0659_0779_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_0779_0899_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_0899_1019_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_1019_1139_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_1139_1259_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_1259_1379_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_1379_1499_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_1499_1619_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_1619_1739_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_1739_1859_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_1859_1979_v1.bc \
		"${DISTDIR}"/m2020_surf_rover_tlm_spanned.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_0000_0089_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_0089_0179_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_0179_0299_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_0299_0419_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_0419_0539_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_0539_0659_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_0659_0779_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_0779_0899_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_0899_1019_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_1019_1139_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_1139_1259_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_1259_1379_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_1379_1499_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_1499_1619_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_1619_1739_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_1739_1859_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmenc_1859_1979_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_0000_0089_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_0089_0179_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_0179_0299_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_0299_0419_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_0419_0539_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_0539_0659_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_0659_0779_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_0779_0899_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_0899_1019_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_1019_1139_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_1139_1259_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_1259_1379_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_1379_1499_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_1499_1619_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_1619_1739_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_1739_1859_v1.bc \
		"${DISTDIR}"/m2020_surf_rsm_tlmres_1859_1979_v1.bc \
		"${DISTDIR}"/m2020_turret_tools_v1.bc
}
