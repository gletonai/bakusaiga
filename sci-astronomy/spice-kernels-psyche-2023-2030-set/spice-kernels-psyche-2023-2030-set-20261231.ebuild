# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Psyche launch, Mars flyby and asteroid-arrival windows"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/de440.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/mar097.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_dsoc_helmos_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_dsoc_helmos_v01.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_dsoc_helmos_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_dsoc_helmos_v02.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_dsoc_kryoneri_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_dsoc_kryoneri_v01.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_dsoc_octl_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_dsoc_palomar_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_rec_231013-231018_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_rec_231013-231018_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_rec_231016-231210_231220_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_rec_231016-231210_231220_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_rec_260223-260502_260601_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_rec_260223-260502_260601_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_rec_260501-260713_260804_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_rec_260501-260713_260804_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_231013-311101_231016_v1_merged.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_231013-311101_231016_v1_merged.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240127-260401_240308_v1_SHORT.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240127-260401_240308_v1_SHORT.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240327-290716_240226_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240327-290716_240226_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240327-290716_240307_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240327-290716_240307_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240513-290716_240418_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240513-290716_240418_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240617-290716_240515_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240617-290716_240515_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240708-290716_240613_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240708-290716_240613_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240805-290716_240711_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240805-290716_240711_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240903-290716_240808_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240903-290716_240808_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240903-290716_240809_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240903-290716_240809_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240923-290716_240827_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_240923-290716_240827_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_241029-290716_241002_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_241029-290716_241002_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_241125-290716_241030_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_241125-290716_241030_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_241230-290716_241205_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_241230-290716_241205_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250204-290716_250113_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250204-290716_250113_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250225-290716_250130_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250225-290716_250130_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250227-260601_250506_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250227-260601_250506_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250325-290626_250228_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250325-290626_250228_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250422-290626_250326_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250422-290626_250326_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250422-290626_250411_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250422-290626_250411_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250520-290626_250424_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250520-290626_250424_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250520-290626_250501_v1.5.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250520-290626_250501_v1.5.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250617-290626_250522_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250617-290626_250522_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250714-290626_250618_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250714-290626_250618_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250811-290626_250717_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250811-290626_250717_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250908-290626_250814_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_250908-290626_250814_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_251027-290626_251016_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_251027-290626_251016_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_260223-290626_260217_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_260223-290626_260217_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_260601-290310_260717_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_260601-290310_260717_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_260601-290611_260528_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_260601-290611_260528_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_260904-290211_260805_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_260904-290211_260805_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_261005-290225_260909_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_261005-290225_260909_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_261102-290224_261007_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_261102-290224_261007_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_261130-290228_261104_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_261130-290228_261104_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_270105-290227_261210_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_ref_270105-290227_261210_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231013-231112_230913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231013-231112_230913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240116_231017_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240116_231017_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231102_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231102_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231109_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231109_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231116_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231116_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231122_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231122_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231122_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231014-240430_231122_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231019-240117_231019_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231019-240117_231019_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231027-240430_231130_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_231027-240430_231130_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250227-260601_250429_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250227-260601_250429_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250403-260601_250528_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250403-260601_250528_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250519-260601_250624_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250519-260601_250624_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250519-260601_250701_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250519-260601_250701_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250519-260601_250708_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250519-260601_250708_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250519-260601_250715_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250519-260601_250715_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250616-260601_250722_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250616-260601_250722_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250616-260601_250729_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250616-260601_250729_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250616-260601_250819_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250616-260601_250819_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250616-260601_250916_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250616-260601_250916_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250811-260601_251021_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250811-260601_251021_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250912-260601_251202_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250912-260601_251202_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250912-260601_260114_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_250912-260601_260114_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_251014-260601_260303_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_251014-260601_260303_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260314-261001_260518_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260314-261001_260518_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260517-261101_260630_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260517-261101_260630_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260517-261201_260811_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260517-261201_260811_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260517-270201_260916_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260517-270201_260916_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260531-270301_261020_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_sc-eph_260531-270301_261020_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_struct_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_struct_v01.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_struct_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/psyche_struct_v02.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/dom_test_only.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/dom_test_only.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231005-231105-230426_ORT4b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231005-231105-230426_ORT4b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231005-231105-230426_ORT6b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231005-231105-230426_ORT6b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231005-290623_230228_v1_TT12yx006.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231005-290623_230228_v1_TT12yx006.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231005-290817_230623_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231005-290817_230623_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231012-311101_230928_v1_merged.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_231012-311101_230928_v1_merged.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_240508-290622_230405_v1_yx006TT12.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_240508-290622_230405_v1_yx006TT12.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_240529-290623_230511_v1_iTT12b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_ref_240529-290623_230511_v1_iTT12b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231005-231104_230503_v1-ort4b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231005-231104_230503_v1-ort4b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231005-231104_230503_v1-ort6b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231005-231104_230503_v1-ort6b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231005-231104_230913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231005-231104_230913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231006-231105_230503_v1-ort4b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231006-231105_230503_v1-ort4b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231006-231105_230503_v1-ort6b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231006-231105_230503_v1-ort6b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231006-231105_230913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231006-231105_230913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231007-231106_230503_v1-ort4b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231007-231106_230503_v1-ort4b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231007-231106_230503_v1-ort6b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231007-231106_230503_v1-ort6b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231007-231106_230913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231007-231106_230913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231008-231107_230503_v1-ort4b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231008-231107_230503_v1-ort4b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231008-231107_230503_v1-ort6b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231008-231107_230503_v1-ort6b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231008-231107_230913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231008-231107_230913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231009-231108_230510_v1-ort6b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231009-231108_230510_v1-ort6b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231012-231111_230913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231012-231111_230913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231014-231113_230913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231014-231113_230913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231015-231114_230913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231015-231114_230913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231016-231115_230913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sc-eph_231016-231115_230913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sps_231009-231108_230510_v1-ort6b.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_sps_231009-231108_230510_v1-ort6b.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/spk/zzarchive/psyche_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00000.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00045.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00047.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00050.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00055.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00058.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00059.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00063.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00064.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00068.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00069.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00070.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00080.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00091.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00095.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00100.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00106.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00112.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00118.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00121.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00128.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00134.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00140.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00147.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00151.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00152.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00154.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/sclk/PSYC_255_SCLKSCET.00159.tsc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/pck/earth_200101_990825_predict.bpc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/pck/psyche_v00.tpc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/pck/psyche_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ik/psyche_grns_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ik/psyche_grns_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ik/psyche_imager_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ik/psyche_imager_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ik/psyche_mag_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ik/psyche_mag_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ik/psyche_struct_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/fk/psyche_fk_v06.tf
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/fk/psyche_fk_v07.tf
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/fk/psyche_fk_v08.tf
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/fk/psyche_fk_v09.tf
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/fk/psyche_fk_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/dsk/psyche_shepard2017_k002_v1.bds
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/dsk/psyche_shepard2021_k003_v1.bds
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_231023_231029.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_231030_231105.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260330_260405.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260406_260412.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260413_260419.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260420_260426.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260427_260503.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260504_260510.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260511_260517.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260518_260524.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260525_260531.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260601_260607.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260608_260614.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260615_260621.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260622_260628.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_ep_rec_260629_260705.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_231013_231015.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_231016_231022.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_231023_231029.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_231030_231105.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260330_260405.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260406_260412.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260413_260419.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260420_260426.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260427_260503.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260504_260510.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260511_260517.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260518_260524.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260525_260531.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260601_260607.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260608_260614.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260615_260621.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260622_260628.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sa_rec_260629_260705.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_pred_yc027.00_260331_260501.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_pred_yc027.01_260331_260501.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_pred_yc028.00_260501_260601.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_pred_yc028.p1_260501_260601.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_pred_yc029.00_260601_260713.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_231014_231015.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_231016_231022.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_231023_231029.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_231030_231105.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260330_260405.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260406_260412.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260413_260419.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260420_260426.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260427_260503.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260504_260510.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260511_260517.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260518_260524.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260525_260531.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260601_260607.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260608_260614.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260615_260621.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260622_260628.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/psyche_sc_rec_260629_260705.bc
	https://naif.jpl.nasa.gov/pub/naif/PSYCHE/kernels/ck/zzarchive/psyche_sc_pred_css_cal.01_231005_231006.bc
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
		"${DISTDIR}"/de440.bsp.lbl \
		"${DISTDIR}"/mar097.bsp.lbl \
		"${DISTDIR}"/psyche_dsoc_helmos_v01.bsp \
		"${DISTDIR}"/psyche_dsoc_helmos_v01.bsp.lbl \
		"${DISTDIR}"/psyche_dsoc_helmos_v02.bsp \
		"${DISTDIR}"/psyche_dsoc_helmos_v02.bsp.lbl \
		"${DISTDIR}"/psyche_dsoc_kryoneri_v01.bsp \
		"${DISTDIR}"/psyche_dsoc_kryoneri_v01.bsp.lbl \
		"${DISTDIR}"/psyche_dsoc_octl_v01.bsp \
		"${DISTDIR}"/psyche_dsoc_palomar_v01.bsp \
		"${DISTDIR}"/psyche_rec_231013-231018_v1.bsp \
		"${DISTDIR}"/psyche_rec_231013-231018_v1.bsp.lbl \
		"${DISTDIR}"/psyche_rec_231016-231210_231220_v1.bsp \
		"${DISTDIR}"/psyche_rec_231016-231210_231220_v1.bsp.lbl \
		"${DISTDIR}"/psyche_rec_260223-260502_260601_v1.bsp \
		"${DISTDIR}"/psyche_rec_260223-260502_260601_v1.bsp.lbl \
		"${DISTDIR}"/psyche_rec_260501-260713_260804_v1.bsp \
		"${DISTDIR}"/psyche_rec_260501-260713_260804_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_231013-311101_231016_v1_merged.bsp \
		"${DISTDIR}"/psyche_ref_231013-311101_231016_v1_merged.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240127-260401_240308_v1_SHORT.bsp \
		"${DISTDIR}"/psyche_ref_240127-260401_240308_v1_SHORT.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240327-290716_240226_v1.bsp \
		"${DISTDIR}"/psyche_ref_240327-290716_240226_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240327-290716_240307_v1.bsp \
		"${DISTDIR}"/psyche_ref_240327-290716_240307_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240513-290716_240418_v1.bsp \
		"${DISTDIR}"/psyche_ref_240513-290716_240418_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240617-290716_240515_v1.bsp \
		"${DISTDIR}"/psyche_ref_240617-290716_240515_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240708-290716_240613_v1.bsp \
		"${DISTDIR}"/psyche_ref_240708-290716_240613_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240805-290716_240711_v1.bsp \
		"${DISTDIR}"/psyche_ref_240805-290716_240711_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240903-290716_240808_v1.bsp \
		"${DISTDIR}"/psyche_ref_240903-290716_240808_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240903-290716_240809_v2.bsp \
		"${DISTDIR}"/psyche_ref_240903-290716_240809_v2.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240923-290716_240827_v1.bsp \
		"${DISTDIR}"/psyche_ref_240923-290716_240827_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_241029-290716_241002_v1.bsp \
		"${DISTDIR}"/psyche_ref_241029-290716_241002_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_241125-290716_241030_v1.bsp \
		"${DISTDIR}"/psyche_ref_241125-290716_241030_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_241230-290716_241205_v1.bsp \
		"${DISTDIR}"/psyche_ref_241230-290716_241205_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250204-290716_250113_v1.bsp \
		"${DISTDIR}"/psyche_ref_250204-290716_250113_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250225-290716_250130_v1.bsp \
		"${DISTDIR}"/psyche_ref_250225-290716_250130_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250227-260601_250506_v1.bsp \
		"${DISTDIR}"/psyche_ref_250227-260601_250506_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250325-290626_250228_v1.bsp \
		"${DISTDIR}"/psyche_ref_250325-290626_250228_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250422-290626_250326_v1.bsp \
		"${DISTDIR}"/psyche_ref_250422-290626_250326_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250422-290626_250411_v1.bsp \
		"${DISTDIR}"/psyche_ref_250422-290626_250411_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250520-290626_250424_v1.bsp \
		"${DISTDIR}"/psyche_ref_250520-290626_250424_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250520-290626_250501_v1.5.bsp \
		"${DISTDIR}"/psyche_ref_250520-290626_250501_v1.5.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250617-290626_250522_v1.bsp \
		"${DISTDIR}"/psyche_ref_250617-290626_250522_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250714-290626_250618_v1.bsp \
		"${DISTDIR}"/psyche_ref_250714-290626_250618_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250811-290626_250717_v1.bsp \
		"${DISTDIR}"/psyche_ref_250811-290626_250717_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_250908-290626_250814_v1.bsp \
		"${DISTDIR}"/psyche_ref_250908-290626_250814_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_251027-290626_251016_v1.bsp \
		"${DISTDIR}"/psyche_ref_251027-290626_251016_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_260223-290626_260217_v1.bsp \
		"${DISTDIR}"/psyche_ref_260223-290626_260217_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_260601-290310_260717_v1.bsp \
		"${DISTDIR}"/psyche_ref_260601-290310_260717_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_260601-290611_260528_v1.bsp \
		"${DISTDIR}"/psyche_ref_260601-290611_260528_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_260904-290211_260805_v1.bsp \
		"${DISTDIR}"/psyche_ref_260904-290211_260805_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_261005-290225_260909_v1.bsp \
		"${DISTDIR}"/psyche_ref_261005-290225_260909_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_261102-290224_261007_v1.bsp \
		"${DISTDIR}"/psyche_ref_261102-290224_261007_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_261130-290228_261104_v1.bsp \
		"${DISTDIR}"/psyche_ref_261130-290228_261104_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_270105-290227_261210_v1.bsp \
		"${DISTDIR}"/psyche_ref_270105-290227_261210_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231013-231112_230913_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231013-231112_230913_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231014-240116_231017_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231014-240116_231017_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231102_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231102_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231109_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231109_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231116_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231116_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231122_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231122_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231122_v2.bsp \
		"${DISTDIR}"/psyche_sc-eph_231014-240430_231122_v2.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231019-240117_231019_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231019-240117_231019_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231027-240430_231130_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231027-240430_231130_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250227-260601_250429_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250227-260601_250429_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250403-260601_250528_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250403-260601_250528_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250519-260601_250624_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250519-260601_250624_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250519-260601_250701_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250519-260601_250701_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250519-260601_250708_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250519-260601_250708_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250519-260601_250715_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250519-260601_250715_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250616-260601_250722_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250616-260601_250722_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250616-260601_250729_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250616-260601_250729_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250616-260601_250819_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250616-260601_250819_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250616-260601_250916_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250616-260601_250916_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250811-260601_251021_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250811-260601_251021_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250912-260601_251202_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250912-260601_251202_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_250912-260601_260114_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_250912-260601_260114_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_251014-260601_260303_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_251014-260601_260303_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_260314-261001_260518_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_260314-261001_260518_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_260517-261101_260630_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_260517-261101_260630_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_260517-261201_260811_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_260517-261201_260811_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_260517-270201_260916_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_260517-270201_260916_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_260531-270301_261020_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_260531-270301_261020_v1.bsp.lbl \
		"${DISTDIR}"/psyche_struct_v01.bsp \
		"${DISTDIR}"/psyche_struct_v01.bsp.lbl \
		"${DISTDIR}"/psyche_struct_v02.bsp \
		"${DISTDIR}"/psyche_struct_v02.bsp.lbl \
		"${DISTDIR}"/dom_test_only.bsp \
		"${DISTDIR}"/dom_test_only.bsp.lbl \
		"${DISTDIR}"/psyche_ref_231005-231105-230426_ORT4b.bsp \
		"${DISTDIR}"/psyche_ref_231005-231105-230426_ORT4b.bsp.lbl \
		"${DISTDIR}"/psyche_ref_231005-231105-230426_ORT6b.bsp \
		"${DISTDIR}"/psyche_ref_231005-231105-230426_ORT6b.bsp.lbl \
		"${DISTDIR}"/psyche_ref_231005-290623_230228_v1_TT12yx006.bsp \
		"${DISTDIR}"/psyche_ref_231005-290623_230228_v1_TT12yx006.bsp.lbl \
		"${DISTDIR}"/psyche_ref_231005-290817_230623_v1.bsp \
		"${DISTDIR}"/psyche_ref_231005-290817_230623_v1.bsp.lbl \
		"${DISTDIR}"/psyche_ref_231012-311101_230928_v1_merged.bsp \
		"${DISTDIR}"/psyche_ref_231012-311101_230928_v1_merged.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240508-290622_230405_v1_yx006TT12.bsp \
		"${DISTDIR}"/psyche_ref_240508-290622_230405_v1_yx006TT12.bsp.lbl \
		"${DISTDIR}"/psyche_ref_240529-290623_230511_v1_iTT12b.bsp \
		"${DISTDIR}"/psyche_ref_240529-290623_230511_v1_iTT12b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231005-231104_230503_v1-ort4b.bsp \
		"${DISTDIR}"/psyche_sc-eph_231005-231104_230503_v1-ort4b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231005-231104_230503_v1-ort6b.bsp \
		"${DISTDIR}"/psyche_sc-eph_231005-231104_230503_v1-ort6b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231005-231104_230913_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231005-231104_230913_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231006-231105_230503_v1-ort4b.bsp \
		"${DISTDIR}"/psyche_sc-eph_231006-231105_230503_v1-ort4b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231006-231105_230503_v1-ort6b.bsp \
		"${DISTDIR}"/psyche_sc-eph_231006-231105_230503_v1-ort6b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231006-231105_230913_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231006-231105_230913_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231007-231106_230503_v1-ort4b.bsp \
		"${DISTDIR}"/psyche_sc-eph_231007-231106_230503_v1-ort4b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231007-231106_230503_v1-ort6b.bsp \
		"${DISTDIR}"/psyche_sc-eph_231007-231106_230503_v1-ort6b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231007-231106_230913_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231007-231106_230913_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231008-231107_230503_v1-ort4b.bsp \
		"${DISTDIR}"/psyche_sc-eph_231008-231107_230503_v1-ort4b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231008-231107_230503_v1-ort6b.bsp \
		"${DISTDIR}"/psyche_sc-eph_231008-231107_230503_v1-ort6b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231008-231107_230913_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231008-231107_230913_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231009-231108_230510_v1-ort6b.bsp \
		"${DISTDIR}"/psyche_sc-eph_231009-231108_230510_v1-ort6b.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231012-231111_230913_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231012-231111_230913_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231014-231113_230913_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231014-231113_230913_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231015-231114_230913_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231015-231114_230913_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sc-eph_231016-231115_230913_v1.bsp \
		"${DISTDIR}"/psyche_sc-eph_231016-231115_230913_v1.bsp.lbl \
		"${DISTDIR}"/psyche_sps_231009-231108_230510_v1-ort6b.bsp \
		"${DISTDIR}"/psyche_sps_231009-231108_230510_v1-ort6b.bsp.lbl \
		"${DISTDIR}"/psyche_v01.bsp \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00000.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00001.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00002.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00003.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00004.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00007.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00008.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00009.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00010.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00011.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00012.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00013.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00014.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00015.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00016.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00017.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00018.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00019.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00020.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00021.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00022.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00024.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00026.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00027.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00028.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00029.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00030.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00031.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00032.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00033.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00034.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00036.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00037.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00038.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00039.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00040.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00041.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00042.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00043.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00044.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00045.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00047.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00050.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00051.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00052.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00053.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00055.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00058.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00059.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00063.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00064.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00068.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00069.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00070.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00071.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00080.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00084.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00091.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00095.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00100.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00106.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00112.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00118.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00121.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00128.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00134.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00140.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00147.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00151.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00152.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00154.tsc \
		"${DISTDIR}"/PSYC_255_SCLKSCET.00159.tsc \
		"${DISTDIR}"/earth_200101_990825_predict.bpc \
		"${DISTDIR}"/psyche_v00.tpc \
		"${DISTDIR}"/psyche_v01.tpc \
		"${DISTDIR}"/psyche_grns_v03.ti \
		"${DISTDIR}"/psyche_grns_v04.ti \
		"${DISTDIR}"/psyche_imager_v04.ti \
		"${DISTDIR}"/psyche_imager_v05.ti \
		"${DISTDIR}"/psyche_mag_v03.ti \
		"${DISTDIR}"/psyche_mag_v04.ti \
		"${DISTDIR}"/psyche_struct_v03.ti \
		"${DISTDIR}"/psyche_fk_v06.tf \
		"${DISTDIR}"/psyche_fk_v07.tf \
		"${DISTDIR}"/psyche_fk_v08.tf \
		"${DISTDIR}"/psyche_fk_v09.tf \
		"${DISTDIR}"/psyche_fk_v10.tf \
		"${DISTDIR}"/psyche_shepard2017_k002_v1.bds \
		"${DISTDIR}"/psyche_shepard2021_k003_v1.bds \
		"${DISTDIR}"/psyche_ep_rec_231023_231029.bc \
		"${DISTDIR}"/psyche_ep_rec_231030_231105.bc \
		"${DISTDIR}"/psyche_ep_rec_260330_260405.bc \
		"${DISTDIR}"/psyche_ep_rec_260406_260412.bc \
		"${DISTDIR}"/psyche_ep_rec_260413_260419.bc \
		"${DISTDIR}"/psyche_ep_rec_260420_260426.bc \
		"${DISTDIR}"/psyche_ep_rec_260427_260503.bc \
		"${DISTDIR}"/psyche_ep_rec_260504_260510.bc \
		"${DISTDIR}"/psyche_ep_rec_260511_260517.bc \
		"${DISTDIR}"/psyche_ep_rec_260518_260524.bc \
		"${DISTDIR}"/psyche_ep_rec_260525_260531.bc \
		"${DISTDIR}"/psyche_ep_rec_260601_260607.bc \
		"${DISTDIR}"/psyche_ep_rec_260608_260614.bc \
		"${DISTDIR}"/psyche_ep_rec_260615_260621.bc \
		"${DISTDIR}"/psyche_ep_rec_260622_260628.bc \
		"${DISTDIR}"/psyche_ep_rec_260629_260705.bc \
		"${DISTDIR}"/psyche_sa_rec_231013_231015.bc \
		"${DISTDIR}"/psyche_sa_rec_231016_231022.bc \
		"${DISTDIR}"/psyche_sa_rec_231023_231029.bc \
		"${DISTDIR}"/psyche_sa_rec_231030_231105.bc \
		"${DISTDIR}"/psyche_sa_rec_260330_260405.bc \
		"${DISTDIR}"/psyche_sa_rec_260406_260412.bc \
		"${DISTDIR}"/psyche_sa_rec_260413_260419.bc \
		"${DISTDIR}"/psyche_sa_rec_260420_260426.bc \
		"${DISTDIR}"/psyche_sa_rec_260427_260503.bc \
		"${DISTDIR}"/psyche_sa_rec_260504_260510.bc \
		"${DISTDIR}"/psyche_sa_rec_260511_260517.bc \
		"${DISTDIR}"/psyche_sa_rec_260518_260524.bc \
		"${DISTDIR}"/psyche_sa_rec_260525_260531.bc \
		"${DISTDIR}"/psyche_sa_rec_260601_260607.bc \
		"${DISTDIR}"/psyche_sa_rec_260608_260614.bc \
		"${DISTDIR}"/psyche_sa_rec_260615_260621.bc \
		"${DISTDIR}"/psyche_sa_rec_260622_260628.bc \
		"${DISTDIR}"/psyche_sa_rec_260629_260705.bc \
		"${DISTDIR}"/psyche_sc_pred_yc027.00_260331_260501.bc \
		"${DISTDIR}"/psyche_sc_pred_yc027.01_260331_260501.bc \
		"${DISTDIR}"/psyche_sc_pred_yc028.00_260501_260601.bc \
		"${DISTDIR}"/psyche_sc_pred_yc028.p1_260501_260601.bc \
		"${DISTDIR}"/psyche_sc_pred_yc029.00_260601_260713.bc \
		"${DISTDIR}"/psyche_sc_rec_231014_231015.bc \
		"${DISTDIR}"/psyche_sc_rec_231016_231022.bc \
		"${DISTDIR}"/psyche_sc_rec_231023_231029.bc \
		"${DISTDIR}"/psyche_sc_rec_231030_231105.bc \
		"${DISTDIR}"/psyche_sc_rec_260330_260405.bc \
		"${DISTDIR}"/psyche_sc_rec_260406_260412.bc \
		"${DISTDIR}"/psyche_sc_rec_260413_260419.bc \
		"${DISTDIR}"/psyche_sc_rec_260420_260426.bc \
		"${DISTDIR}"/psyche_sc_rec_260427_260503.bc \
		"${DISTDIR}"/psyche_sc_rec_260504_260510.bc \
		"${DISTDIR}"/psyche_sc_rec_260511_260517.bc \
		"${DISTDIR}"/psyche_sc_rec_260518_260524.bc \
		"${DISTDIR}"/psyche_sc_rec_260525_260531.bc \
		"${DISTDIR}"/psyche_sc_rec_260601_260607.bc \
		"${DISTDIR}"/psyche_sc_rec_260608_260614.bc \
		"${DISTDIR}"/psyche_sc_rec_260615_260621.bc \
		"${DISTDIR}"/psyche_sc_rec_260622_260628.bc \
		"${DISTDIR}"/psyche_sc_rec_260629_260705.bc \
		"${DISTDIR}"/psyche_sc_pred_css_cal.01_231005_231006.bc
}
