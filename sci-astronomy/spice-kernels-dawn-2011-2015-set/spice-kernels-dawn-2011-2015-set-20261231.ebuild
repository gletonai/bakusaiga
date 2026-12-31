# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Dawn Vesta and Ceres encounter windows 2011-2015"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/Dawn_ephem_2018.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/Dawn_ephem_2018.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/L2H2_d016_HAMO2_O5.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/L2H2_d016_HAMO2_O5.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_110924-111025_100526_isb_hamo.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_110924-111025_100526_isb_hamo.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_grv_110723_120725_221108_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_grv_150204_150424_171219_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110416-110723_110602_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110416-110723_110602_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110416-110723_110608_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110416-110723_110608_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110510-110723_110614_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110510-110723_110614_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110510-110723_110621_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110510-110723_110621_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110510-110723_110628_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110510-110723_110628_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110601-110807_110706_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110601-110807_110706_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110601-110822_110713_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110601-110822_110713_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110601-110822_110717_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110601-110822_110717_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110614-110807_110704_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110614-110807_110704_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110614-110822_110719_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110614-110822_110719_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110614-110822_110721_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110614-110822_110721_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110627-110921_110801_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110627-110921_110801_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110627-110921_110803_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110627-110921_110803_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110713-110925_110808_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110713-110925_110808_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110802-110921_110816_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110802-110921_110816_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110802-110921_110824_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110802-110921_110824_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110802-110921_110902_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_110802-110921_110902_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150228_150105_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150228_150105_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150228_150112_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150228_150112_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150430_150126_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150430_150126_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150430_150202_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150430_150202_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150430_150209_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141202-150430_150209_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141226-150430_150217_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_141226-150430_150217_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150528_150408_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150528_150408_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150318_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150318_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150325_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150325_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150331_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150331_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150406_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150406_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150413_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150125-150531_150413_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150219-150531_150415_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150219-150531_150415_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150219-150531_150423_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ql_150219-150531_150423_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_110416-110802_110913_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_110416-110802_110913_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_110802-110831_110922_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_110802-110831_110922_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_120913-131030_150308_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_120913-131030_150308_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_120913-141230_150306_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_120913-141230_150306_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_131030-141230_150308_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_131030-141230_150308_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_141230-150509_150603_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_rec_141230-150509_150603_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref110810-110830_110124_ort8.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref110810-110830_110124_ort8.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_070926-150201_070829.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_070926-150201_070829.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_080220-150201_080125_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_080220-150201_080125_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110214-110806_110203_isb2_approach.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110214-110806_110203_isb2_approach.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110416-110723_110602_dl003_eu7.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110416-110723_110602_dl003_eu7.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110419-110808_110326_da001_BGonly_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110419-110808_110326_da001_BGonly_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110422-110827_100126_isb_approach.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110422-110827_100126_isb_approach.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110422-150201_100602_isb_vesta.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110422-150201_100602_isb_vesta.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110502-110808_110418_da001_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110502-110808_110418_da001_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110502-110808_110418_da002_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110502-110808_110418_da002_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110502-110808_110426_da003_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110502-110808_110426_da003_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110510-110723_110628_dl004_eu12.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110510-110723_110628_dl004_eu12.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110531-110808_110520_da002_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110531-110808_110520_da002_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110531-110808_110520_da004_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110531-110808_110520_da004_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110531-110808_110601_da003_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110531-110808_110601_da003_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110626-110713_110628_dl004_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110626-110713_110628_dl004_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110627-110921_110803_survey_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110627-110921_110803_survey_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110628-110713_110622_dl004_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110628-110713_110622_dl004_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110628-110808_110622_da005_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110628-110808_110622_da005_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110630-110808_110628_da003_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110630-110808_110628_da003_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110713-110728_110707_dl005_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110713-110728_110707_dl005_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110713-110808_110707_da004_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110713-110808_110707_da004_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110713-110831_110711_SurveyEnd.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110713-110831_110711_SurveyEnd.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110724-110808_110722_dl006_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110724-110808_110722_dl006_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110728-110808_110722_da005_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110728-110808_110722_da005_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110728-110808_110722_dl006_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110728-110808_110722_dl006_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110728-110925_110722_survey_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110728-110925_110722_survey_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110805-110830_100706_ort6-0.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110805-110830_100706_ort6-0.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110805-110830_100709_ort6-1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110805-110830_100709_ort6-1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110805-110830_100713_ort6-2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110805-110830_100713_ort6-2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110806-110826_110203_isb2_survey.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110806-110826_110203_isb2_survey.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110810-110827_100324_isb_survey.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110810-110827_100324_isb_survey.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110827-110824_100324_isb_Survey2HAMO.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110827-110824_100324_isb_Survey2HAMO.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110902-110909_110708_da009_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110902-110909_110708_da009_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110902-110909_110708_dl008_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110902-110909_110708_dl008_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110922-111027_110203_isb2_hamo.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110922-111027_110203_isb2_hamo.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110924-111025_100526_isb_hamo.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_110924-111025_100526_isb_hamo.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_111025-111203_100601_isb_hamo2lamo.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_111025-111203_100601_isb_hamo2lamo.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_111114-111214_101012_ort7_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_111114-111214_101012_ort7_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_111203-120408_100601_isb_lamo.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_111203-120408_100601_isb_lamo.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_120408-120520_110601_isb_lamo2hamo2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_120408-120520_110601_isb_lamo2hamo2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_120520-120609_100601_isb_hamo2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_120520-120609_100601_isb_hamo2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_120609-150201_100601_isb_departure.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_120609-150201_100601_isb_departure.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_120803-150326_120313_RC4.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_120803-150326_120313_RC4.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_121001-150708_120911_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_121001-150708_120911_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_141111-150422_141022_da220_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_141111-150422_141022_da220_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_141221-150615_130619_CSA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_141221-150615_130619_CSA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_141221-150615_CSA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_141221-150615_CSA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150101-150630_130412_Approach_RC3_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150101-150630_130412_Approach_RC3_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150116-150511_131029_isb_approach_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150116-150511_131029_isb_approach_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150126-150325_150119_dl221_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150126-150325_150119_dl221_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150225-150324_141219_da222_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150225-150324_141219_da222_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150225-150324_150126_da222_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150225-150324_150126_da222_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150226-150324_150123_da222_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150226-150324_150123_da222_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150226-150520_150221_dl222_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150226-150520_150221_dl222_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150324-150410_150225_da223_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150324-150410_150225_da223_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150324-150410_150225_dl222_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150324-150410_150225_dl222_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150325-150410_150126_da223_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150325-150410_150126_da223_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150325-150423_150318_dl223_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150325-150423_150318_dl223_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150412-150511_140106_isb_RC3_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150412-150511_140106_isb_RC3_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150412-150511_140730_ort_RC3_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150412-150511_140730_ort_RC3_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150416-150619_140206_isb_R2S_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150416-150619_140206_isb_R2S_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150423-150528_150304_RC3_prebuild_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150423-150528_150304_RC3_prebuild_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150423-150704_150317_DA400_prebuild_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150423-150704_150317_DA400_prebuild_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150514-150612_130417_RC3_Survey_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150514-150612_130417_RC3_Survey_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150514-150708_130920_Survey_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150514-150708_130920_Survey_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150525-150619_140206_isb_Survey_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150525-150619_140206_isb_Survey_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150612_150709_130417_Survey_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150612_150709_130417_Survey_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150617-151005_140404_isb_CTH_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150617-151005_140404_isb_CTH_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150706-150822_130502_Survey_HAMO.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150706-150822_130502_Survey_HAMO.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150706-150829_130506_Survey_HAMO_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150706-150829_130506_Survey_HAMO_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150708-151014_130927_S2H_HAMO_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150708-151014_130927_S2H_HAMO_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150729-151005_140404_isb_CSH_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150729-151005_140404_isb_CSH_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150822-151021_130502_HAMO.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150822-151021_130502_HAMO.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150829-151117_130506_HAMO_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_150829-151117_130506_HAMO_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_151001-160603_140528_isb_CTL_CSL_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_151001-160603_140528_isb_CTL_CSL_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_151003-160603_140611_isb_CTL_CSL_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_151003-160603_140611_isb_CTL_CSL_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_151024-160331_131004_H2L_LAMO_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_151024-160331_131004_H2L_LAMO_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_160123_160810_130528_LAMO.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_160123_160810_130528_LAMO.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_160124_160811_130510_LAMO.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_160124_160811_130510_LAMO.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_DA029_DA030_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_DA029_DA030_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_pre-da001_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ref_pre-da001_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_seq_100102-111019_090701_v1_vst1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_seq_100102-111019_090701_v1_vst1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ssd_110713_120725_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_ssd_110713_120725_v01.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_struct_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/dawn_struct_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/de405s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/de432.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/optg_vesta_survey_prebuild.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/optg_vesta_survey_prebuild.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/survey_041713.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/survey_041713.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/test_spk.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/test_spk.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/traj_for_Carol_n_Steve.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/traj_for_Carol_n_Steve.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/ho_m20km.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/ho_m20km.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/ho_p20km.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/ho_p20km.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/ho_ref.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/ho_ref.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/test.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/test.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/test1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/spk/zzarchive/test1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_PSCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_PSCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_PSCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_PSCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_PSCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00045.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00046.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00047.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00048.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00049.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00050.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00054.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00055.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00056.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00057.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00058.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00059.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00060.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00061.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00062.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00063.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00064.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00065.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00066.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00067.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00068.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00069.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00070.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00072.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00073.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00074.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00075.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00076.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00077.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00078.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00079.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00080.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00081.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00082.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00083.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00085.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00086.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00087.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00088.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00089.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00090.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/DAWN_203_SCLKSCET.00091.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/stdout.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/zzarchive/DAWN_203_SCLKSCET_EX.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/sclk/zzarchive/DAWN_203_SCLKSCET_EX.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_ceres_dlr170713_v1.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_ceres_grv171219_v1.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_ceres_v00.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_ceres_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_ceres_v02.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_ceres_v03.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_ceres_v04.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_ceres_v05.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_ceres_v06.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_vesta_grv221108_v1.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_vesta_v00.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_vesta_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_vesta_v02.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_vesta_v03.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/pck/dawn_vesta_v04.tpc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_fc_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_fc_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_fc_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_fc_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_fc_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_grand_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_struct_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_vir_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_vir_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_vir_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ik/dawn_vir_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_ceres_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v05.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v08.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v11.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v12.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v13.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v14.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v15.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_v16.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/fk/dawn_vesta_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_fc2_110723_120725_grv221108_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_fc_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_fc_v3.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_hybrid_testing.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_ql_150223_150301.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_ql_150302_150308.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_110704_110710.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_110711_110717.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_110718_110724.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_110725_110731.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_110801_110807.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_150223_150301.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_150302_150308.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_150309_150315.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_150316_150322.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_0802201100_0802201740.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_0810220800_0810262000.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_0902140800_0902151800.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_0908052330_0908101645.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_0908132054_0908170250.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_1003181850_1003222045.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_1003290322_1003300045.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_1003310825_1004021600.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_1005290921_1006012100.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_1006032040_1006072100.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_1006110025_1006120638.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3_ert_1008241932_1008290630.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3temp2_ert_1104061705_1104071630.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sa_fstb3temp2_ert_1104270235_1104271309.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_110704_110710.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_110711_110717.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_110718_110724.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_110725_110731.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_110801_110807.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_150223_150301.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_150302_150308.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_150309_150315.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_150316_150322.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_0802201100_0802201740.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_0810220800_0810262000.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_0902140800_0902151800.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_0908052330_0908101645.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_0908132054_0908170250.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_1003181850_1003222045.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_1003290322_1003300045.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_1003310825_1004021600.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_1005290921_1006012100.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_1006032040_1006072100.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_1006110025_1006120638.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3_ert_1008241932_1008290630.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3temp2_ert_1104061705_1104071630.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_fstb3temp2_ert_1104270235_1104271309.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_H2toCeres_126.tvf.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_ISB_REBUILD_da300c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_ISB_da300c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_ISB_rebuild_da300c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_ORT_da300.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da001b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da001b.98.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da001c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da001c.00.v2.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da002b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da002c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da002c.eu7.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da002c.eu7.r2.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da003b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da003b_slewth_r2.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da003c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da003d.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da004b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da004c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da004c.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da004c.eu19.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da004c.eu19_r2.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da005b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da005c.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da005c.01.r1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da006d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da007d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da008d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da009a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da009a.00.pass1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da009a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da009b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da009b.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da009b.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da009b.05.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da009c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da010d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da011d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da011d.eu_cycle3.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da012d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da012d.euCycle5.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da013c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da013c.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da013c.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da013c.04.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da013c.05.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da014b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da014b.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da014b.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da014b.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da014c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da014c.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da015b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da015c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da015c.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da016b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da016c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da017b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da017b.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da018b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da018c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da018c.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da018c_eu1.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da018c_eu2.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da019b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da019c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da019c.eu2.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da019c.noOmm.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da020a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da020b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da021a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da021b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da021b.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da022a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da022b.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da022b.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da022b.eu1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da022b.eu2.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da023a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da023b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da024a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da024b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da024b.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da024b.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da024b.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da024b.eu1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da024b.eu2.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da025a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da025b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da025c.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da025c.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da025c.04.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da025c.05.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da025c.06.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da025c.07.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da026a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da026a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da026a.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da026a.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da026a.04.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da027a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da027b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da028a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da028b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da028b.00.eu.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da029a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da029b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da030a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da030b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da030b.00.r1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da031_recovery.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da031a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da031a.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da031a.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da031a.03.wRunout.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da032a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da032c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da032c.00.revised.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da032d.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da200b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da201b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da202b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da203b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da220b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da220b.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da221b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da221b.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da222b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da222b.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da222b.test.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da223b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da223c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da223c.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da300b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da300e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da300g.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da400b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da400d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da400d.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da400d.05.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da500b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da500d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da500e.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da501b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da501d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da501e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da502b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da502e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da502f.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da503b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da503d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da503e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da600b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da600c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da600c.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da600d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da600d.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da600d.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da600d.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da601b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da601c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da601d.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da700b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da700d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da700d.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da701b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da701d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da701f.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da702b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da702d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da702f.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da703b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da703d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da703e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da704b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da704d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da704e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da705b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da705d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da705e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da800b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da800c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da800d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da800d.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da800d.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da800d.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da801b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da801g.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da801h.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da801h.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da801h.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da801h.06.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da900b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da900d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da900e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da900e.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da900e.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da901b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da901d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da902b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da902e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da903b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da903e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da903f.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da903f.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da903f.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da905b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da905c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da905c.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da906b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da906c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da907b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da907c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da907c.04.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da908c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da908c.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da909c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da909d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da910b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da910d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da911b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da911b.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da911b_v2.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da921a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da921b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da921d.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da921d.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da921d.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da921d.05.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da921d.06.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da922b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da922c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da922d.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da922d.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da923b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da923c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da923e.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da924a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da924b.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da924b.04.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da925a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da926b.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da927c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da927d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da927d.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da928b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da928b.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da928b.06.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da929b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da929b.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da930c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da930c.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da930c.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da930c.30.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da931a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da932a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da933a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da934a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da934a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da935a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da935a.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da936a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da937a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da938a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da939a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da940a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da940a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da940a.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da940a.04.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da940a.05.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da941b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da941c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da941c.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da941c.04.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da941c.06.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da942a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da942b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da942b.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da942d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da942d.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da942d.03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da943b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da943c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da944b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da944c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da945c.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da946b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da946b_da947b.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da947b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da950a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da_hamo.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_da_survey.02.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc041a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc048a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc048runout.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc049a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc049b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc049b.extend.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc050a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc051a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc052a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc052a.00.r2.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc053a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc053b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc054a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc055a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc056a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc057a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc058a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc059b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc060a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc061b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc062b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc063a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc064a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc064a_rev2.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc065a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc066a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc067a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc068b.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc069a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc070a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc071a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc072a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc073a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc074a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc075a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc076a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc076b.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc077a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc078a.00.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_dc078a.04.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_mrg_vsh_daHAMO.r99.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_mrg_vss_daSurvey.r97.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_sc_pred_mrg_vtc_da032.r03.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_soa_dc023_MGA_r2.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_072901530_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_073451800_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_080990200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_090481730_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_091481830_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_093371200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_101160000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_102021230_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_110741220_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_111300230_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_111591755_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_111651000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_111810000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_111861655_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_111870530_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_111890530_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112012200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112042200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112051200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112060300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112180300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112250000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112270400_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112301600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112322300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112351750_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112391000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112410600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112421900_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112620930_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112631400_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112681800_1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112782200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112790200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112840600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112841200_1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112861300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112871330_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112890800_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112941600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_112991600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120070000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120210000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120280000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120350000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120420000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120490000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120560000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120630000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120670000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120740000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120840000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120910000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_120980000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121050000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121120000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121190000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121671000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121721500_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121760400_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121810700_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121860750_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121911345_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_121961600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_122011630_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_122382000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_123522100_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_131691203_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_131701310_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_133200000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_141740934_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_150131620_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_150251830_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_150350230_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_150430830_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_150501100_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_150561510_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_150601930_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_150602030_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151000410_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151050300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151150200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151201600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151232300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151251600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151270800_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151361310_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151362030_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151421750_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151561230_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151591530_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151621715_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151652120_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151682300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151720310_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151750330_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_151800000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152300000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152410600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152410600_1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152520200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152630300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152630300_1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152740400_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152740400_1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152850530_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_152850530_1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_153500000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_153521700_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_160101500_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_160331400_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_160561500_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_160791500_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_161021000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_161021000_1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_161251000_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_161251000_1.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_161481730_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_161711500_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_161951500_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_161991600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_162031300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_162071530_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_162121430_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_162230900_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_162840145_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_162980300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_170271100_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_170420730_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_171192200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181352200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181371100_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181401245_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181431515_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181461900_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181492100_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181600800_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181621500_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181642200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181680800_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181701400_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181732300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181760630_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181830245_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181920600_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_181961700_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_182031200_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_182100800_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_182170300_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_182232100_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_182301700_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_182371230_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_182440730_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_182720100_0.bc
	https://naif.jpl.nasa.gov/pub/naif/DAWN/kernels/ck/dawn_vir_zero.bc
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
		"${DISTDIR}"/Dawn_ephem_2018.bsp \
		"${DISTDIR}"/Dawn_ephem_2018.bsp.lbl \
		"${DISTDIR}"/L2H2_d016_HAMO2_O5.bsp \
		"${DISTDIR}"/L2H2_d016_HAMO2_O5.bsp.lbl \
		"${DISTDIR}"/dawn_110924-111025_100526_isb_hamo.bsp \
		"${DISTDIR}"/dawn_110924-111025_100526_isb_hamo.bsp.lbl \
		"${DISTDIR}"/dawn_grv_110723_120725_221108_v1.bsp \
		"${DISTDIR}"/dawn_grv_150204_150424_171219_v1.bsp \
		"${DISTDIR}"/dawn_ql_110416-110723_110602_v1.bsp \
		"${DISTDIR}"/dawn_ql_110416-110723_110602_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110416-110723_110608_v1.bsp \
		"${DISTDIR}"/dawn_ql_110416-110723_110608_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110510-110723_110614_v1.bsp \
		"${DISTDIR}"/dawn_ql_110510-110723_110614_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110510-110723_110621_v1.bsp \
		"${DISTDIR}"/dawn_ql_110510-110723_110621_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110510-110723_110628_v2.bsp \
		"${DISTDIR}"/dawn_ql_110510-110723_110628_v2.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110601-110807_110706_v1.bsp \
		"${DISTDIR}"/dawn_ql_110601-110807_110706_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110601-110822_110713_v1.bsp \
		"${DISTDIR}"/dawn_ql_110601-110822_110713_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110601-110822_110717_v1.bsp \
		"${DISTDIR}"/dawn_ql_110601-110822_110717_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110614-110807_110704_v1.bsp \
		"${DISTDIR}"/dawn_ql_110614-110807_110704_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110614-110822_110719_v1.bsp \
		"${DISTDIR}"/dawn_ql_110614-110822_110719_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110614-110822_110721_v1.bsp \
		"${DISTDIR}"/dawn_ql_110614-110822_110721_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110627-110921_110801_v1.bsp \
		"${DISTDIR}"/dawn_ql_110627-110921_110801_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110627-110921_110803_v1.bsp \
		"${DISTDIR}"/dawn_ql_110627-110921_110803_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110713-110925_110808_v1.bsp \
		"${DISTDIR}"/dawn_ql_110713-110925_110808_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110802-110921_110816_v1.bsp \
		"${DISTDIR}"/dawn_ql_110802-110921_110816_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110802-110921_110824_v1.bsp \
		"${DISTDIR}"/dawn_ql_110802-110921_110824_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_110802-110921_110902_v1.bsp \
		"${DISTDIR}"/dawn_ql_110802-110921_110902_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_141202-150228_150105_v1.bsp \
		"${DISTDIR}"/dawn_ql_141202-150228_150105_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_141202-150228_150112_v2.bsp \
		"${DISTDIR}"/dawn_ql_141202-150228_150112_v2.bsp.lbl \
		"${DISTDIR}"/dawn_ql_141202-150430_150126_v1.bsp \
		"${DISTDIR}"/dawn_ql_141202-150430_150126_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_141202-150430_150202_v1.bsp \
		"${DISTDIR}"/dawn_ql_141202-150430_150202_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_141202-150430_150209_v2.bsp \
		"${DISTDIR}"/dawn_ql_141202-150430_150209_v2.bsp.lbl \
		"${DISTDIR}"/dawn_ql_141226-150430_150217_v1.bsp \
		"${DISTDIR}"/dawn_ql_141226-150430_150217_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_150125-150528_150408_v1.bsp \
		"${DISTDIR}"/dawn_ql_150125-150528_150408_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_150125-150531_150318_v1.bsp \
		"${DISTDIR}"/dawn_ql_150125-150531_150318_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_150125-150531_150325_v1.bsp \
		"${DISTDIR}"/dawn_ql_150125-150531_150325_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_150125-150531_150331_v1.bsp \
		"${DISTDIR}"/dawn_ql_150125-150531_150331_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_150125-150531_150406_v1.bsp \
		"${DISTDIR}"/dawn_ql_150125-150531_150406_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_150125-150531_150413_v1.bsp \
		"${DISTDIR}"/dawn_ql_150125-150531_150413_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_150219-150531_150415_v1.bsp \
		"${DISTDIR}"/dawn_ql_150219-150531_150415_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ql_150219-150531_150423_v1.bsp \
		"${DISTDIR}"/dawn_ql_150219-150531_150423_v1.bsp.lbl \
		"${DISTDIR}"/dawn_rec_110416-110802_110913_v1.bsp \
		"${DISTDIR}"/dawn_rec_110416-110802_110913_v1.bsp.lbl \
		"${DISTDIR}"/dawn_rec_110802-110831_110922_v1.bsp \
		"${DISTDIR}"/dawn_rec_110802-110831_110922_v1.bsp.lbl \
		"${DISTDIR}"/dawn_rec_120913-131030_150308_v1.bsp \
		"${DISTDIR}"/dawn_rec_120913-131030_150308_v1.bsp.lbl \
		"${DISTDIR}"/dawn_rec_120913-141230_150306_v1.bsp \
		"${DISTDIR}"/dawn_rec_120913-141230_150306_v1.bsp.lbl \
		"${DISTDIR}"/dawn_rec_131030-141230_150308_v1.bsp \
		"${DISTDIR}"/dawn_rec_131030-141230_150308_v1.bsp.lbl \
		"${DISTDIR}"/dawn_rec_141230-150509_150603_v1.bsp \
		"${DISTDIR}"/dawn_rec_141230-150509_150603_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref110810-110830_110124_ort8.bsp \
		"${DISTDIR}"/dawn_ref110810-110830_110124_ort8.bsp.lbl \
		"${DISTDIR}"/dawn_ref_070926-150201_070829.bsp \
		"${DISTDIR}"/dawn_ref_070926-150201_070829.bsp.lbl \
		"${DISTDIR}"/dawn_ref_080220-150201_080125_v1.bsp \
		"${DISTDIR}"/dawn_ref_080220-150201_080125_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110214-110806_110203_isb2_approach.bsp \
		"${DISTDIR}"/dawn_ref_110214-110806_110203_isb2_approach.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110416-110723_110602_dl003_eu7.bsp \
		"${DISTDIR}"/dawn_ref_110416-110723_110602_dl003_eu7.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110419-110808_110326_da001_BGonly_v1.bsp \
		"${DISTDIR}"/dawn_ref_110419-110808_110326_da001_BGonly_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110422-110827_100126_isb_approach.bsp \
		"${DISTDIR}"/dawn_ref_110422-110827_100126_isb_approach.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110422-150201_100602_isb_vesta.bsp \
		"${DISTDIR}"/dawn_ref_110422-150201_100602_isb_vesta.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110502-110808_110418_da001_v2.bsp \
		"${DISTDIR}"/dawn_ref_110502-110808_110418_da001_v2.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110502-110808_110418_da002_v2.bsp \
		"${DISTDIR}"/dawn_ref_110502-110808_110418_da002_v2.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110502-110808_110426_da003_v1.bsp \
		"${DISTDIR}"/dawn_ref_110502-110808_110426_da003_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110510-110723_110628_dl004_eu12.bsp \
		"${DISTDIR}"/dawn_ref_110510-110723_110628_dl004_eu12.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110531-110808_110520_da002_v1.bsp \
		"${DISTDIR}"/dawn_ref_110531-110808_110520_da002_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110531-110808_110520_da004_v1.bsp \
		"${DISTDIR}"/dawn_ref_110531-110808_110520_da004_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110531-110808_110601_da003_v1.bsp \
		"${DISTDIR}"/dawn_ref_110531-110808_110601_da003_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110626-110713_110628_dl004_v1.bsp \
		"${DISTDIR}"/dawn_ref_110626-110713_110628_dl004_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110627-110921_110803_survey_v1.bsp \
		"${DISTDIR}"/dawn_ref_110627-110921_110803_survey_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110628-110713_110622_dl004_v1.bsp \
		"${DISTDIR}"/dawn_ref_110628-110713_110622_dl004_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110628-110808_110622_da005_v1.bsp \
		"${DISTDIR}"/dawn_ref_110628-110808_110622_da005_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110630-110808_110628_da003_v1.bsp \
		"${DISTDIR}"/dawn_ref_110630-110808_110628_da003_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110713-110728_110707_dl005_v1.bsp \
		"${DISTDIR}"/dawn_ref_110713-110728_110707_dl005_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110713-110808_110707_da004_v1.bsp \
		"${DISTDIR}"/dawn_ref_110713-110808_110707_da004_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110713-110831_110711_SurveyEnd.bsp \
		"${DISTDIR}"/dawn_ref_110713-110831_110711_SurveyEnd.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110724-110808_110722_dl006_v1.bsp \
		"${DISTDIR}"/dawn_ref_110724-110808_110722_dl006_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110728-110808_110722_da005_v1.bsp \
		"${DISTDIR}"/dawn_ref_110728-110808_110722_da005_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110728-110808_110722_dl006_v1.bsp \
		"${DISTDIR}"/dawn_ref_110728-110808_110722_dl006_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110728-110925_110722_survey_v1.bsp \
		"${DISTDIR}"/dawn_ref_110728-110925_110722_survey_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110805-110830_100706_ort6-0.bsp \
		"${DISTDIR}"/dawn_ref_110805-110830_100706_ort6-0.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110805-110830_100709_ort6-1.bsp \
		"${DISTDIR}"/dawn_ref_110805-110830_100709_ort6-1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110805-110830_100713_ort6-2.bsp \
		"${DISTDIR}"/dawn_ref_110805-110830_100713_ort6-2.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110806-110826_110203_isb2_survey.bsp \
		"${DISTDIR}"/dawn_ref_110806-110826_110203_isb2_survey.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110810-110827_100324_isb_survey.bsp \
		"${DISTDIR}"/dawn_ref_110810-110827_100324_isb_survey.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110827-110824_100324_isb_Survey2HAMO.bsp \
		"${DISTDIR}"/dawn_ref_110827-110824_100324_isb_Survey2HAMO.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110902-110909_110708_da009_v1.bsp \
		"${DISTDIR}"/dawn_ref_110902-110909_110708_da009_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110902-110909_110708_dl008_v1.bsp \
		"${DISTDIR}"/dawn_ref_110902-110909_110708_dl008_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110922-111027_110203_isb2_hamo.bsp \
		"${DISTDIR}"/dawn_ref_110922-111027_110203_isb2_hamo.bsp.lbl \
		"${DISTDIR}"/dawn_ref_110924-111025_100526_isb_hamo.bsp \
		"${DISTDIR}"/dawn_ref_110924-111025_100526_isb_hamo.bsp.lbl \
		"${DISTDIR}"/dawn_ref_111025-111203_100601_isb_hamo2lamo.bsp \
		"${DISTDIR}"/dawn_ref_111025-111203_100601_isb_hamo2lamo.bsp.lbl \
		"${DISTDIR}"/dawn_ref_111114-111214_101012_ort7_v1.bsp \
		"${DISTDIR}"/dawn_ref_111114-111214_101012_ort7_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_111203-120408_100601_isb_lamo.bsp \
		"${DISTDIR}"/dawn_ref_111203-120408_100601_isb_lamo.bsp.lbl \
		"${DISTDIR}"/dawn_ref_120408-120520_110601_isb_lamo2hamo2.bsp \
		"${DISTDIR}"/dawn_ref_120408-120520_110601_isb_lamo2hamo2.bsp.lbl \
		"${DISTDIR}"/dawn_ref_120520-120609_100601_isb_hamo2.bsp \
		"${DISTDIR}"/dawn_ref_120520-120609_100601_isb_hamo2.bsp.lbl \
		"${DISTDIR}"/dawn_ref_120609-150201_100601_isb_departure.bsp \
		"${DISTDIR}"/dawn_ref_120609-150201_100601_isb_departure.bsp.lbl \
		"${DISTDIR}"/dawn_ref_120803-150326_120313_RC4.bsp \
		"${DISTDIR}"/dawn_ref_120803-150326_120313_RC4.bsp.lbl \
		"${DISTDIR}"/dawn_ref_121001-150708_120911_v1.bsp \
		"${DISTDIR}"/dawn_ref_121001-150708_120911_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_141111-150422_141022_da220_v1.bsp \
		"${DISTDIR}"/dawn_ref_141111-150422_141022_da220_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_141221-150615_130619_CSA_v1.bsp \
		"${DISTDIR}"/dawn_ref_141221-150615_130619_CSA_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_141221-150615_CSA_v1.bsp \
		"${DISTDIR}"/dawn_ref_141221-150615_CSA_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150101-150630_130412_Approach_RC3_v1.bsp \
		"${DISTDIR}"/dawn_ref_150101-150630_130412_Approach_RC3_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150116-150511_131029_isb_approach_v1.bsp \
		"${DISTDIR}"/dawn_ref_150116-150511_131029_isb_approach_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150126-150325_150119_dl221_v1.bsp \
		"${DISTDIR}"/dawn_ref_150126-150325_150119_dl221_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150225-150324_141219_da222_v1.bsp \
		"${DISTDIR}"/dawn_ref_150225-150324_141219_da222_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150225-150324_150126_da222_v1.bsp \
		"${DISTDIR}"/dawn_ref_150225-150324_150126_da222_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150226-150324_150123_da222_v1.bsp \
		"${DISTDIR}"/dawn_ref_150226-150324_150123_da222_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150226-150520_150221_dl222_v1.bsp \
		"${DISTDIR}"/dawn_ref_150226-150520_150221_dl222_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150324-150410_150225_da223_v1.bsp \
		"${DISTDIR}"/dawn_ref_150324-150410_150225_da223_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150324-150410_150225_dl222_v1.bsp \
		"${DISTDIR}"/dawn_ref_150324-150410_150225_dl222_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150325-150410_150126_da223_v1.bsp \
		"${DISTDIR}"/dawn_ref_150325-150410_150126_da223_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150325-150423_150318_dl223_v1.bsp \
		"${DISTDIR}"/dawn_ref_150325-150423_150318_dl223_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150412-150511_140106_isb_RC3_v1.bsp \
		"${DISTDIR}"/dawn_ref_150412-150511_140106_isb_RC3_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150412-150511_140730_ort_RC3_v1.bsp \
		"${DISTDIR}"/dawn_ref_150412-150511_140730_ort_RC3_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150416-150619_140206_isb_R2S_v1.bsp \
		"${DISTDIR}"/dawn_ref_150416-150619_140206_isb_R2S_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150423-150528_150304_RC3_prebuild_v1.bsp \
		"${DISTDIR}"/dawn_ref_150423-150528_150304_RC3_prebuild_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150423-150704_150317_DA400_prebuild_v1.bsp \
		"${DISTDIR}"/dawn_ref_150423-150704_150317_DA400_prebuild_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150514-150612_130417_RC3_Survey_v1.bsp \
		"${DISTDIR}"/dawn_ref_150514-150612_130417_RC3_Survey_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150514-150708_130920_Survey_v1.bsp \
		"${DISTDIR}"/dawn_ref_150514-150708_130920_Survey_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150525-150619_140206_isb_Survey_v1.bsp \
		"${DISTDIR}"/dawn_ref_150525-150619_140206_isb_Survey_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150612_150709_130417_Survey_v1.bsp \
		"${DISTDIR}"/dawn_ref_150612_150709_130417_Survey_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150617-151005_140404_isb_CTH_v1.bsp \
		"${DISTDIR}"/dawn_ref_150617-151005_140404_isb_CTH_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150706-150822_130502_Survey_HAMO.bsp \
		"${DISTDIR}"/dawn_ref_150706-150822_130502_Survey_HAMO.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150706-150829_130506_Survey_HAMO_v2.bsp \
		"${DISTDIR}"/dawn_ref_150706-150829_130506_Survey_HAMO_v2.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150708-151014_130927_S2H_HAMO_v1.bsp \
		"${DISTDIR}"/dawn_ref_150708-151014_130927_S2H_HAMO_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150729-151005_140404_isb_CSH_v1.bsp \
		"${DISTDIR}"/dawn_ref_150729-151005_140404_isb_CSH_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150822-151021_130502_HAMO.bsp \
		"${DISTDIR}"/dawn_ref_150822-151021_130502_HAMO.bsp.lbl \
		"${DISTDIR}"/dawn_ref_150829-151117_130506_HAMO_v2.bsp \
		"${DISTDIR}"/dawn_ref_150829-151117_130506_HAMO_v2.bsp.lbl \
		"${DISTDIR}"/dawn_ref_151001-160603_140528_isb_CTL_CSL_v1.bsp \
		"${DISTDIR}"/dawn_ref_151001-160603_140528_isb_CTL_CSL_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_151003-160603_140611_isb_CTL_CSL_v2.bsp \
		"${DISTDIR}"/dawn_ref_151003-160603_140611_isb_CTL_CSL_v2.bsp.lbl \
		"${DISTDIR}"/dawn_ref_151024-160331_131004_H2L_LAMO_v1.bsp \
		"${DISTDIR}"/dawn_ref_151024-160331_131004_H2L_LAMO_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_160123_160810_130528_LAMO.bsp \
		"${DISTDIR}"/dawn_ref_160123_160810_130528_LAMO.bsp.lbl \
		"${DISTDIR}"/dawn_ref_160124_160811_130510_LAMO.bsp \
		"${DISTDIR}"/dawn_ref_160124_160811_130510_LAMO.bsp.lbl \
		"${DISTDIR}"/dawn_ref_DA029_DA030_v1.bsp \
		"${DISTDIR}"/dawn_ref_DA029_DA030_v1.bsp.lbl \
		"${DISTDIR}"/dawn_ref_pre-da001_v1.bsp \
		"${DISTDIR}"/dawn_ref_pre-da001_v1.bsp.lbl \
		"${DISTDIR}"/dawn_seq_100102-111019_090701_v1_vst1.bsp \
		"${DISTDIR}"/dawn_seq_100102-111019_090701_v1_vst1.bsp.lbl \
		"${DISTDIR}"/dawn_ssd_110713_120725_v01.bsp \
		"${DISTDIR}"/dawn_ssd_110713_120725_v01.bsp.lbl \
		"${DISTDIR}"/dawn_struct_v1.bsp \
		"${DISTDIR}"/dawn_struct_v1.bsp.lbl \
		"${DISTDIR}"/de405s.bsp.lbl \
		"${DISTDIR}"/de432.bsp \
		"${DISTDIR}"/optg_vesta_survey_prebuild.bsp \
		"${DISTDIR}"/optg_vesta_survey_prebuild.bsp.lbl \
		"${DISTDIR}"/survey_041713.bsp \
		"${DISTDIR}"/survey_041713.bsp.lbl \
		"${DISTDIR}"/test_spk.bsp \
		"${DISTDIR}"/test_spk.bsp.lbl \
		"${DISTDIR}"/traj_for_Carol_n_Steve.bsp \
		"${DISTDIR}"/traj_for_Carol_n_Steve.bsp.lbl \
		"${DISTDIR}"/ho_m20km.bsp \
		"${DISTDIR}"/ho_m20km.bsp.lbl \
		"${DISTDIR}"/ho_p20km.bsp \
		"${DISTDIR}"/ho_p20km.bsp.lbl \
		"${DISTDIR}"/ho_ref.bsp \
		"${DISTDIR}"/ho_ref.bsp.lbl \
		"${DISTDIR}"/test.bsp \
		"${DISTDIR}"/test.bsp.lbl \
		"${DISTDIR}"/test1.bsp \
		"${DISTDIR}"/test1.bsp.lbl \
		"${DISTDIR}"/DAWN_203_PSCLKSCET.00001.tsc \
		"${DISTDIR}"/DAWN_203_PSCLKSCET.00002.tsc \
		"${DISTDIR}"/DAWN_203_PSCLKSCET.00003.tsc \
		"${DISTDIR}"/DAWN_203_PSCLKSCET.00004.tsc \
		"${DISTDIR}"/DAWN_203_PSCLKSCET.00005.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00001.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00002.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00003.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00005.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00006.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00007.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00008.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00009.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00010.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00011.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00012.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00013.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00014.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00015.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00016.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00017.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00018.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00019.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00020.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00021.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00022.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00023.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00024.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00025.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00026.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00027.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00028.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00029.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00030.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00031.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00032.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00033.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00034.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00035.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00036.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00037.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00038.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00039.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00040.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00041.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00042.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00043.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00044.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00045.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00046.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00047.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00048.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00049.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00050.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00051.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00052.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00053.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00054.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00055.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00056.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00057.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00058.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00059.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00060.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00061.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00062.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00063.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00064.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00065.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00066.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00067.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00068.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00069.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00070.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00071.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00072.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00073.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00074.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00075.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00076.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00077.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00078.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00079.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00080.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00081.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00082.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00083.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00084.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00085.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00086.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00087.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00088.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00089.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00090.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET.00091.tsc \
		"${DISTDIR}"/stdout.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET_EX.00001.tsc \
		"${DISTDIR}"/DAWN_203_SCLKSCET_EX.00002.tsc \
		"${DISTDIR}"/dawn_ceres_dlr170713_v1.tpc \
		"${DISTDIR}"/dawn_ceres_grv171219_v1.tpc \
		"${DISTDIR}"/dawn_ceres_v00.tpc \
		"${DISTDIR}"/dawn_ceres_v01.tpc \
		"${DISTDIR}"/dawn_ceres_v02.tpc \
		"${DISTDIR}"/dawn_ceres_v03.tpc \
		"${DISTDIR}"/dawn_ceres_v04.tpc \
		"${DISTDIR}"/dawn_ceres_v05.tpc \
		"${DISTDIR}"/dawn_ceres_v06.tpc \
		"${DISTDIR}"/dawn_vesta_grv221108_v1.tpc \
		"${DISTDIR}"/dawn_vesta_v00.tpc \
		"${DISTDIR}"/dawn_vesta_v01.tpc \
		"${DISTDIR}"/dawn_vesta_v02.tpc \
		"${DISTDIR}"/dawn_vesta_v03.tpc \
		"${DISTDIR}"/dawn_vesta_v04.tpc \
		"${DISTDIR}"/dawn_fc_v00.ti \
		"${DISTDIR}"/dawn_fc_v01.ti \
		"${DISTDIR}"/dawn_fc_v02.ti \
		"${DISTDIR}"/dawn_fc_v03.ti \
		"${DISTDIR}"/dawn_fc_v10.ti \
		"${DISTDIR}"/dawn_grand_v00.ti \
		"${DISTDIR}"/dawn_struct_v00.ti \
		"${DISTDIR}"/dawn_vir_v00.ti \
		"${DISTDIR}"/dawn_vir_v01.ti \
		"${DISTDIR}"/dawn_vir_v04.ti \
		"${DISTDIR}"/dawn_vir_v05.ti \
		"${DISTDIR}"/dawn_ceres_v00.tf \
		"${DISTDIR}"/dawn_v00.tf \
		"${DISTDIR}"/dawn_v01.tf \
		"${DISTDIR}"/dawn_v02.tf \
		"${DISTDIR}"/dawn_v03.tf \
		"${DISTDIR}"/dawn_v05.tf \
		"${DISTDIR}"/dawn_v08.tf \
		"${DISTDIR}"/dawn_v10.tf \
		"${DISTDIR}"/dawn_v11.tf \
		"${DISTDIR}"/dawn_v12.tf \
		"${DISTDIR}"/dawn_v13.tf \
		"${DISTDIR}"/dawn_v14.tf \
		"${DISTDIR}"/dawn_v15.tf \
		"${DISTDIR}"/dawn_v16.tf \
		"${DISTDIR}"/dawn_vesta_v00.tf \
		"${DISTDIR}"/dawn_fc2_110723_120725_grv221108_v1.bc \
		"${DISTDIR}"/dawn_fc_v1.bc \
		"${DISTDIR}"/dawn_fc_v3.bc \
		"${DISTDIR}"/dawn_hybrid_testing.bc \
		"${DISTDIR}"/dawn_ql_150223_150301.bc \
		"${DISTDIR}"/dawn_ql_150302_150308.bc \
		"${DISTDIR}"/dawn_sa_110704_110710.bc \
		"${DISTDIR}"/dawn_sa_110711_110717.bc \
		"${DISTDIR}"/dawn_sa_110718_110724.bc \
		"${DISTDIR}"/dawn_sa_110725_110731.bc \
		"${DISTDIR}"/dawn_sa_110801_110807.bc \
		"${DISTDIR}"/dawn_sa_150223_150301.bc \
		"${DISTDIR}"/dawn_sa_150302_150308.bc \
		"${DISTDIR}"/dawn_sa_150309_150315.bc \
		"${DISTDIR}"/dawn_sa_150316_150322.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_0802201100_0802201740.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_0810220800_0810262000.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_0902140800_0902151800.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_0908052330_0908101645.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_0908132054_0908170250.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_1003181850_1003222045.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_1003290322_1003300045.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_1003310825_1004021600.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_1005290921_1006012100.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_1006032040_1006072100.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_1006110025_1006120638.bc \
		"${DISTDIR}"/dawn_sa_fstb3_ert_1008241932_1008290630.bc \
		"${DISTDIR}"/dawn_sa_fstb3temp2_ert_1104061705_1104071630.bc \
		"${DISTDIR}"/dawn_sa_fstb3temp2_ert_1104270235_1104271309.bc \
		"${DISTDIR}"/dawn_sc_110704_110710.bc \
		"${DISTDIR}"/dawn_sc_110711_110717.bc \
		"${DISTDIR}"/dawn_sc_110718_110724.bc \
		"${DISTDIR}"/dawn_sc_110725_110731.bc \
		"${DISTDIR}"/dawn_sc_110801_110807.bc \
		"${DISTDIR}"/dawn_sc_150223_150301.bc \
		"${DISTDIR}"/dawn_sc_150302_150308.bc \
		"${DISTDIR}"/dawn_sc_150309_150315.bc \
		"${DISTDIR}"/dawn_sc_150316_150322.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_0802201100_0802201740.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_0810220800_0810262000.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_0902140800_0902151800.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_0908052330_0908101645.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_0908132054_0908170250.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_1003181850_1003222045.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_1003290322_1003300045.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_1003310825_1004021600.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_1005290921_1006012100.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_1006032040_1006072100.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_1006110025_1006120638.bc \
		"${DISTDIR}"/dawn_sc_fstb3_ert_1008241932_1008290630.bc \
		"${DISTDIR}"/dawn_sc_fstb3temp2_ert_1104061705_1104071630.bc \
		"${DISTDIR}"/dawn_sc_fstb3temp2_ert_1104270235_1104271309.bc \
		"${DISTDIR}"/dawn_sc_pred_H2toCeres_126.tvf.bc \
		"${DISTDIR}"/dawn_sc_pred_ISB_REBUILD_da300c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_ISB_da300c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_ISB_rebuild_da300c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_ORT_da300.bc \
		"${DISTDIR}"/dawn_sc_pred_da001b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da001b.98.bc \
		"${DISTDIR}"/dawn_sc_pred_da001c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da001c.00.v2.bc \
		"${DISTDIR}"/dawn_sc_pred_da002b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da002c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da002c.eu7.bc \
		"${DISTDIR}"/dawn_sc_pred_da002c.eu7.r2.bc \
		"${DISTDIR}"/dawn_sc_pred_da003b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da003b_slewth_r2.bc \
		"${DISTDIR}"/dawn_sc_pred_da003c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da003d.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da004b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da004c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da004c.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da004c.eu19.bc \
		"${DISTDIR}"/dawn_sc_pred_da004c.eu19_r2.bc \
		"${DISTDIR}"/dawn_sc_pred_da005b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da005c.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da005c.01.r1.bc \
		"${DISTDIR}"/dawn_sc_pred_da006d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da007d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da008d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da009a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da009a.00.pass1.bc \
		"${DISTDIR}"/dawn_sc_pred_da009a.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da009b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da009b.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da009b.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da009b.05.bc \
		"${DISTDIR}"/dawn_sc_pred_da009c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da010d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da011d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da011d.eu_cycle3.bc \
		"${DISTDIR}"/dawn_sc_pred_da012d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da012d.euCycle5.bc \
		"${DISTDIR}"/dawn_sc_pred_da013c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da013c.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da013c.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da013c.04.bc \
		"${DISTDIR}"/dawn_sc_pred_da013c.05.bc \
		"${DISTDIR}"/dawn_sc_pred_da014b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da014b.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da014b.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da014b.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da014c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da014c.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da015b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da015c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da015c.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da016b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da016c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da017b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da017b.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da018b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da018c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da018c.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da018c_eu1.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da018c_eu2.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da019b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da019c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da019c.eu2.bc \
		"${DISTDIR}"/dawn_sc_pred_da019c.noOmm.bc \
		"${DISTDIR}"/dawn_sc_pred_da020a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da020b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da021a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da021b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da021b.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da022a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da022b.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da022b.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da022b.eu1.bc \
		"${DISTDIR}"/dawn_sc_pred_da022b.eu2.bc \
		"${DISTDIR}"/dawn_sc_pred_da023a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da023b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da024a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da024b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da024b.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da024b.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da024b.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da024b.eu1.bc \
		"${DISTDIR}"/dawn_sc_pred_da024b.eu2.bc \
		"${DISTDIR}"/dawn_sc_pred_da025a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da025b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da025c.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da025c.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da025c.04.bc \
		"${DISTDIR}"/dawn_sc_pred_da025c.05.bc \
		"${DISTDIR}"/dawn_sc_pred_da025c.06.bc \
		"${DISTDIR}"/dawn_sc_pred_da025c.07.bc \
		"${DISTDIR}"/dawn_sc_pred_da026a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da026a.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da026a.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da026a.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da026a.04.bc \
		"${DISTDIR}"/dawn_sc_pred_da027a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da027b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da028a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da028b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da028b.00.eu.bc \
		"${DISTDIR}"/dawn_sc_pred_da029a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da029b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da030a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da030b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da030b.00.r1.bc \
		"${DISTDIR}"/dawn_sc_pred_da031_recovery.bc \
		"${DISTDIR}"/dawn_sc_pred_da031a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da031a.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da031a.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da031a.03.wRunout.bc \
		"${DISTDIR}"/dawn_sc_pred_da032a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da032c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da032c.00.revised.bc \
		"${DISTDIR}"/dawn_sc_pred_da032d.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da200b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da201b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da202b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da203b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da220b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da220b.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da221b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da221b.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da222b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da222b.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da222b.test.bc \
		"${DISTDIR}"/dawn_sc_pred_da223b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da223c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da223c.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da300b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da300e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da300g.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da400b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da400d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da400d.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da400d.05.bc \
		"${DISTDIR}"/dawn_sc_pred_da500b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da500d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da500e.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da501b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da501d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da501e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da502b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da502e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da502f.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da503b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da503d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da503e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da600b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da600c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da600c.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da600d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da600d.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da600d.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da600d.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da601b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da601c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da601d.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da700b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da700d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da700d.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da701b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da701d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da701f.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da702b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da702d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da702f.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da703b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da703d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da703e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da704b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da704d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da704e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da705b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da705d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da705e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da800b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da800c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da800d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da800d.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da800d.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da800d.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da801b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da801g.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da801h.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da801h.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da801h.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da801h.06.bc \
		"${DISTDIR}"/dawn_sc_pred_da900b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da900d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da900e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da900e.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da900e.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da901b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da901d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da902b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da902e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da903b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da903e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da903f.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da903f.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da903f.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da905b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da905c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da905c.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da906b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da906c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da907b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da907c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da907c.04.bc \
		"${DISTDIR}"/dawn_sc_pred_da908c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da908c.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da909c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da909d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da910b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da910d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da911b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da911b.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da911b_v2.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da921a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da921b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da921d.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da921d.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da921d.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da921d.05.bc \
		"${DISTDIR}"/dawn_sc_pred_da921d.06.bc \
		"${DISTDIR}"/dawn_sc_pred_da922b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da922c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da922d.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da922d.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da923b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da923c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da923e.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da924a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da924b.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da924b.04.bc \
		"${DISTDIR}"/dawn_sc_pred_da925a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da926b.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da927c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da927d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da927d.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da928b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da928b.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da928b.06.bc \
		"${DISTDIR}"/dawn_sc_pred_da929b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da929b.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da930c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da930c.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da930c.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da930c.30.bc \
		"${DISTDIR}"/dawn_sc_pred_da931a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da932a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da933a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da934a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da934a.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da935a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da935a.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da936a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da937a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da938a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da939a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da940a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da940a.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da940a.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da940a.04.bc \
		"${DISTDIR}"/dawn_sc_pred_da940a.05.bc \
		"${DISTDIR}"/dawn_sc_pred_da941b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da941c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da941c.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da941c.04.bc \
		"${DISTDIR}"/dawn_sc_pred_da941c.06.bc \
		"${DISTDIR}"/dawn_sc_pred_da942a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da942b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da942b.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da942d.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da942d.01.bc \
		"${DISTDIR}"/dawn_sc_pred_da942d.03.bc \
		"${DISTDIR}"/dawn_sc_pred_da943b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da943c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da944b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da944c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da945c.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da946b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da946b_da947b.bc \
		"${DISTDIR}"/dawn_sc_pred_da947b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da950a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_da_hamo.02.bc \
		"${DISTDIR}"/dawn_sc_pred_da_survey.02.bc \
		"${DISTDIR}"/dawn_sc_pred_dc041a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc048a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc048runout.bc \
		"${DISTDIR}"/dawn_sc_pred_dc049a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc049b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc049b.extend.bc \
		"${DISTDIR}"/dawn_sc_pred_dc050a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc051a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc052a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc052a.00.r2.bc \
		"${DISTDIR}"/dawn_sc_pred_dc053a.01.bc \
		"${DISTDIR}"/dawn_sc_pred_dc053b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc054a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc055a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc056a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc057a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc058a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc059b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc060a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc061b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc062b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc063a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc064a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc064a_rev2.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc065a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc066a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc067a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc068b.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc069a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc070a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc071a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc072a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc073a.01.bc \
		"${DISTDIR}"/dawn_sc_pred_dc074a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc075a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc076a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc076b.01.bc \
		"${DISTDIR}"/dawn_sc_pred_dc077a.01.bc \
		"${DISTDIR}"/dawn_sc_pred_dc078a.00.bc \
		"${DISTDIR}"/dawn_sc_pred_dc078a.04.bc \
		"${DISTDIR}"/dawn_sc_pred_mrg_vsh_daHAMO.r99.bc \
		"${DISTDIR}"/dawn_sc_pred_mrg_vss_daSurvey.r97.bc \
		"${DISTDIR}"/dawn_sc_pred_mrg_vtc_da032.r03.bc \
		"${DISTDIR}"/dawn_soa_dc023_MGA_r2.bc \
		"${DISTDIR}"/dawn_vir_072901530_0.bc \
		"${DISTDIR}"/dawn_vir_073451800_0.bc \
		"${DISTDIR}"/dawn_vir_080990200_0.bc \
		"${DISTDIR}"/dawn_vir_090481730_0.bc \
		"${DISTDIR}"/dawn_vir_091481830_0.bc \
		"${DISTDIR}"/dawn_vir_093371200_0.bc \
		"${DISTDIR}"/dawn_vir_101160000_0.bc \
		"${DISTDIR}"/dawn_vir_102021230_0.bc \
		"${DISTDIR}"/dawn_vir_110741220_0.bc \
		"${DISTDIR}"/dawn_vir_111300230_0.bc \
		"${DISTDIR}"/dawn_vir_111591755_0.bc \
		"${DISTDIR}"/dawn_vir_111651000_0.bc \
		"${DISTDIR}"/dawn_vir_111810000_0.bc \
		"${DISTDIR}"/dawn_vir_111861655_0.bc \
		"${DISTDIR}"/dawn_vir_111870530_0.bc \
		"${DISTDIR}"/dawn_vir_111890530_0.bc \
		"${DISTDIR}"/dawn_vir_112012200_0.bc \
		"${DISTDIR}"/dawn_vir_112042200_0.bc \
		"${DISTDIR}"/dawn_vir_112051200_0.bc \
		"${DISTDIR}"/dawn_vir_112060300_0.bc \
		"${DISTDIR}"/dawn_vir_112180300_0.bc \
		"${DISTDIR}"/dawn_vir_112250000_0.bc \
		"${DISTDIR}"/dawn_vir_112270400_0.bc \
		"${DISTDIR}"/dawn_vir_112301600_0.bc \
		"${DISTDIR}"/dawn_vir_112322300_0.bc \
		"${DISTDIR}"/dawn_vir_112351750_0.bc \
		"${DISTDIR}"/dawn_vir_112391000_0.bc \
		"${DISTDIR}"/dawn_vir_112410600_0.bc \
		"${DISTDIR}"/dawn_vir_112421900_0.bc \
		"${DISTDIR}"/dawn_vir_112620930_0.bc \
		"${DISTDIR}"/dawn_vir_112631400_0.bc \
		"${DISTDIR}"/dawn_vir_112681800_1.bc \
		"${DISTDIR}"/dawn_vir_112782200_0.bc \
		"${DISTDIR}"/dawn_vir_112790200_0.bc \
		"${DISTDIR}"/dawn_vir_112840600_0.bc \
		"${DISTDIR}"/dawn_vir_112841200_1.bc \
		"${DISTDIR}"/dawn_vir_112861300_0.bc \
		"${DISTDIR}"/dawn_vir_112871330_0.bc \
		"${DISTDIR}"/dawn_vir_112890800_0.bc \
		"${DISTDIR}"/dawn_vir_112941600_0.bc \
		"${DISTDIR}"/dawn_vir_112991600_0.bc \
		"${DISTDIR}"/dawn_vir_120070000_0.bc \
		"${DISTDIR}"/dawn_vir_120210000_0.bc \
		"${DISTDIR}"/dawn_vir_120280000_0.bc \
		"${DISTDIR}"/dawn_vir_120350000_0.bc \
		"${DISTDIR}"/dawn_vir_120420000_0.bc \
		"${DISTDIR}"/dawn_vir_120490000_0.bc \
		"${DISTDIR}"/dawn_vir_120560000_0.bc \
		"${DISTDIR}"/dawn_vir_120630000_0.bc \
		"${DISTDIR}"/dawn_vir_120670000_0.bc \
		"${DISTDIR}"/dawn_vir_120740000_0.bc \
		"${DISTDIR}"/dawn_vir_120840000_0.bc \
		"${DISTDIR}"/dawn_vir_120910000_0.bc \
		"${DISTDIR}"/dawn_vir_120980000_0.bc \
		"${DISTDIR}"/dawn_vir_121050000_0.bc \
		"${DISTDIR}"/dawn_vir_121120000_0.bc \
		"${DISTDIR}"/dawn_vir_121190000_0.bc \
		"${DISTDIR}"/dawn_vir_121671000_0.bc \
		"${DISTDIR}"/dawn_vir_121721500_0.bc \
		"${DISTDIR}"/dawn_vir_121760400_0.bc \
		"${DISTDIR}"/dawn_vir_121810700_0.bc \
		"${DISTDIR}"/dawn_vir_121860750_0.bc \
		"${DISTDIR}"/dawn_vir_121911345_0.bc \
		"${DISTDIR}"/dawn_vir_121961600_0.bc \
		"${DISTDIR}"/dawn_vir_122011630_0.bc \
		"${DISTDIR}"/dawn_vir_122382000_0.bc \
		"${DISTDIR}"/dawn_vir_123522100_0.bc \
		"${DISTDIR}"/dawn_vir_131691203_0.bc \
		"${DISTDIR}"/dawn_vir_131701310_0.bc \
		"${DISTDIR}"/dawn_vir_133200000_0.bc \
		"${DISTDIR}"/dawn_vir_141740934_0.bc \
		"${DISTDIR}"/dawn_vir_150131620_0.bc \
		"${DISTDIR}"/dawn_vir_150251830_0.bc \
		"${DISTDIR}"/dawn_vir_150350230_0.bc \
		"${DISTDIR}"/dawn_vir_150430830_0.bc \
		"${DISTDIR}"/dawn_vir_150501100_0.bc \
		"${DISTDIR}"/dawn_vir_150561510_0.bc \
		"${DISTDIR}"/dawn_vir_150601930_0.bc \
		"${DISTDIR}"/dawn_vir_150602030_0.bc \
		"${DISTDIR}"/dawn_vir_151000410_0.bc \
		"${DISTDIR}"/dawn_vir_151050300_0.bc \
		"${DISTDIR}"/dawn_vir_151150200_0.bc \
		"${DISTDIR}"/dawn_vir_151201600_0.bc \
		"${DISTDIR}"/dawn_vir_151232300_0.bc \
		"${DISTDIR}"/dawn_vir_151251600_0.bc \
		"${DISTDIR}"/dawn_vir_151270800_0.bc \
		"${DISTDIR}"/dawn_vir_151361310_0.bc \
		"${DISTDIR}"/dawn_vir_151362030_0.bc \
		"${DISTDIR}"/dawn_vir_151421750_0.bc \
		"${DISTDIR}"/dawn_vir_151561230_0.bc \
		"${DISTDIR}"/dawn_vir_151591530_0.bc \
		"${DISTDIR}"/dawn_vir_151621715_0.bc \
		"${DISTDIR}"/dawn_vir_151652120_0.bc \
		"${DISTDIR}"/dawn_vir_151682300_0.bc \
		"${DISTDIR}"/dawn_vir_151720310_0.bc \
		"${DISTDIR}"/dawn_vir_151750330_0.bc \
		"${DISTDIR}"/dawn_vir_151800000_0.bc \
		"${DISTDIR}"/dawn_vir_152300000_0.bc \
		"${DISTDIR}"/dawn_vir_152410600_0.bc \
		"${DISTDIR}"/dawn_vir_152410600_1.bc \
		"${DISTDIR}"/dawn_vir_152520200_0.bc \
		"${DISTDIR}"/dawn_vir_152630300_0.bc \
		"${DISTDIR}"/dawn_vir_152630300_1.bc \
		"${DISTDIR}"/dawn_vir_152740400_0.bc \
		"${DISTDIR}"/dawn_vir_152740400_1.bc \
		"${DISTDIR}"/dawn_vir_152850530_0.bc \
		"${DISTDIR}"/dawn_vir_152850530_1.bc \
		"${DISTDIR}"/dawn_vir_153500000_0.bc \
		"${DISTDIR}"/dawn_vir_153521700_0.bc \
		"${DISTDIR}"/dawn_vir_160101500_0.bc \
		"${DISTDIR}"/dawn_vir_160331400_0.bc \
		"${DISTDIR}"/dawn_vir_160561500_0.bc \
		"${DISTDIR}"/dawn_vir_160791500_0.bc \
		"${DISTDIR}"/dawn_vir_161021000_0.bc \
		"${DISTDIR}"/dawn_vir_161021000_1.bc \
		"${DISTDIR}"/dawn_vir_161251000_0.bc \
		"${DISTDIR}"/dawn_vir_161251000_1.bc \
		"${DISTDIR}"/dawn_vir_161481730_0.bc \
		"${DISTDIR}"/dawn_vir_161711500_0.bc \
		"${DISTDIR}"/dawn_vir_161951500_0.bc \
		"${DISTDIR}"/dawn_vir_161991600_0.bc \
		"${DISTDIR}"/dawn_vir_162031300_0.bc \
		"${DISTDIR}"/dawn_vir_162071530_0.bc \
		"${DISTDIR}"/dawn_vir_162121430_0.bc \
		"${DISTDIR}"/dawn_vir_162230900_0.bc \
		"${DISTDIR}"/dawn_vir_162840145_0.bc \
		"${DISTDIR}"/dawn_vir_162980300_0.bc \
		"${DISTDIR}"/dawn_vir_170271100_0.bc \
		"${DISTDIR}"/dawn_vir_170420730_0.bc \
		"${DISTDIR}"/dawn_vir_171192200_0.bc \
		"${DISTDIR}"/dawn_vir_181352200_0.bc \
		"${DISTDIR}"/dawn_vir_181371100_0.bc \
		"${DISTDIR}"/dawn_vir_181401245_0.bc \
		"${DISTDIR}"/dawn_vir_181431515_0.bc \
		"${DISTDIR}"/dawn_vir_181461900_0.bc \
		"${DISTDIR}"/dawn_vir_181492100_0.bc \
		"${DISTDIR}"/dawn_vir_181600800_0.bc \
		"${DISTDIR}"/dawn_vir_181621500_0.bc \
		"${DISTDIR}"/dawn_vir_181642200_0.bc \
		"${DISTDIR}"/dawn_vir_181680800_0.bc \
		"${DISTDIR}"/dawn_vir_181701400_0.bc \
		"${DISTDIR}"/dawn_vir_181732300_0.bc \
		"${DISTDIR}"/dawn_vir_181760630_0.bc \
		"${DISTDIR}"/dawn_vir_181830245_0.bc \
		"${DISTDIR}"/dawn_vir_181920600_0.bc \
		"${DISTDIR}"/dawn_vir_181961700_0.bc \
		"${DISTDIR}"/dawn_vir_182031200_0.bc \
		"${DISTDIR}"/dawn_vir_182100800_0.bc \
		"${DISTDIR}"/dawn_vir_182170300_0.bc \
		"${DISTDIR}"/dawn_vir_182232100_0.bc \
		"${DISTDIR}"/dawn_vir_182301700_0.bc \
		"${DISTDIR}"/dawn_vir_182371230_0.bc \
		"${DISTDIR}"/dawn_vir_182440730_0.bc \
		"${DISTDIR}"/dawn_vir_182720100_0.bc \
		"${DISTDIR}"/dawn_vir_zero.bc
}
