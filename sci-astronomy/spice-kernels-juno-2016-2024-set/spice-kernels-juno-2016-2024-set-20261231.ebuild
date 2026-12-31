# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Juno Jupiter arrival and 2023-2024 Io flyby windows"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/de434s.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/de434s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/de436s.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/de436s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/de438s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/de442s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_pred_orbit.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_rec_orbit.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_struct_v00.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_struct_v00.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_struct_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_struct_v01.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_struct_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_struct_v03.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_struct_v03.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_struct_v04.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/juno_struct_v04.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup230.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup230.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup310.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup310.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup363.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup363.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup380s.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup380s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup388s.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/jup388s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_nob_160413_161209_160712_PRM.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_nob_160413_161209_160712_PRM.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_nob_160705_161210_160901_jm0005.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_nob_160705_161210_160901_jm0005.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_nob_160705_170105_161003.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_nob_160705_170105_161003.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_0805-1625-launch_0808_0629.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_0805-1625-launch_0808_0629.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_140703_160713_150818_joiPA_prelim.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_140703_160713_150818_joiPA_prelim.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_140903_160713_150818_joiPA_prelim.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_140903_160713_150818_joiPA_prelim.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_140903_160713_150826_joiPA_final.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_140903_160713_150826_joiPA_final.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_151003_160701_160317_jc063.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_151003_160701_160317_jc063.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_151003_160713_160210_joiPB_prelim.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_151003_160713_160210_joiPB_prelim.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_151003_160713_160223_joiPB_final.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_151003_160713_160223_joiPB_final.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160203_160701_160510_tcm12_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160203_160701_160510_tcm12_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160413_161001_160707_joicu_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160413_161001_160707_joicu_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160413_161001_160708_joicu_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160413_161001_160708_joicu_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160413_161009_160708_jm0003.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160413_161009_160708_jm0003.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160413_161016_160712_jm0003.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160413_161016_160712_jm0003.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_161216_160901_otm01_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_161216_160901_otm01_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_161216_160907_otm01_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_161216_160907_otm01_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_161216_160912_btm01_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_161216_160912_btm01_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_161216_160913_btm01_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_161216_160913_btm01_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_170105_161003_jm0405.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_160705_170105_161003_jm0405.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230819_231230_231002_otm55_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230819_231230_231002_otm55_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230819_231230_231004_otm55_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230819_231230_231004_otm55_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230819_240102_231005_jm0560.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230819_240102_231005_jm0560.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230907_240203_231113_otm56_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230907_240203_231113_otm56_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230907_240203_231113_otm56_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230907_240203_231113_otm56_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230907_240206_231113_jm0570.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_230907_240206_231113_jm0570.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231016_240203_231124_apo56_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231016_240203_231124_apo56_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231016_240203_231213_stm56_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231016_240203_231213_stm56_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231016_240203_231218_stm56_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231016_240203_231218_stm56_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231123_240307_240101_btm57_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231123_240307_240101_btm57_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231123_240307_240102_btm57_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231123_240307_240102_btm57_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231227_240412_240119_jm0590.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_231227_240412_240119_jm0590.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240107_240408_240208_apo58_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240107_240408_240208_apo58_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240107_240408_240212_apo58_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240107_240408_240212_apo58_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240107_240412_240213_apo58_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240107_240412_240213_apo58_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240107_240515_240226_jm0600.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240107_240515_240226_jm0600.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240515_240311_apo59_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240515_240311_apo59_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240515_240313_apo59_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240515_240313_apo59_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240515_240326_stm59_p.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240515_240326_stm59_p.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240515_240328_stm59_f.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240515_240328_stm59_f.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240616_240401_jm0610.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_pre_240204_240616_240401_jm0610.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_rec_231104_231212_231220.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_rec_231104_231212_231220.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_rec_231212_240118_240119.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_rec_231212_240118_240119.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_rec_240118_240221_240226.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/spk_rec_240118_240221_240226.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/spk/zzarchive/110805LD-120918-0920DSM-160705AD-to-pj34_r090608_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00000.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00045.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00046.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00047.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00048.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00049.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00054.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00055.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00056.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00057.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00058.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00059.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00060.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00061.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00062.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00063.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00064.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00065.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00066.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00067.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00068.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00069.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00070.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00072.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00073.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00074.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00075.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00076.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00077.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00078.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00079.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00080.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00081.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00082.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00083.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00085.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00086.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00087.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00088.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00089.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00090.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00091.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00092.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00093.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00094.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00095.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00096.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00097.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00098.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00099.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00100.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00101.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00102.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00103.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00104.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00105.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00106.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00107.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00108.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00109.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00110.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00111.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00112.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00113.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00114.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00115.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00116.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00117.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00118.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00119.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00120.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00121.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00122.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00123.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00124.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00125.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00126.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00127.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00128.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00129.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00130.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00131.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00132.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00133.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00134.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00135.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00136.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00137.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00138.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00139.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00140.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00141.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00142.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00143.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00144.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00145.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00146.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00147.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00148.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00149.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00150.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00151.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00152.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00153.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00154.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00155.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00156.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00157.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00158.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00159.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00160.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00161.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00162.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00163.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00164.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00165.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00166.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00167.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00168.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00169.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00170.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00171.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00172.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00173.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00174.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00175.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00176.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00177.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00178.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00179.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00180.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00181.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00182.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00183.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00184.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00185.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00186.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00187.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00188.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00189.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00190.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00191.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00192.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00193.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00194.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00195.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00196.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00197.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00198.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00199.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00200.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00201.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00202.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00203.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00204.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00205.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00206.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00207.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00208.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00209.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00210.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00211.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00212.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00213.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/sclk/JNO_SCLKSCET.00214.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_jade_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_jade_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_jedi_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_jedi_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_jiram_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_jiram_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_jiram_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_junocam_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_junocam_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_junocam_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_junocam_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_mag_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_mag_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_mag_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_mwr_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_mwr_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_mwr_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_struct_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_struct_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_struct_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_uvs_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_uvs_v06.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_waves_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ik/juno_waves_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/fk/juno_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/fk/juno_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/fk/juno_v07.tf
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/fk/juno_v08.tf
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/fk/juno_v09.tf
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/fk/juno_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/fk/juno_v11.tf
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/fk/juno_v12.tf
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/att_recon_quat_11_271_20_56.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_160603_160630_jc064a00_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_160708_160729_jm0001a00_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_160708_160729_jm0001a00_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_160708_160729_jm0001rp_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_160708_160729_jm0001rp_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_231121_231229_jm0560a_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_231121_231229_jm0560rp_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_231229_240202_jm0570a_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_231229_240202_jm0570rp_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_240202_240306_jm0580a_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_prl_240202_240306_jm0580rp_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_11107_11107_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_160619_160625_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_160626_160702_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_160703_160705_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_160705_160709_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_160710_160716_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_231217_231223_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_231224_231230_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_231229_231230_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_231229_231230_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_231231_240106_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_240107_240113_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_240114_240120_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_240121_240127_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_240128_240203_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_240202_240204_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_240204_240210_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_240211_240217_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_240218_240224_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUNO/kernels/ck/juno_sc_rec_test.bc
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
		"${DISTDIR}"/de434s.bsp \
		"${DISTDIR}"/de434s.bsp.lbl \
		"${DISTDIR}"/de436s.bsp \
		"${DISTDIR}"/de436s.bsp.lbl \
		"${DISTDIR}"/de438s.bsp.lbl \
		"${DISTDIR}"/de442s.bsp.lbl \
		"${DISTDIR}"/juno_pred_orbit.bsp \
		"${DISTDIR}"/juno_rec_orbit.bsp \
		"${DISTDIR}"/juno_struct_v00.bsp \
		"${DISTDIR}"/juno_struct_v00.bsp.lbl \
		"${DISTDIR}"/juno_struct_v01.bsp \
		"${DISTDIR}"/juno_struct_v01.bsp.lbl \
		"${DISTDIR}"/juno_struct_v02.bsp \
		"${DISTDIR}"/juno_struct_v03.bsp \
		"${DISTDIR}"/juno_struct_v03.bsp.lbl \
		"${DISTDIR}"/juno_struct_v04.bsp \
		"${DISTDIR}"/juno_struct_v04.bsp.lbl \
		"${DISTDIR}"/jup230.bsp \
		"${DISTDIR}"/jup230.bsp.lbl \
		"${DISTDIR}"/jup310.bsp \
		"${DISTDIR}"/jup310.bsp.lbl \
		"${DISTDIR}"/jup363.bsp \
		"${DISTDIR}"/jup363.bsp.lbl \
		"${DISTDIR}"/jup380s.bsp \
		"${DISTDIR}"/jup380s.bsp.lbl \
		"${DISTDIR}"/jup388s.bsp \
		"${DISTDIR}"/jup388s.bsp.lbl \
		"${DISTDIR}"/spk_nob_160413_161209_160712_PRM.bsp \
		"${DISTDIR}"/spk_nob_160413_161209_160712_PRM.bsp.lbl \
		"${DISTDIR}"/spk_nob_160705_161210_160901_jm0005.bsp \
		"${DISTDIR}"/spk_nob_160705_161210_160901_jm0005.bsp.lbl \
		"${DISTDIR}"/spk_nob_160705_170105_161003.bsp \
		"${DISTDIR}"/spk_nob_160705_170105_161003.bsp.lbl \
		"${DISTDIR}"/spk_pre_0805-1625-launch_0808_0629.bsp \
		"${DISTDIR}"/spk_pre_0805-1625-launch_0808_0629.bsp.lbl \
		"${DISTDIR}"/spk_pre_140703_160713_150818_joiPA_prelim.bsp \
		"${DISTDIR}"/spk_pre_140703_160713_150818_joiPA_prelim.bsp.lbl \
		"${DISTDIR}"/spk_pre_140903_160713_150818_joiPA_prelim.bsp \
		"${DISTDIR}"/spk_pre_140903_160713_150818_joiPA_prelim.bsp.lbl \
		"${DISTDIR}"/spk_pre_140903_160713_150826_joiPA_final.bsp \
		"${DISTDIR}"/spk_pre_140903_160713_150826_joiPA_final.bsp.lbl \
		"${DISTDIR}"/spk_pre_151003_160701_160317_jc063.bsp \
		"${DISTDIR}"/spk_pre_151003_160701_160317_jc063.bsp.lbl \
		"${DISTDIR}"/spk_pre_151003_160713_160210_joiPB_prelim.bsp \
		"${DISTDIR}"/spk_pre_151003_160713_160210_joiPB_prelim.bsp.lbl \
		"${DISTDIR}"/spk_pre_151003_160713_160223_joiPB_final.bsp \
		"${DISTDIR}"/spk_pre_151003_160713_160223_joiPB_final.bsp.lbl \
		"${DISTDIR}"/spk_pre_160203_160701_160510_tcm12_p.bsp \
		"${DISTDIR}"/spk_pre_160203_160701_160510_tcm12_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_160413_161001_160707_joicu_p.bsp \
		"${DISTDIR}"/spk_pre_160413_161001_160707_joicu_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_160413_161001_160708_joicu_f.bsp \
		"${DISTDIR}"/spk_pre_160413_161001_160708_joicu_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_160413_161009_160708_jm0003.bsp \
		"${DISTDIR}"/spk_pre_160413_161009_160708_jm0003.bsp.lbl \
		"${DISTDIR}"/spk_pre_160413_161016_160712_jm0003.bsp \
		"${DISTDIR}"/spk_pre_160413_161016_160712_jm0003.bsp.lbl \
		"${DISTDIR}"/spk_pre_160705_161216_160901_otm01_p.bsp \
		"${DISTDIR}"/spk_pre_160705_161216_160901_otm01_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_160705_161216_160907_otm01_f.bsp \
		"${DISTDIR}"/spk_pre_160705_161216_160907_otm01_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_160705_161216_160912_btm01_p.bsp \
		"${DISTDIR}"/spk_pre_160705_161216_160912_btm01_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_160705_161216_160913_btm01_f.bsp \
		"${DISTDIR}"/spk_pre_160705_161216_160913_btm01_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_160705_170105_161003_jm0405.bsp \
		"${DISTDIR}"/spk_pre_160705_170105_161003_jm0405.bsp.lbl \
		"${DISTDIR}"/spk_pre_230819_231230_231002_otm55_p.bsp \
		"${DISTDIR}"/spk_pre_230819_231230_231002_otm55_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_230819_231230_231004_otm55_f.bsp \
		"${DISTDIR}"/spk_pre_230819_231230_231004_otm55_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_230819_240102_231005_jm0560.bsp \
		"${DISTDIR}"/spk_pre_230819_240102_231005_jm0560.bsp.lbl \
		"${DISTDIR}"/spk_pre_230907_240203_231113_otm56_f.bsp \
		"${DISTDIR}"/spk_pre_230907_240203_231113_otm56_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_230907_240203_231113_otm56_p.bsp \
		"${DISTDIR}"/spk_pre_230907_240203_231113_otm56_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_230907_240206_231113_jm0570.bsp \
		"${DISTDIR}"/spk_pre_230907_240206_231113_jm0570.bsp.lbl \
		"${DISTDIR}"/spk_pre_231016_240203_231124_apo56_p.bsp \
		"${DISTDIR}"/spk_pre_231016_240203_231124_apo56_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_231016_240203_231213_stm56_p.bsp \
		"${DISTDIR}"/spk_pre_231016_240203_231213_stm56_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_231016_240203_231218_stm56_f.bsp \
		"${DISTDIR}"/spk_pre_231016_240203_231218_stm56_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_231123_240307_240101_btm57_p.bsp \
		"${DISTDIR}"/spk_pre_231123_240307_240101_btm57_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_231123_240307_240102_btm57_f.bsp \
		"${DISTDIR}"/spk_pre_231123_240307_240102_btm57_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_231227_240412_240119_jm0590.bsp \
		"${DISTDIR}"/spk_pre_231227_240412_240119_jm0590.bsp.lbl \
		"${DISTDIR}"/spk_pre_240107_240408_240208_apo58_p.bsp \
		"${DISTDIR}"/spk_pre_240107_240408_240208_apo58_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_240107_240408_240212_apo58_f.bsp \
		"${DISTDIR}"/spk_pre_240107_240408_240212_apo58_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_240107_240412_240213_apo58_f.bsp \
		"${DISTDIR}"/spk_pre_240107_240412_240213_apo58_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_240107_240515_240226_jm0600.bsp \
		"${DISTDIR}"/spk_pre_240107_240515_240226_jm0600.bsp.lbl \
		"${DISTDIR}"/spk_pre_240204_240515_240311_apo59_p.bsp \
		"${DISTDIR}"/spk_pre_240204_240515_240311_apo59_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_240204_240515_240313_apo59_f.bsp \
		"${DISTDIR}"/spk_pre_240204_240515_240313_apo59_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_240204_240515_240326_stm59_p.bsp \
		"${DISTDIR}"/spk_pre_240204_240515_240326_stm59_p.bsp.lbl \
		"${DISTDIR}"/spk_pre_240204_240515_240328_stm59_f.bsp \
		"${DISTDIR}"/spk_pre_240204_240515_240328_stm59_f.bsp.lbl \
		"${DISTDIR}"/spk_pre_240204_240616_240401_jm0610.bsp \
		"${DISTDIR}"/spk_pre_240204_240616_240401_jm0610.bsp.lbl \
		"${DISTDIR}"/spk_rec_231104_231212_231220.bsp \
		"${DISTDIR}"/spk_rec_231104_231212_231220.bsp.lbl \
		"${DISTDIR}"/spk_rec_231212_240118_240119.bsp \
		"${DISTDIR}"/spk_rec_231212_240118_240119.bsp.lbl \
		"${DISTDIR}"/spk_rec_240118_240221_240226.bsp \
		"${DISTDIR}"/spk_rec_240118_240221_240226.bsp.lbl \
		"${DISTDIR}"/110805LD-120918-0920DSM-160705AD-to-pj34_r090608_v2.bsp \
		"${DISTDIR}"/JNO_SCLKSCET.00000.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00001.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00002.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00003.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00004.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00005.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00006.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00007.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00008.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00009.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00010.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00011.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00012.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00013.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00014.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00015.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00016.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00017.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00018.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00019.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00020.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00021.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00022.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00023.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00024.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00025.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00026.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00027.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00028.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00029.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00030.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00031.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00032.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00033.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00034.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00035.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00036.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00037.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00038.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00039.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00040.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00041.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00042.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00043.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00044.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00045.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00046.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00047.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00048.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00049.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00051.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00052.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00053.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00054.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00055.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00056.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00057.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00058.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00059.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00060.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00061.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00062.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00063.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00064.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00065.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00066.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00067.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00068.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00069.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00070.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00071.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00072.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00073.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00074.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00075.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00076.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00077.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00078.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00079.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00080.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00081.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00082.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00083.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00084.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00085.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00086.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00087.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00088.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00089.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00090.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00091.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00092.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00093.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00094.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00095.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00096.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00097.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00098.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00099.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00100.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00101.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00102.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00103.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00104.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00105.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00106.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00107.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00108.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00109.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00110.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00111.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00112.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00113.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00114.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00115.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00116.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00117.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00118.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00119.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00120.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00121.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00122.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00123.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00124.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00125.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00126.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00127.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00128.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00129.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00130.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00131.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00132.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00133.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00134.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00135.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00136.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00137.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00138.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00139.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00140.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00141.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00142.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00143.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00144.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00145.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00146.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00147.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00148.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00149.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00150.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00151.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00152.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00153.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00154.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00155.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00156.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00157.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00158.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00159.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00160.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00161.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00162.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00163.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00164.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00165.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00166.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00167.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00168.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00169.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00170.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00171.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00172.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00173.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00174.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00175.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00176.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00177.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00178.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00179.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00180.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00181.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00182.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00183.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00184.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00185.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00186.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00187.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00188.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00189.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00190.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00191.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00192.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00193.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00194.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00195.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00196.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00197.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00198.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00199.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00200.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00201.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00202.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00203.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00204.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00205.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00206.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00207.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00208.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00209.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00210.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00211.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00212.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00213.tsc \
		"${DISTDIR}"/JNO_SCLKSCET.00214.tsc \
		"${DISTDIR}"/juno_jade_v00.ti \
		"${DISTDIR}"/juno_jade_v01.ti \
		"${DISTDIR}"/juno_jedi_v00.ti \
		"${DISTDIR}"/juno_jedi_v02.ti \
		"${DISTDIR}"/juno_jiram_v00.ti \
		"${DISTDIR}"/juno_jiram_v01.ti \
		"${DISTDIR}"/juno_jiram_v02.ti \
		"${DISTDIR}"/juno_junocam_v00.ti \
		"${DISTDIR}"/juno_junocam_v01.ti \
		"${DISTDIR}"/juno_junocam_v02.ti \
		"${DISTDIR}"/juno_junocam_v03.ti \
		"${DISTDIR}"/juno_mag_v00.ti \
		"${DISTDIR}"/juno_mag_v03.ti \
		"${DISTDIR}"/juno_mag_v04.ti \
		"${DISTDIR}"/juno_mwr_v00.ti \
		"${DISTDIR}"/juno_mwr_v01.ti \
		"${DISTDIR}"/juno_mwr_v02.ti \
		"${DISTDIR}"/juno_struct_v00.ti \
		"${DISTDIR}"/juno_struct_v01.ti \
		"${DISTDIR}"/juno_struct_v02.ti \
		"${DISTDIR}"/juno_uvs_v00.ti \
		"${DISTDIR}"/juno_uvs_v06.ti \
		"${DISTDIR}"/juno_waves_v00.ti \
		"${DISTDIR}"/juno_waves_v02.ti \
		"${DISTDIR}"/juno_v01.tf \
		"${DISTDIR}"/juno_v02.tf \
		"${DISTDIR}"/juno_v07.tf \
		"${DISTDIR}"/juno_v08.tf \
		"${DISTDIR}"/juno_v09.tf \
		"${DISTDIR}"/juno_v10.tf \
		"${DISTDIR}"/juno_v11.tf \
		"${DISTDIR}"/juno_v12.tf \
		"${DISTDIR}"/att_recon_quat_11_271_20_56.bc \
		"${DISTDIR}"/juno_sc_prl_160603_160630_jc064a00_v01.bc \
		"${DISTDIR}"/juno_sc_prl_160708_160729_jm0001a00_v01.bc \
		"${DISTDIR}"/juno_sc_prl_160708_160729_jm0001a00_v02.bc \
		"${DISTDIR}"/juno_sc_prl_160708_160729_jm0001rp_v01.bc \
		"${DISTDIR}"/juno_sc_prl_160708_160729_jm0001rp_v02.bc \
		"${DISTDIR}"/juno_sc_prl_231121_231229_jm0560a_v01.bc \
		"${DISTDIR}"/juno_sc_prl_231121_231229_jm0560rp_v01.bc \
		"${DISTDIR}"/juno_sc_prl_231229_240202_jm0570a_v01.bc \
		"${DISTDIR}"/juno_sc_prl_231229_240202_jm0570rp_v01.bc \
		"${DISTDIR}"/juno_sc_prl_240202_240306_jm0580a_v01.bc \
		"${DISTDIR}"/juno_sc_prl_240202_240306_jm0580rp_v01.bc \
		"${DISTDIR}"/juno_sc_rec_11107_11107_v01.bc \
		"${DISTDIR}"/juno_sc_rec_160619_160625_v01.bc \
		"${DISTDIR}"/juno_sc_rec_160626_160702_v01.bc \
		"${DISTDIR}"/juno_sc_rec_160703_160705_v01.bc \
		"${DISTDIR}"/juno_sc_rec_160705_160709_v01.bc \
		"${DISTDIR}"/juno_sc_rec_160710_160716_v01.bc \
		"${DISTDIR}"/juno_sc_rec_231217_231223_v01.bc \
		"${DISTDIR}"/juno_sc_rec_231224_231230_v01.bc \
		"${DISTDIR}"/juno_sc_rec_231229_231230_v01.bc \
		"${DISTDIR}"/juno_sc_rec_231229_231230_v02.bc \
		"${DISTDIR}"/juno_sc_rec_231231_240106_v01.bc \
		"${DISTDIR}"/juno_sc_rec_240107_240113_v01.bc \
		"${DISTDIR}"/juno_sc_rec_240114_240120_v01.bc \
		"${DISTDIR}"/juno_sc_rec_240121_240127_v01.bc \
		"${DISTDIR}"/juno_sc_rec_240128_240203_v01.bc \
		"${DISTDIR}"/juno_sc_rec_240202_240204_v01.bc \
		"${DISTDIR}"/juno_sc_rec_240204_240210_v01.bc \
		"${DISTDIR}"/juno_sc_rec_240211_240217_v01.bc \
		"${DISTDIR}"/juno_sc_rec_240218_240224_v01.bc \
		"${DISTDIR}"/juno_sc_rec_test.bc
}
