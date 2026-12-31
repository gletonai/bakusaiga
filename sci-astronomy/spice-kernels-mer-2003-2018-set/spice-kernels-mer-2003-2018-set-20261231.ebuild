# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Mars Exploration Rover Spirit/Opportunity mission lifetime kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/de410.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/de410.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/de410_de910.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mar033.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_cruise.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_edl_rcb_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_ls_040128_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_still_at_ls_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_struct_ver11.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext10_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext11_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext12_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext13_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext14_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext15_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext16_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext17_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext18_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext19_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext20_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext21_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext22_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext23_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext24_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext25_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext26_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext27_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext28_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext29_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext2_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext30_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext31_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext32_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext33_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext34_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext35_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext36_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext37_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext38_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext39_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext3_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext40_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext41_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext42_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext43_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext44_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext45_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext46_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext47_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext48_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext49_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext50_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext51_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext52_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext53_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext54_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext55_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext56_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext5_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext6_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext7_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext8_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_ext9_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_iddg_prim_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_0001_3240_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_cs.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext10_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext11_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext12_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext13_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext14_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext15_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext16_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext17_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext18_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext19_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext20_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext21_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext22_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext23_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext24_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext25_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext26_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext27_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext28_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext29_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext2_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext30_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext31_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext32_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext33_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext34_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext36_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext37_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext38_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext39_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext3_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext40_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext41_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext42_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext43_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext44_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext45_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext46_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext47_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext48_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext49_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext50_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext51_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext52_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext53_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext54_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext55_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext56_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext5_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext6_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext7_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext8_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ext9_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_prim_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_rover_ro.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_0001_3240_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_cs.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext10_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext11_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext12_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext13_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext14_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext15_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext16_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext17_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext18_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext19_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext20_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext21_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext22_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext23_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext24_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext25_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext26_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext27_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext28_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext29_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext2_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext30_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext31_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext32_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext33_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext34_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext36_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext37_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext38_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext39_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext3_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext40_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext41_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext42_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext43_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext44_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext45_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext46_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext47_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext48_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext49_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext50_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext51_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext52_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext53_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext54_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext55_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext56_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext5_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext6_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext7_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext8_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ext9_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_prim_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer1_surf_roverrl_ro.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_cruise.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_edl_rcb_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_ls_040108_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_still_at_ls_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_struct_ver11.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_surf_iddg_all_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_surf_rover_all_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_surf_rover_ro_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_surf_roverrl_all_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/mer2_surf_roverrl_ro_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/spk_b_s_071029-160101_110624.bsp
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/spk/spk_b_s_071029-160101_110624.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00045.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00046.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00047.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00048.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00049.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00050.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_253_SCLKSCET.00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/MER_254_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/mer1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/mer1_hlst_tm20b3_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/mer2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/mer2_hlst_ep55a3_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/mer2_hlst_ep78a3p_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/MER_1_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/MER_2_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer1_alst_ep78b2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer1_alst_ip96b2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer1_alst_tm20b2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer1_alst_tm20b3.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer1_hlst_tm20b3.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer2_alst_ep55a2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer2_alst_ep55a3.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer2_alst_ep78a3p.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer2_alst_ip84a2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer2_alst_tm10a2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer2_hlst_ep55a3.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mer2_hlst_ep78a3p.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/mera_prototype.sclkscet.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/merb_prototype.sclkscet.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/bad_id/mera_alst_ep55a2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/bad_id/mera_alst_ip84a2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/bad_id/mera_alst_tm10a2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/bad_id/merb_alst_ep78b2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/bad_id/merb_alst_ip96b2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/sclk/zzarchive/bad_id/merb_alst_tm20b2.tsc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/pck/zzarchive/mer_mars_iau1991.tpc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_fl_20040125_c33.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_fr_20040125_c34.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_mi_f1_20040125_c195.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_mi_f2_20040125_c194.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_nl_20040125_c196.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_nr_20040125_c197.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pl_f1_20040125_c198.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pl_f2_20040125_c199.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pl_f3_20040125_c200.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pl_f4_20040125_c201.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pl_f5_20040125_c202.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pl_f6_20040125_c203.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pl_f7_20040125_c204.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pl_f8_20040125_c205.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pr_f1_20040125_c206.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pr_f2_20040125_c207.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pr_f3_20040125_c208.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pr_f4_20040125_c209.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pr_f5_20040125_c210.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pr_f6_20040125_c211.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pr_f7_20040125_c212.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_pr_f8_20040125_c213.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_rl_20040125_c35.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer1_rr_20040125_c36.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_fl_20031204_c58.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_fr_20031204_c59.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_mi_f1_20031204_c173.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_mi_f2_20031204_c172.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_nl_20031204_c174.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_nr_20031204_c175.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pl_f1_20031204_c176.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pl_f2_20031204_c177.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pl_f3_20031204_c178.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pl_f4_20031204_c179.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pl_f5_20031204_c180.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pl_f6_20031204_c181.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pl_f7_20031204_c182.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pl_f8_20031204_c183.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pr_f1_20031204_c184.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pr_f2_20031204_c185.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pr_f3_20031204_c186.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pr_f4_20031204_c187.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pr_f5_20031204_c188.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pr_f6_20031204_c189.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pr_f7_20031204_c190.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_pr_f8_20031204_c191.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_rl_20031204_c60.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ik/mer2_rr_20031204_c61.ti
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer1_tp_tm20b3_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer1_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer1_v05.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer1_v06.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer1_v07.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer1_v09.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer1_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer1_v11.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2_tp_ep55a3_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2_tp_ep78a3p_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2_v04.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2_v05.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2_v06.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2_v09.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/mer2_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/mer1_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/mer2_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver3_prelaunch_final/mer1_tp_ep78b2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver3_prelaunch_final/mer1_tp_ip96b2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver3_prelaunch_final/mer1_tp_tm20b2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver3_prelaunch_final/mer2_tp_ep55a2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver3_prelaunch_final/mer2_tp_ip84a2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver3_prelaunch_final/mer2_tp_tm10a2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver2_bad_id/mera_tp_ep55a2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver2_bad_id/mera_tp_ip84a2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver2_bad_id/mera_tp_tm10a2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver2_bad_id/mera_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver2_bad_id/merb_tp_ep78b2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver2_bad_id/merb_tp_ip96b2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver2_bad_id/merb_tp_tm20b2_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver2_bad_id/merb_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver1/mera_ll_ep55a2_iau1991_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver1/mera_ll_ip84a2_iau1991_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver1/mera_ll_tm10a2_iau1991_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver1/mera_ll_vm41a2_iau1991_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver1/mera_ll_vm53a2_iau1991_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver1/merb_ll_ep49b2_iau1991_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver1/merb_ll_ip96b2_iau1991_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver1/merb_ll_tm20b2_iau1991_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/fk/zzarchive/ver1/merb_ll_vm53b2_iau1991_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_cruise.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_hga_stowed.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext10_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext11_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext12_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext13_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext14_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext15_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext16_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext17_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext18_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext19_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext1_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext20_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext21_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext22_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext23_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext24_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext25_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext26_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext27_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext28_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext29_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext2_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext30_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext31_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext32_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext33_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext34_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext35_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext36_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext37_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext38_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext39_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext3_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext40_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext41_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext42_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext43_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext44_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext45_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext46_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext47_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext48_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext49_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext4_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext50_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext51_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext52_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext53_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext54_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext55_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext56_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext5_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext6_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext7_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext8_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_ext9_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_hga_prim_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext10_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext11_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext12_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext13_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext14_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext15_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext16_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext17_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext18_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext19_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext1_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext20_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext21_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext22_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext23_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext24_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext25_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext26_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext27_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext28_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext29_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext2_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext30_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext31_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext32_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext33_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext34_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext35_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext36_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext37_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext38_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext39_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext3_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext40_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext41_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext42_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext43_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext44_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext45_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext46_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext47_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext48_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext49_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext4_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext50_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext51_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext52_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext53_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext54_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext55_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext56_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext5_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext6_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext7_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext8_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_ext9_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_idd_prim_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext10_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext11_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext12_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext13_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext14_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext15_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext16_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext17_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext18_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext19_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext1_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext20_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext21_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext22_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext23_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext24_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext25_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext26_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext27_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext28_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext29_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext2_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext30_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext31_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext32_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext33_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext34_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext35_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext36_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext37_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext38_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext39_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext3_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext40_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext41_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext42_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext43_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext44_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext45_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext46_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext47_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext48_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext49_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext4_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext50_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext51_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext52_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext53_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext54_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext55_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext56_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext5_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext6_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext7_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext8_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_ext9_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_iddg_prim_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext10_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext11_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext12_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext13_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext14_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext15_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext16_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext17_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext18_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext19_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext1_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext20_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext21_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext22_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext23_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext24_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext25_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext26_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext27_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext28_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext29_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext2_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext30_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext31_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext32_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext33_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext34_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext35_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext36_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext37_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext38_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext39_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext3_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext40_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext41_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext42_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext43_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext44_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext45_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext46_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext47_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext48_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext49_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext4_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext50_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext51_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext52_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext53_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext54_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext55_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext56_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext5_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext6_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext7_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext8_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_ext9_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_pma_prim_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext10_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext11_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext12_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext13_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext14_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext15_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext16_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext17_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext18_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext19_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext1_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext20_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext21_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext22_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext23_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext24_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext25_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext26_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext27_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext28_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext29_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext2_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext30_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext31_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext32_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext33_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext34_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext35_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext36_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext37_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext38_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext39_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext3_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext40_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext41_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext42_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext43_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext44_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext45_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext46_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext47_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext48_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext49_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext4_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext50_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext51_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext52_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext53_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext54_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext55_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext56_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext5_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext6_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext7_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext8_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_ext9_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer1_surf_rover_prim_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer2_cruise.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer2_hga_stowed.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer2_surf_hga_all_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer2_surf_idd_all_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer2_surf_iddg_all_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer2_surf_pma_all_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/MER/kernels/ck/mer2_surf_rover_all_v1.bc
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
		"${DISTDIR}"/de410.bsp \
		"${DISTDIR}"/de410.bsp.lbl \
		"${DISTDIR}"/de410_de910.bsp \
		"${DISTDIR}"/mar033.bsp \
		"${DISTDIR}"/mer1_cruise.bsp \
		"${DISTDIR}"/mer1_edl_rcb_v1.bsp \
		"${DISTDIR}"/mer1_ls_040128_iau2000_v1.bsp \
		"${DISTDIR}"/mer1_still_at_ls_v1.bsp \
		"${DISTDIR}"/mer1_struct_ver11.bsp \
		"${DISTDIR}"/mer1_surf_iddg.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext10_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext11_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext12_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext13_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext14_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext15_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext16_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext17_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext18_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext19_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext1_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext20_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext21_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext22_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext23_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext24_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext25_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext26_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext27_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext28_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext29_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext2_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext30_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext31_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext32_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext33_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext34_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext35_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext36_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext37_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext38_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext39_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext3_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext40_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext41_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext42_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext43_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext44_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext45_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext46_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext47_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext48_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext49_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext4_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext50_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext51_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext52_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext53_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext54_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext55_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext56_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext5_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext6_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext7_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext8_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_ext9_v1.bsp \
		"${DISTDIR}"/mer1_surf_iddg_prim_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover.bsp \
		"${DISTDIR}"/mer1_surf_rover_0001_3240_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_cs.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext10_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext11_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext12_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext13_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext14_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext15_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext16_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext17_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext18_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext19_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext1_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext20_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext21_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext22_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext23_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext24_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext25_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext26_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext27_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext28_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext29_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext2_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext30_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext31_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext32_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext33_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext34_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext36_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext37_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext38_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext39_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext3_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext40_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext41_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext42_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext43_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext44_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext45_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext46_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext47_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext48_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext49_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext4_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext50_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext51_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext52_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext53_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext54_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext55_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext56_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext5_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext6_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext7_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext8_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ext9_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_prim_v1.bsp \
		"${DISTDIR}"/mer1_surf_rover_ro.bsp \
		"${DISTDIR}"/mer1_surf_roverrl.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_0001_3240_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_cs.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext10_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext11_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext12_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext13_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext14_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext15_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext16_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext17_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext18_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext19_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext1_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext20_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext21_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext22_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext23_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext24_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext25_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext26_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext27_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext28_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext29_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext2_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext30_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext31_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext32_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext33_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext34_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext36_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext37_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext38_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext39_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext3_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext40_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext41_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext42_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext43_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext44_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext45_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext46_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext47_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext48_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext49_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext4_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext50_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext51_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext52_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext53_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext54_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext55_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext56_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext5_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext6_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext7_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext8_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ext9_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_prim_v1.bsp \
		"${DISTDIR}"/mer1_surf_roverrl_ro.bsp \
		"${DISTDIR}"/mer2_cruise.bsp \
		"${DISTDIR}"/mer2_edl_rcb_v1.bsp \
		"${DISTDIR}"/mer2_ls_040108_iau2000_v1.bsp \
		"${DISTDIR}"/mer2_still_at_ls_v1.bsp \
		"${DISTDIR}"/mer2_struct_ver11.bsp \
		"${DISTDIR}"/mer2_surf_iddg_all_v1.bsp \
		"${DISTDIR}"/mer2_surf_rover_all_v01.bsp \
		"${DISTDIR}"/mer2_surf_rover_ro_v01.bsp \
		"${DISTDIR}"/mer2_surf_roverrl_all_v01.bsp \
		"${DISTDIR}"/mer2_surf_roverrl_ro_v01.bsp \
		"${DISTDIR}"/spk_b_s_071029-160101_110624.bsp \
		"${DISTDIR}"/spk_b_s_071029-160101_110624.bsp.lbl \
		"${DISTDIR}"/MER_253_SCLKSCET.00001.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00002.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00003.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00004.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00005.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00006.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00007.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00008.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00009.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00010.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00011.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00012.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00013.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00014.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00015.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00016.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00017.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00018.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00019.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00020.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00021.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00022.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00023.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00024.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00025.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00026.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00027.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00028.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00029.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00030.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00031.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00032.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00033.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00034.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00035.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00036.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00037.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00038.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00039.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00040.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00041.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00042.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00043.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00044.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00045.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00046.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00047.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00048.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00049.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00050.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00051.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00052.tsc \
		"${DISTDIR}"/MER_253_SCLKSCET.00053.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00001.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00002.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00003.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00004.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00005.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00006.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00007.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00008.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00009.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00010.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00011.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00012.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00013.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00014.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00015.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00016.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00017.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00018.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00019.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00020.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00021.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00022.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00023.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00024.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00025.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00026.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00027.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00028.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00029.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00030.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00031.tsc \
		"${DISTDIR}"/MER_254_SCLKSCET.00032.tsc \
		"${DISTDIR}"/mer1.tsc \
		"${DISTDIR}"/mer1_hlst_tm20b3_v2.tsc \
		"${DISTDIR}"/mer2.tsc \
		"${DISTDIR}"/mer2_hlst_ep55a3_v2.tsc \
		"${DISTDIR}"/mer2_hlst_ep78a3p_v2.tsc \
		"${DISTDIR}"/MER_1_SCLKSCET.00001.tsc \
		"${DISTDIR}"/MER_2_SCLKSCET.00001.tsc \
		"${DISTDIR}"/mer1_alst_ep78b2.tsc \
		"${DISTDIR}"/mer1_alst_ip96b2.tsc \
		"${DISTDIR}"/mer1_alst_tm20b2.tsc \
		"${DISTDIR}"/mer1_alst_tm20b3.tsc \
		"${DISTDIR}"/mer1_hlst_tm20b3.tsc \
		"${DISTDIR}"/mer2_alst_ep55a2.tsc \
		"${DISTDIR}"/mer2_alst_ep55a3.tsc \
		"${DISTDIR}"/mer2_alst_ep78a3p.tsc \
		"${DISTDIR}"/mer2_alst_ip84a2.tsc \
		"${DISTDIR}"/mer2_alst_tm10a2.tsc \
		"${DISTDIR}"/mer2_hlst_ep55a3.tsc \
		"${DISTDIR}"/mer2_hlst_ep78a3p.tsc \
		"${DISTDIR}"/mera_prototype.sclkscet.tsc \
		"${DISTDIR}"/merb_prototype.sclkscet.tsc \
		"${DISTDIR}"/mera_alst_ep55a2.tsc \
		"${DISTDIR}"/mera_alst_ip84a2.tsc \
		"${DISTDIR}"/mera_alst_tm10a2.tsc \
		"${DISTDIR}"/merb_alst_ep78b2.tsc \
		"${DISTDIR}"/merb_alst_ip96b2.tsc \
		"${DISTDIR}"/merb_alst_tm20b2.tsc \
		"${DISTDIR}"/mer_mars_iau1991.tpc \
		"${DISTDIR}"/mer1_fl_20040125_c33.ti \
		"${DISTDIR}"/mer1_fr_20040125_c34.ti \
		"${DISTDIR}"/mer1_mi_f1_20040125_c195.ti \
		"${DISTDIR}"/mer1_mi_f2_20040125_c194.ti \
		"${DISTDIR}"/mer1_nl_20040125_c196.ti \
		"${DISTDIR}"/mer1_nr_20040125_c197.ti \
		"${DISTDIR}"/mer1_pl_f1_20040125_c198.ti \
		"${DISTDIR}"/mer1_pl_f2_20040125_c199.ti \
		"${DISTDIR}"/mer1_pl_f3_20040125_c200.ti \
		"${DISTDIR}"/mer1_pl_f4_20040125_c201.ti \
		"${DISTDIR}"/mer1_pl_f5_20040125_c202.ti \
		"${DISTDIR}"/mer1_pl_f6_20040125_c203.ti \
		"${DISTDIR}"/mer1_pl_f7_20040125_c204.ti \
		"${DISTDIR}"/mer1_pl_f8_20040125_c205.ti \
		"${DISTDIR}"/mer1_pr_f1_20040125_c206.ti \
		"${DISTDIR}"/mer1_pr_f2_20040125_c207.ti \
		"${DISTDIR}"/mer1_pr_f3_20040125_c208.ti \
		"${DISTDIR}"/mer1_pr_f4_20040125_c209.ti \
		"${DISTDIR}"/mer1_pr_f5_20040125_c210.ti \
		"${DISTDIR}"/mer1_pr_f6_20040125_c211.ti \
		"${DISTDIR}"/mer1_pr_f7_20040125_c212.ti \
		"${DISTDIR}"/mer1_pr_f8_20040125_c213.ti \
		"${DISTDIR}"/mer1_rl_20040125_c35.ti \
		"${DISTDIR}"/mer1_rr_20040125_c36.ti \
		"${DISTDIR}"/mer2_fl_20031204_c58.ti \
		"${DISTDIR}"/mer2_fr_20031204_c59.ti \
		"${DISTDIR}"/mer2_mi_f1_20031204_c173.ti \
		"${DISTDIR}"/mer2_mi_f2_20031204_c172.ti \
		"${DISTDIR}"/mer2_nl_20031204_c174.ti \
		"${DISTDIR}"/mer2_nr_20031204_c175.ti \
		"${DISTDIR}"/mer2_pl_f1_20031204_c176.ti \
		"${DISTDIR}"/mer2_pl_f2_20031204_c177.ti \
		"${DISTDIR}"/mer2_pl_f3_20031204_c178.ti \
		"${DISTDIR}"/mer2_pl_f4_20031204_c179.ti \
		"${DISTDIR}"/mer2_pl_f5_20031204_c180.ti \
		"${DISTDIR}"/mer2_pl_f6_20031204_c181.ti \
		"${DISTDIR}"/mer2_pl_f7_20031204_c182.ti \
		"${DISTDIR}"/mer2_pl_f8_20031204_c183.ti \
		"${DISTDIR}"/mer2_pr_f1_20031204_c184.ti \
		"${DISTDIR}"/mer2_pr_f2_20031204_c185.ti \
		"${DISTDIR}"/mer2_pr_f3_20031204_c186.ti \
		"${DISTDIR}"/mer2_pr_f4_20031204_c187.ti \
		"${DISTDIR}"/mer2_pr_f5_20031204_c188.ti \
		"${DISTDIR}"/mer2_pr_f6_20031204_c189.ti \
		"${DISTDIR}"/mer2_pr_f7_20031204_c190.ti \
		"${DISTDIR}"/mer2_pr_f8_20031204_c191.ti \
		"${DISTDIR}"/mer2_rl_20031204_c60.ti \
		"${DISTDIR}"/mer2_rr_20031204_c61.ti \
		"${DISTDIR}"/mer1.tf \
		"${DISTDIR}"/mer1_tp_tm20b3_iau2000_v1.tf \
		"${DISTDIR}"/mer1_v01.tf \
		"${DISTDIR}"/mer1_v05.tf \
		"${DISTDIR}"/mer1_v06.tf \
		"${DISTDIR}"/mer1_v07.tf \
		"${DISTDIR}"/mer1_v09.tf \
		"${DISTDIR}"/mer1_v10.tf \
		"${DISTDIR}"/mer1_v11.tf \
		"${DISTDIR}"/mer2.tf \
		"${DISTDIR}"/mer2_tp_ep55a3_iau2000_v1.tf \
		"${DISTDIR}"/mer2_tp_ep78a3p_iau2000_v1.tf \
		"${DISTDIR}"/mer2_v01.tf \
		"${DISTDIR}"/mer2_v03.tf \
		"${DISTDIR}"/mer2_v04.tf \
		"${DISTDIR}"/mer2_v05.tf \
		"${DISTDIR}"/mer2_v06.tf \
		"${DISTDIR}"/mer2_v09.tf \
		"${DISTDIR}"/mer2_v10.tf \
		"${DISTDIR}"/mer1_v00.tf \
		"${DISTDIR}"/mer2_v00.tf \
		"${DISTDIR}"/mer1_tp_ep78b2_iau2000_v1.tf \
		"${DISTDIR}"/mer1_tp_ip96b2_iau2000_v1.tf \
		"${DISTDIR}"/mer1_tp_tm20b2_iau2000_v1.tf \
		"${DISTDIR}"/mer2_tp_ep55a2_iau2000_v1.tf \
		"${DISTDIR}"/mer2_tp_ip84a2_iau2000_v1.tf \
		"${DISTDIR}"/mer2_tp_tm10a2_iau2000_v1.tf \
		"${DISTDIR}"/mera_tp_ep55a2_iau2000_v1.tf \
		"${DISTDIR}"/mera_tp_ip84a2_iau2000_v1.tf \
		"${DISTDIR}"/mera_tp_tm10a2_iau2000_v1.tf \
		"${DISTDIR}"/mera_v00.tf \
		"${DISTDIR}"/merb_tp_ep78b2_iau2000_v1.tf \
		"${DISTDIR}"/merb_tp_ip96b2_iau2000_v1.tf \
		"${DISTDIR}"/merb_tp_tm20b2_iau2000_v1.tf \
		"${DISTDIR}"/merb_v00.tf \
		"${DISTDIR}"/mera_ll_ep55a2_iau1991_v1.tf \
		"${DISTDIR}"/mera_ll_ip84a2_iau1991_v1.tf \
		"${DISTDIR}"/mera_ll_tm10a2_iau1991_v1.tf \
		"${DISTDIR}"/mera_ll_vm41a2_iau1991_v1.tf \
		"${DISTDIR}"/mera_ll_vm53a2_iau1991_v1.tf \
		"${DISTDIR}"/merb_ll_ep49b2_iau1991_v1.tf \
		"${DISTDIR}"/merb_ll_ip96b2_iau1991_v1.tf \
		"${DISTDIR}"/merb_ll_tm20b2_iau1991_v1.tf \
		"${DISTDIR}"/merb_ll_vm53b2_iau1991_v1.tf \
		"${DISTDIR}"/mer1_cruise.bc \
		"${DISTDIR}"/mer1_hga_stowed.bc \
		"${DISTDIR}"/mer1_surf_hga.bc \
		"${DISTDIR}"/mer1_surf_hga_ext10_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext11_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext12_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext13_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext14_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext15_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext16_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext17_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext18_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext19_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext1_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext20_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext21_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext22_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext23_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext24_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext25_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext26_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext27_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext28_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext29_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext2_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext30_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext31_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext32_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext33_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext34_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext35_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext36_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext37_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext38_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext39_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext3_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext40_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext41_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext42_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext43_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext44_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext45_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext46_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext47_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext48_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext49_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext4_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext50_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext51_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext52_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext53_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext54_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext55_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext56_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext5_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext6_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext7_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext8_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_ext9_v1.bc \
		"${DISTDIR}"/mer1_surf_hga_prim_v1.bc \
		"${DISTDIR}"/mer1_surf_idd.bc \
		"${DISTDIR}"/mer1_surf_idd_ext10_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext11_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext12_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext13_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext14_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext15_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext16_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext17_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext18_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext19_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext1_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext20_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext21_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext22_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext23_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext24_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext25_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext26_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext27_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext28_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext29_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext2_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext30_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext31_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext32_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext33_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext34_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext35_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext36_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext37_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext38_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext39_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext3_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext40_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext41_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext42_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext43_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext44_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext45_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext46_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext47_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext48_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext49_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext4_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext50_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext51_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext52_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext53_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext54_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext55_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext56_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext5_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext6_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext7_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext8_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_ext9_v1.bc \
		"${DISTDIR}"/mer1_surf_idd_prim_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext10_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext11_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext12_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext13_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext14_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext15_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext16_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext17_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext18_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext19_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext1_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext20_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext21_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext22_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext23_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext24_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext25_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext26_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext27_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext28_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext29_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext2_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext30_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext31_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext32_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext33_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext34_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext35_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext36_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext37_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext38_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext39_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext3_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext40_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext41_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext42_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext43_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext44_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext45_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext46_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext47_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext48_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext49_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext4_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext50_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext51_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext52_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext53_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext54_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext55_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext56_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext5_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext6_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext7_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext8_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_ext9_v1.bc \
		"${DISTDIR}"/mer1_surf_iddg_prim_v1.bc \
		"${DISTDIR}"/mer1_surf_pma.bc \
		"${DISTDIR}"/mer1_surf_pma_ext10_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext11_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext12_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext13_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext14_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext15_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext16_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext17_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext18_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext19_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext1_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext20_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext21_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext22_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext23_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext24_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext25_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext26_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext27_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext28_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext29_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext2_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext30_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext31_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext32_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext33_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext34_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext35_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext36_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext37_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext38_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext39_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext3_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext40_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext41_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext42_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext43_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext44_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext45_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext46_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext47_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext48_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext49_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext4_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext50_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext51_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext52_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext53_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext54_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext55_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext56_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext5_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext6_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext7_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext8_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_ext9_v1.bc \
		"${DISTDIR}"/mer1_surf_pma_prim_v1.bc \
		"${DISTDIR}"/mer1_surf_rover.bc \
		"${DISTDIR}"/mer1_surf_rover_ext10_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext11_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext12_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext13_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext14_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext15_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext16_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext17_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext18_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext19_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext1_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext20_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext21_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext22_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext23_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext24_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext25_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext26_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext27_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext28_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext29_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext2_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext30_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext31_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext32_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext33_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext34_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext35_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext36_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext37_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext38_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext39_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext3_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext40_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext41_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext42_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext43_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext44_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext45_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext46_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext47_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext48_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext49_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext4_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext50_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext51_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext52_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext53_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext54_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext55_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext56_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext5_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext6_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext7_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext8_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_ext9_v1.bc \
		"${DISTDIR}"/mer1_surf_rover_prim_v1.bc \
		"${DISTDIR}"/mer2_cruise.bc \
		"${DISTDIR}"/mer2_hga_stowed.bc \
		"${DISTDIR}"/mer2_surf_hga_all_v1.bc \
		"${DISTDIR}"/mer2_surf_idd_all_v1.bc \
		"${DISTDIR}"/mer2_surf_iddg_all_v1.bc \
		"${DISTDIR}"/mer2_surf_pma_all_v1.bc \
		"${DISTDIR}"/mer2_surf_rover_all_v1.bc
}
