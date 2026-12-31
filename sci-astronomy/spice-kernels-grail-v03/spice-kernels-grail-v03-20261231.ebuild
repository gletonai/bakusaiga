# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE GRAIL PDS SPICE kernel set (grail_v03.tm)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/fk/grail_crashsite_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/fk/grail_v07.tf
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ik/gra_ant_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ik/gra_mk_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ik/gra_sta_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ik/grb_ant_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ik/grb_mk_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ik/grb_sta_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/sclk/gra_sclkscet_00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/sclk/grb_sclkscet_00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/grail_110910_120102_nav_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/grail_120102_120301_nav_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/grail_120301_120529_nav_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/grail_120529_120830_nav_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/grail_120830_121217_nav_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/grail_121217_991231_crashsite_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/grail_120301_120529_sci_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/grail_120830_121026_sci_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/spk/grail_121026_121214_sci_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_110910_110911.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_110912_110918.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_110919_110925.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_110926_111002.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111003_111009.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111010_111016.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111017_111023.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111024_111030.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111031_111106.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111107_111113.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111114_111120.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111121_111127.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111128_111204.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111205_111211.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111212_111218.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111219_111225.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_111226_120101.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120102_120108.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120109_120115.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120116_120122.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120123_120129.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120130_120205.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120206_120212.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120213_120219.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120220_120226.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120227_120304.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120305_120311.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120312_120318.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120319_120325.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120326_120401.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120402_120408.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120409_120415.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120416_120422.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120423_120429.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120430_120506.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120507_120513.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120514_120520.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120521_120527.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120528_120603.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120604_120610.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120611_120617.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120618_120624.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120625_120701.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120702_120708.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120709_120715.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120716_120722.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120723_120729.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120730_120805.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120806_120812.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120813_120819.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120820_120826.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120827_120902.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120903_120909.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120910_120916.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120917_120923.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_120924_120930.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121001_121007.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121008_121014.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121015_121021.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121022_121028.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121029_121104.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121105_121111.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121112_121118.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121119_121125.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121126_121202.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121203_121209.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121210_121216.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/gra_rec_121217_121217.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_110910_110911.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_110912_110918.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_110919_110925.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_110926_111002.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111003_111009.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111010_111016.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111017_111023.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111024_111030.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111031_111106.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111107_111113.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111114_111120.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111121_111127.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111128_111204.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111205_111211.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111212_111218.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111219_111225.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_111226_120101.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120102_120108.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120109_120115.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120116_120122.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120123_120129.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120130_120205.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120206_120212.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120213_120219.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120220_120226.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120227_120304.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120305_120311.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120312_120318.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120319_120325.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120326_120401.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120402_120408.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120409_120415.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120416_120422.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120423_120429.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120430_120506.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120507_120513.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120514_120520.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120521_120527.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120528_120603.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120604_120610.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120611_120617.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120618_120624.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120625_120701.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120702_120708.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120709_120715.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120716_120722.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120723_120729.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120730_120805.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120806_120812.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120813_120819.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120820_120826.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120827_120902.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120903_120909.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120910_120916.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120917_120923.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_120924_120930.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121001_121007.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121008_121014.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121015_121021.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121022_121028.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121029_121104.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121105_121111.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121112_121118.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121119_121125.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121126_121202.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121203_121209.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121210_121216.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/data/ck/grb_rec_121217_121217.bc
	https://naif.jpl.nasa.gov/pub/naif/pds/data/grail-l-spice-6-v1.0/grlsp_1000/extras/mk/grail_v03.tm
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
		"${DISTDIR}"/grail_crashsite_v01.tf \
		"${DISTDIR}"/grail_v07.tf \
		"${DISTDIR}"/gra_ant_v01.ti \
		"${DISTDIR}"/gra_mk_v02.ti \
		"${DISTDIR}"/gra_sta_v01.ti \
		"${DISTDIR}"/grb_ant_v01.ti \
		"${DISTDIR}"/grb_mk_v02.ti \
		"${DISTDIR}"/grb_sta_v01.ti \
		"${DISTDIR}"/gra_sclkscet_00014.tsc \
		"${DISTDIR}"/grb_sclkscet_00021.tsc \
		"${DISTDIR}"/grail_110910_120102_nav_v01.bsp \
		"${DISTDIR}"/grail_120102_120301_nav_v01.bsp \
		"${DISTDIR}"/grail_120301_120529_nav_v01.bsp \
		"${DISTDIR}"/grail_120529_120830_nav_v01.bsp \
		"${DISTDIR}"/grail_120830_121217_nav_v01.bsp \
		"${DISTDIR}"/grail_121217_991231_crashsite_v01.bsp \
		"${DISTDIR}"/grail_120301_120529_sci_v02.bsp \
		"${DISTDIR}"/grail_120830_121026_sci_v01.bsp \
		"${DISTDIR}"/grail_121026_121214_sci_v01.bsp \
		"${DISTDIR}"/gra_rec_110910_110911.bc \
		"${DISTDIR}"/gra_rec_110912_110918.bc \
		"${DISTDIR}"/gra_rec_110919_110925.bc \
		"${DISTDIR}"/gra_rec_110926_111002.bc \
		"${DISTDIR}"/gra_rec_111003_111009.bc \
		"${DISTDIR}"/gra_rec_111010_111016.bc \
		"${DISTDIR}"/gra_rec_111017_111023.bc \
		"${DISTDIR}"/gra_rec_111024_111030.bc \
		"${DISTDIR}"/gra_rec_111031_111106.bc \
		"${DISTDIR}"/gra_rec_111107_111113.bc \
		"${DISTDIR}"/gra_rec_111114_111120.bc \
		"${DISTDIR}"/gra_rec_111121_111127.bc \
		"${DISTDIR}"/gra_rec_111128_111204.bc \
		"${DISTDIR}"/gra_rec_111205_111211.bc \
		"${DISTDIR}"/gra_rec_111212_111218.bc \
		"${DISTDIR}"/gra_rec_111219_111225.bc \
		"${DISTDIR}"/gra_rec_111226_120101.bc \
		"${DISTDIR}"/gra_rec_120102_120108.bc \
		"${DISTDIR}"/gra_rec_120109_120115.bc \
		"${DISTDIR}"/gra_rec_120116_120122.bc \
		"${DISTDIR}"/gra_rec_120123_120129.bc \
		"${DISTDIR}"/gra_rec_120130_120205.bc \
		"${DISTDIR}"/gra_rec_120206_120212.bc \
		"${DISTDIR}"/gra_rec_120213_120219.bc \
		"${DISTDIR}"/gra_rec_120220_120226.bc \
		"${DISTDIR}"/gra_rec_120227_120304.bc \
		"${DISTDIR}"/gra_rec_120305_120311.bc \
		"${DISTDIR}"/gra_rec_120312_120318.bc \
		"${DISTDIR}"/gra_rec_120319_120325.bc \
		"${DISTDIR}"/gra_rec_120326_120401.bc \
		"${DISTDIR}"/gra_rec_120402_120408.bc \
		"${DISTDIR}"/gra_rec_120409_120415.bc \
		"${DISTDIR}"/gra_rec_120416_120422.bc \
		"${DISTDIR}"/gra_rec_120423_120429.bc \
		"${DISTDIR}"/gra_rec_120430_120506.bc \
		"${DISTDIR}"/gra_rec_120507_120513.bc \
		"${DISTDIR}"/gra_rec_120514_120520.bc \
		"${DISTDIR}"/gra_rec_120521_120527.bc \
		"${DISTDIR}"/gra_rec_120528_120603.bc \
		"${DISTDIR}"/gra_rec_120604_120610.bc \
		"${DISTDIR}"/gra_rec_120611_120617.bc \
		"${DISTDIR}"/gra_rec_120618_120624.bc \
		"${DISTDIR}"/gra_rec_120625_120701.bc \
		"${DISTDIR}"/gra_rec_120702_120708.bc \
		"${DISTDIR}"/gra_rec_120709_120715.bc \
		"${DISTDIR}"/gra_rec_120716_120722.bc \
		"${DISTDIR}"/gra_rec_120723_120729.bc \
		"${DISTDIR}"/gra_rec_120730_120805.bc \
		"${DISTDIR}"/gra_rec_120806_120812.bc \
		"${DISTDIR}"/gra_rec_120813_120819.bc \
		"${DISTDIR}"/gra_rec_120820_120826.bc \
		"${DISTDIR}"/gra_rec_120827_120902.bc \
		"${DISTDIR}"/gra_rec_120903_120909.bc \
		"${DISTDIR}"/gra_rec_120910_120916.bc \
		"${DISTDIR}"/gra_rec_120917_120923.bc \
		"${DISTDIR}"/gra_rec_120924_120930.bc \
		"${DISTDIR}"/gra_rec_121001_121007.bc \
		"${DISTDIR}"/gra_rec_121008_121014.bc \
		"${DISTDIR}"/gra_rec_121015_121021.bc \
		"${DISTDIR}"/gra_rec_121022_121028.bc \
		"${DISTDIR}"/gra_rec_121029_121104.bc \
		"${DISTDIR}"/gra_rec_121105_121111.bc \
		"${DISTDIR}"/gra_rec_121112_121118.bc \
		"${DISTDIR}"/gra_rec_121119_121125.bc \
		"${DISTDIR}"/gra_rec_121126_121202.bc \
		"${DISTDIR}"/gra_rec_121203_121209.bc \
		"${DISTDIR}"/gra_rec_121210_121216.bc \
		"${DISTDIR}"/gra_rec_121217_121217.bc \
		"${DISTDIR}"/grb_rec_110910_110911.bc \
		"${DISTDIR}"/grb_rec_110912_110918.bc \
		"${DISTDIR}"/grb_rec_110919_110925.bc \
		"${DISTDIR}"/grb_rec_110926_111002.bc \
		"${DISTDIR}"/grb_rec_111003_111009.bc \
		"${DISTDIR}"/grb_rec_111010_111016.bc \
		"${DISTDIR}"/grb_rec_111017_111023.bc \
		"${DISTDIR}"/grb_rec_111024_111030.bc \
		"${DISTDIR}"/grb_rec_111031_111106.bc \
		"${DISTDIR}"/grb_rec_111107_111113.bc \
		"${DISTDIR}"/grb_rec_111114_111120.bc \
		"${DISTDIR}"/grb_rec_111121_111127.bc \
		"${DISTDIR}"/grb_rec_111128_111204.bc \
		"${DISTDIR}"/grb_rec_111205_111211.bc \
		"${DISTDIR}"/grb_rec_111212_111218.bc \
		"${DISTDIR}"/grb_rec_111219_111225.bc \
		"${DISTDIR}"/grb_rec_111226_120101.bc \
		"${DISTDIR}"/grb_rec_120102_120108.bc \
		"${DISTDIR}"/grb_rec_120109_120115.bc \
		"${DISTDIR}"/grb_rec_120116_120122.bc \
		"${DISTDIR}"/grb_rec_120123_120129.bc \
		"${DISTDIR}"/grb_rec_120130_120205.bc \
		"${DISTDIR}"/grb_rec_120206_120212.bc \
		"${DISTDIR}"/grb_rec_120213_120219.bc \
		"${DISTDIR}"/grb_rec_120220_120226.bc \
		"${DISTDIR}"/grb_rec_120227_120304.bc \
		"${DISTDIR}"/grb_rec_120305_120311.bc \
		"${DISTDIR}"/grb_rec_120312_120318.bc \
		"${DISTDIR}"/grb_rec_120319_120325.bc \
		"${DISTDIR}"/grb_rec_120326_120401.bc \
		"${DISTDIR}"/grb_rec_120402_120408.bc \
		"${DISTDIR}"/grb_rec_120409_120415.bc \
		"${DISTDIR}"/grb_rec_120416_120422.bc \
		"${DISTDIR}"/grb_rec_120423_120429.bc \
		"${DISTDIR}"/grb_rec_120430_120506.bc \
		"${DISTDIR}"/grb_rec_120507_120513.bc \
		"${DISTDIR}"/grb_rec_120514_120520.bc \
		"${DISTDIR}"/grb_rec_120521_120527.bc \
		"${DISTDIR}"/grb_rec_120528_120603.bc \
		"${DISTDIR}"/grb_rec_120604_120610.bc \
		"${DISTDIR}"/grb_rec_120611_120617.bc \
		"${DISTDIR}"/grb_rec_120618_120624.bc \
		"${DISTDIR}"/grb_rec_120625_120701.bc \
		"${DISTDIR}"/grb_rec_120702_120708.bc \
		"${DISTDIR}"/grb_rec_120709_120715.bc \
		"${DISTDIR}"/grb_rec_120716_120722.bc \
		"${DISTDIR}"/grb_rec_120723_120729.bc \
		"${DISTDIR}"/grb_rec_120730_120805.bc \
		"${DISTDIR}"/grb_rec_120806_120812.bc \
		"${DISTDIR}"/grb_rec_120813_120819.bc \
		"${DISTDIR}"/grb_rec_120820_120826.bc \
		"${DISTDIR}"/grb_rec_120827_120902.bc \
		"${DISTDIR}"/grb_rec_120903_120909.bc \
		"${DISTDIR}"/grb_rec_120910_120916.bc \
		"${DISTDIR}"/grb_rec_120917_120923.bc \
		"${DISTDIR}"/grb_rec_120924_120930.bc \
		"${DISTDIR}"/grb_rec_121001_121007.bc \
		"${DISTDIR}"/grb_rec_121008_121014.bc \
		"${DISTDIR}"/grb_rec_121015_121021.bc \
		"${DISTDIR}"/grb_rec_121022_121028.bc \
		"${DISTDIR}"/grb_rec_121029_121104.bc \
		"${DISTDIR}"/grb_rec_121105_121111.bc \
		"${DISTDIR}"/grb_rec_121112_121118.bc \
		"${DISTDIR}"/grb_rec_121119_121125.bc \
		"${DISTDIR}"/grb_rec_121126_121202.bc \
		"${DISTDIR}"/grb_rec_121203_121209.bc \
		"${DISTDIR}"/grb_rec_121210_121216.bc \
		"${DISTDIR}"/grb_rec_121217_121217.bc \
		"${DISTDIR}"/grail_v03.tm
}
