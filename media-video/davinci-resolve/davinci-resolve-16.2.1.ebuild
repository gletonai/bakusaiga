# Copyright 2020 Letonai Gáspár
# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit unpacker

DESCRIPTION="Professional A/V post-production software suite"
HOMEPAGE="https://www.blackmagicdesign.com/"
MAJOR_VER="$(ver_cut 1-2)"
BASE_NAME="DaVinci_Resolve_${MAJOR_VER}_Linux"
ARC_NAME="${BASE_NAME}.zip"
SRC_URI="https://www.blackmagicdesign.com/products/davinciresolve/${ARC_NAME}"

RESTRICT="fetch mirror strip"

KEYWORDS="~amd64"
SLOT="0"
LICENSE="DavinciResolve"

IUSE="panels"
BDEPEND="
	dev-libs/libisoburn
	dev-util/patchelf
"
RDEPEND="
	app-arch/bzip2
	app-arch/xz-utils
	dev-libs/expat
	dev-libs/fribidi
	dev-libs/glib
	dev-libs/icu
	dev-libs/libbsd
	dev-libs/libcroco
	dev-libs/libffi
	dev-libs/libltdl
	dev-libs/libpcre
	dev-libs/libxml2
	gnome-base/librsvg
	media-gfx/graphite2
	media-libs/alsa-lib
	media-libs/fontconfig
	media-libs/freetype
	media-libs/harfbuzz
	media-libs/libpng
	panels? ( net-dns/avahi )
	panels? ( virtual/libudev )
	panels? ( virtual/libusb )
	sys-apps/util-linux
	sys-devel/gcc
	sys-libs/libcxx
	sys-libs/libcxxabi
	sys-libs/zlib
	virtual/glu
	virtual/libc
	virtual/opencl
	virtual/opengl
	x11-libs/cairo
	x11-libs/gdk-pixbuf
	x11-libs/libICE
	x11-libs/libSM
	x11-libs/libX11
	x11-libs/libXau
	x11-libs/libXdmcp
	x11-libs/libXext
	x11-libs/libXrender
	x11-libs/libXxf86vm
	x11-libs/libxcb
	x11-libs/pango
	x11-libs/pixman
"

RESOLVE_NAME="DaVinci Resolve"

S="${WORKDIR}"

pkg_nofetch() {
	einfo "Please download"
	einfo "  - ${ARC_NAME}"
	einfo "from ${HOMEPAGE} and place it in ${DISTDIR}"
}

src_unpack() {
	default
	unpack ${ARC_NAME}
	mkdir iso
	xorriso -osirrox on -indev ${BASE_NAME}.run -extract / iso
	cat > 75-davincipanel.rules <<EOF
SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="1edb", MODE="0666"
EOF
	cat > 75-sdx.rules <<EOF
SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="096e", MODE="0666"
EOF
	cat > "${RESOLVE_NAME}.desktop" <<EOF
[Desktop Entry]
Version=1.0
Encoding=UTF-8
Exec=/opt/resolve/bin/resolve
Icon=/opt/resolve/graphics/DV_Resolve.png
Name=${RESOLVE_NAME}
Comment=${DESCRIPTION}
Terminal=false
MimeType=application/x-resolveproj;
Type=Application
StartupNotify=true
Categories=AudioVideo
EOF
	tar -zxf iso/share/panels/dvpanel-framework-linux-x86_64.tgz libDaVinciPanelAPI.so
}

src_install() {
	dodir /opt/resolve
	keepdir /opt/resolve/easyDCP
	keepdir /opt/resolve/.license

	exeinto /opt/resolve/bin
	doexe iso/bin/BMDPanelFirmware
	doexe iso/bin/DPDecoder
	doexe iso/bin/DaVinciPanelDaemon
	doexe iso/bin/ShowDpxHeader
	doexe iso/bin/TestIO
	doexe iso/bin/VstScanner
	doexe iso/bin/bandwidthTest
	doexe iso/bin/bmdpaneld
	doexe iso/bin/deviceQuery
	doexe iso/bin/genconfig
	doexe iso/bin/oclBandwidthTest
	doexe iso/bin/oclDeviceQuery
	doexe iso/bin/resolve
	doexe iso/bin/run_bmdpaneld

	insinto /opt/resolve/bin
	doins iso/bin/libusb-1.0.so
	doins iso/bin/libusb-1.0.so.0
	doins iso/bin/qt.conf
	
	exeinto /opt/resolve/bin
	doexe iso/bin/libusb-1.0.so.0.1.0
	
	insinto /opt/resolve/libs
	doins -r iso/libs/CanonLUTs
	doins iso/libs/CrmRsc1.bin
	doins iso/libs/CrmRsc2.bin
	doins iso/libs/CrmRsc3.bin
	doins iso/libs/Photon.jar
	doins iso/libs/program.dat
	doins iso/libs/libSMDK-Linux-x64.so
	doins iso/libs/libSMDK-Linux-x64.so.4.17
	doins iso/libs/libSonyRawDev.so
	doins iso/libs/libSonyRawDev.so.3
	doins iso/libs/libapr-1.so
	doins iso/libs/libapr-1.so.0
	doins iso/libs/libaprutil-1.so
	doins iso/libs/libaprutil-1.so.0
	doins iso/libs/libavcodec.so
	doins iso/libs/libavcodec.so.57
	doins iso/libs/libavcuenc.so
	doins iso/libs/libavformat.so
	doins iso/libs/libavformat.so.57
	doins iso/libs/libavutil.so
	doins iso/libs/libavutil.so.55
	doins iso/libs/libcdt.so
	doins iso/libs/libcdt.so.5
	doins iso/libs/libcgraph.so
	doins iso/libs/libcgraph.so.6
	doins iso/libs/libcodexhdedecoder.so
	doins iso/libs/libcodexhdedecoder.so.2
	doins iso/libs/libgvc.so
	doins iso/libs/libgvc.so.6
	doins iso/libs/libgvpr.so
	doins iso/libs/libgvpr.so.2
	doins iso/libs/liblog4cxx.so
	doins iso/libs/liblog4cxx.so.10
	doins iso/libs/libopencv_calib3d.so
	doins iso/libs/libopencv_calib3d.so.3.4
	doins iso/libs/libopencv_core.so
	doins iso/libs/libopencv_core.so.3.4
	doins iso/libs/libopencv_dnn.so
	doins iso/libs/libopencv_dnn.so.3.4
	doins iso/libs/libopencv_dnn.so.3.4.1
	doins iso/libs/libopencv_features2d.so
	doins iso/libs/libopencv_features2d.so.3.4
	doins iso/libs/libopencv_flann.so
	doins iso/libs/libopencv_flann.so.3.4
	doins iso/libs/libopencv_highgui.so
	doins iso/libs/libopencv_highgui.so.3.4
	doins iso/libs/libopencv_imgcodecs.so
	doins iso/libs/libopencv_imgcodecs.so.3.4
	doins iso/libs/libopencv_imgproc.so
	doins iso/libs/libopencv_imgproc.so.3.4
	doins iso/libs/libopencv_ml.so
	doins iso/libs/libopencv_ml.so.3.4
	doins iso/libs/libopencv_objdetect.so
	doins iso/libs/libopencv_objdetect.so.3.4
	doins iso/libs/libopencv_superres.so
	doins iso/libs/libopencv_superres.so.3.4
	doins iso/libs/libopencv_video.so
	doins iso/libs/libopencv_video.so.3.4
	doins iso/libs/libopencv_videoio.so
	doins iso/libs/libopencv_videoio.so.3.4
	doins iso/libs/libpathplan.so
	doins iso/libs/libpathplan.so.4
	doins iso/libs/libsavce.so
	doins iso/libs/libsavce.so.4
	doins iso/libs/libsavcehpp.so
	doins iso/libs/libsavcehpp.so.4
	doins iso/libs/libsavcempc.so
	doins iso/libs/libsavcempc.so.4
	doins iso/libs/libsonyxavcenc.so
	doins iso/libs/libsonyxavcenc.so.1
	doins iso/libs/libxdot.so
	doins iso/libs/libxdot.so.4

	exeinto /opt/resolve/libs
	doexe iso/libs/REDCuda-x64.so
	doexe iso/libs/REDDecoder-x64.so
	doexe iso/libs/REDOpenCL-x64.so
	doexe iso/libs/REDR3D-x64.so
	doexe iso/libs/csehq2.so
	doexe iso/libs/csehqa.so
	doexe iso/libs/cseuvec.so
	doexe iso/libs/libArriRawSDK.so.6
	doexe iso/libs/libBMDAudioPlugins.so
	doexe iso/libs/libBMDDavUI.so
	doexe iso/libs/libBMDDavUI_debug.so
	doexe iso/libs/libBlackmagicRawAPI.so
	doexe iso/libs/libCg.so
	doexe iso/libs/libCgGL.so
	doexe iso/libs/libCrmSdk.so.2.4
	doexe iso/libs/libDNxHR.so
	doexe iso/libs/libDNxUncompressedSDK.so
	doexe iso/libs/libDecoderCUDA.so
	doexe iso/libs/libDecoderOpenCL.so
	doexe iso/libs/libFairlightPage.so
	doexe iso/libs/libFusionPage.so
	doexe iso/libs/libMXF.so
	doexe iso/libs/libQt5Concurrent.so.5
	doexe iso/libs/libQt5Core.so.5
	doexe iso/libs/libQt5DBus.so.5
	doexe iso/libs/libQt5Gui.so.5
	doexe iso/libs/libQt5Multimedia.so.5
	doexe iso/libs/libQt5Network.so.5
	doexe iso/libs/libQt5OpenGL.so.5
	doexe iso/libs/libQt5Sql.so.5
	doexe iso/libs/libQt5Svg.so.5
	doexe iso/libs/libQt5Widgets.so.5
	doexe iso/libs/libQt5X11Extras.so.5
	doexe iso/libs/libQt5Xml.so.5
	doexe iso/libs/libQt5XmlPatterns.so.5
	doexe iso/libs/libQtCore.so.4
	doexe iso/libs/libQtGui.so.4
	doexe iso/libs/libSMDK-Linux-x64.so.4.17.0
	doexe iso/libs/libSonyRawDev.so.3.3.0
	doexe iso/libs/libapr-1.so.0.6.2
	doexe iso/libs/libaprutil-1.so.0.6.0
	doexe iso/libs/libavcodec.so.57.24.102
	doexe iso/libs/libavformat.so.57.25.100
	doexe iso/libs/libavutil.so.55.17.103
	doexe iso/libs/libc++.so.1
	doexe iso/libs/libc++abi.so.1
	doexe iso/libs/libcodexhdedecoder.so.2.1.1
	doexe iso/libs/libcdt.so.5.0.0
	doexe iso/libs/libcgraph.so.6.0.0
	doexe iso/libs/libcom-api.so
	doexe iso/libs/libcrxdec.so
	doexe iso/libs/libcrypto.so.1.0.0
	doexe iso/libs/libcublas.so.10.0
	doexe iso/libs/libcudart.so.10.0
	doexe iso/libs/libcudart.so.6.5
	doexe iso/libs/libcudart.so.7.5
	doexe iso/libs/libcudart.so.9.1
	doexe iso/libs/libcudnn.so.7
	doexe iso/libs/libfraunhoferdcp.so
	doexe iso/libs/libgpudetect.so
	doexe iso/libs/libgvc.so.6.0.0
	doexe iso/libs/libgvcodec.so
	doexe iso/libs/libgvpr.so.2.0.0
	doexe iso/libs/libid3-3.8.so.3
	doexe iso/libs/libimf.so
	doexe iso/libs/libintlc.so.5
	doexe iso/libs/libirc.so
	doexe iso/libs/libirng.so
	doexe iso/libs/liblog4cxx.so.10.0.0
	doexe iso/libs/libluajit-5.1.so.2
	doexe iso/libs/libmp4decMT.so
	doexe iso/libs/libmp4encMT.so
	doexe iso/libs/libnvrtc-builtins.so
	doexe iso/libs/libnvrtc-builtins.so.10.0
	doexe iso/libs/libnvrtc-builtins.so.7.5
	doexe iso/libs/libnvrtc-builtins.so.9.1
	doexe iso/libs/libnvrtc.so
	doexe iso/libs/libnvrtc.so.10.0
	doexe iso/libs/libnvrtc.so.7.5
	doexe iso/libs/libnvrtc.so.9.1
	doexe iso/libs/libopencv_calib3d.so.3.4.1
	doexe iso/libs/libopencv_core.so.3.4.1
	doexe iso/libs/libopencv_features2d.so.3.4.1
	doexe iso/libs/libopencv_flann.so.3.4.1
	doexe iso/libs/libopencv_highgui.so.3.4.1
	doexe iso/libs/libopencv_imgcodecs.so.3.4.1
	doexe iso/libs/libopencv_imgproc.so.3.4.1
	doexe iso/libs/libopencv_ml.so.3.4.1
	doexe iso/libs/libopencv_objdetect.so.3.4.1
	doexe iso/libs/libopencv_superres.so.3.4.1
	doexe iso/libs/libopencv_video.so.3.4.1
	doexe iso/libs/libopencv_videoio.so.3.4.1
	doexe iso/libs/libopenvr_api.so
	doexe iso/libs/libpathplan.so.4.0.0
	doexe iso/libs/libpq.so.5
	doexe iso/libs/libsavce.so.4.2.78.13000
	doexe iso/libs/libsavcehpp.so.4.2.78.13000
	doexe iso/libs/libsavcempc.so.4.2.66.12000
	doexe iso/libs/libsonyxavcenc.so.1.1.11.66
	doexe iso/libs/libsoxr.so.0
	doexe iso/libs/libssl.so.1.0.0
	doexe iso/libs/libsvml.so
	doexe iso/libs/libtbbmalloc.so.2
	doexe iso/libs/libtbbmalloc_proxy.so.2
	doexe iso/libs/libxdot.so.4.0.0

	exeinto /opt/resolve/libs/Fusion
	doexe iso/libs/Fusion/fuscript
	
	exeinto /opt/resolve/libs/Fusion/Plugins
	doexe iso/libs/Fusion/Plugins/*.plugin
	
	insinto /opt/resolve/libs/Fusion
	doins -r iso/libs/Fusion/Skins

	exeinto /opt/resolve/libs/Fusion
	doexe iso/libs/Fusion/*.so
	
	insinto /opt/resolve/libs
	doins -r iso/libs/easyDCP
	
	insinto /opt/resolve/libs/graphviz
	doins -r iso/libs/graphviz/config6
	doins -r iso/libs/graphviz/libgvplugin_core.so
	doins -r iso/libs/graphviz/libgvplugin_core.so.6
	doins -r iso/libs/graphviz/libgvplugin_dot_layout.so
	doins -r iso/libs/graphviz/libgvplugin_dot_layout.so.6

	exeinto /opt/resolve/libs/graphviz
	doexe iso/libs/graphviz/libgvplugin_core.so.6.0.0
	doexe iso/libs/graphviz/libgvplugin_dot_layout.so.6.0.0
	
	exeinto /opt/resolve/libs/plugins/imageformats
	doexe iso/libs/plugins/imageformats/*.so
	exeinto /opt/resolve/libs/plugins/platforms
	doexe iso/libs/plugins/platforms/*.so
	exeinto /opt/resolve/libs/plugins/sqldrivers
	doexe iso/libs/plugins/sqldrivers/*.so
	
	if use panels; then
		insinto /opt/resolve/DaVinci\ Resolve\ Panels\ Setup/AdminUtility/PlugIns/DaVinciPanels
		doins -r iso/DaVinci\ Resolve\ Panels\ Setup/AdminUtility/PlugIns/DaVinciPanels/Resources
	
		exeinto /opt/resolve/DaVinci\ Resolve\ Panels\ Setup/AdminUtility/PlugIns/DaVinciPanels/lib
		doexe iso//DaVinci\ Resolve\ Panels\ Setup/AdminUtility/PlugIns/DaVinciPanels/lib/*
	
		exeinto /opt/resolve/DaVinci\ Resolve\ Panels\ Setup/AdminUtility/PlugIns/DaVinciPanels
		doexe iso//DaVinci\ Resolve\ Panels\ Setup/AdminUtility/PlugIns/DaVinciPanels/libDaVinciPanels.so

		exeinto /opt/resolve/DaVinci\ Resolve\ Panels\ Setup/lib
		doexe iso//DaVinci\ Resolve\ Panels\ Setup/lib/*

		exeinto /opt/resolve/DaVinci\ Resolve\ Panels\ Setup/plugins/imageformats
		doexe iso/DaVinci\ Resolve\ Panels\ Setup/plugins/imageformats/*.so
	
		exeinto /opt/resolve/DaVinci\ Resolve\ Panels\ Setup/plugins/platforms
		doexe iso/DaVinci\ Resolve\ Panels\ Setup/plugins/platforms/*.so
	
		exeinto /opt/resolve/DaVinci\ Resolve\ Panels\ Setup
		doexe iso/DaVinci\ Resolve\ Panels\ Setup/DaVinci\ Resolve\ Panels\ Setup

		insinto /opt/resolve/DaVinci\ Resolve\ Panels\ Setup
		doins -r iso/DaVinci\ Resolve\ Panels\ Setup/Resources
		doins iso/DaVinci\ Resolve\ Panels\ Setup/qt.conf
	fi
			
	insinto /opt/resolve/LUT
	doins -r iso/LUT/ACES
	doins -r iso/LUT/Arri
	doins -r iso/LUT/Astrodesign
	doins -r iso/LUT/Blackmagic\ Design
	doins -r iso/LUT/DCI
	doins -r iso/LUT/DJI
	doins -r iso/LUT/Film\ Looks
	doins -r iso/LUT/HDR\ Hybrid\ Log-Gamma
	doins -r iso/LUT/HDR\ ST\ 2084
	doins -r iso/LUT/Olympus
	doins -r iso/LUT/Panasonic
	doins -r iso/LUT/RED
	doins -r iso/LUT/Sony
	doins -r iso/LUT/VFX\ IO
	doins iso/LUT/Canon\ Log\ to\ Cineon.ilut
	doins iso/LUT/Canon\ Log\ to\ Rec709.ilut
	doins iso/LUT/Canon\ Log\ to\ Video.ilut
	doins iso/LUT/Cintel\ Negative\ to\ Linear.ilut
	doins iso/LUT/Cintel\ Print\ to\ Linear.ilut
	doins iso/LUT/Data\ to\ Video\ with\ Clip.olut
	doins iso/LUT/Invert\ Color.ilut
	doins iso/LUT/Invert\ Color.olut
	doins iso/LUT/LMT\ Day\ for\ Night.xml
	doins iso/LUT/LMT\ Kodak\ 2383\ Print\ Emulation.xml
	doins iso/LUT/LMT\ Neon\ Suppression.xml
	doins iso/LUT/Sony\ SLog2\ to\ Rec709.ilut
	doins iso/LUT/Sony\ SLog3\ to\ Rec709.ilut
	doins iso/LUT/trim_lut0.dpx

	exeinto /opt/resolve/LUT
	doexe iso/LUT/GenLut
	doexe iso/LUT/GenOutputLut

	insinto /opt/resolve/Onboarding
	doins -r iso/Onboarding/html
	doins -r iso/Onboarding/translations
	doins iso/Onboarding/icudtl.dat
	doins iso/Onboarding/qt.conf
	doins iso/Onboarding/qtwebengine_resources.pak

	exeinto /opt/resolve/Onboarding
	doexe iso/Onboarding/DaVinci_Resolve_Welcome

	exeinto /opt/resolve/Onboarding/lib
	doexe iso/Onboarding/lib/*
	
	insinto /opt/resolve/Onboarding/libexec
	doins iso/Onboarding/libexec/qt.conf
	
	exeinto /opt/resolve/Onboarding/libexec
	doexe iso/Onboarding/libexec/QtWebEngineProcess

	exeinto /opt/resolve/Onboarding/plugins/imageformats
	doexe iso/Onboarding/plugins/imageformats/*
	
	exeinto /opt/resolve/Onboarding/plugins/platforms
	doexe iso/Onboarding/plugins/platforms/*
	
	exeinto /opt/resolve/Onboarding/plugins/qtwebengine
	doexe iso/Onboarding/plugins/qtwebengine/*
	
	exeinto /opt/resolve/Onboarding/plugins/xcbglintegrations
	doexe iso/Onboarding/plugins/xcbglintegrations/*
	
	insinto /opt/resolve/plugins
	doins iso/plugins/*.bin

	exeinto /opt/resolve/plugins
	doexe iso/plugins/*.so

	insinto /opt/resolve
	doins -r iso/Control
	doins -r iso/Developer
	doins -r iso/docs
	doins -r iso/Fusion
	doins -r iso/graphics
	doins -r iso/Technical\ Documentation
	doins -r iso/UI_Resource

	exeinto /opt/resolve/scripts
	doexe iso/scripts/script.checkfirmware
	doexe iso/scripts/script.getlogs.v4
	doexe iso/scripts/script.start

	insinto /opt/resolve/share
	doins iso/share/default-config.dat
	doins iso/share/log-conf.xml
	doins iso/share/default_cm_config.bin

	if use panels; then
		insinto /lib/udev/rules.d
		doins 75-davincipanel.rules
		doins 75-sdx.rules

		dolib.so libDaVinciPanelAPI.so
	fi

	dodir /opt/resolve/bin/BlackmagicRawAPI
	dosym /opt/resolve/libs/libBlackmagicRawAPI.so /opt/resolve/bin/libBlackmagicRawAPI.so
	dosym /opt/resolve/libs/libBlackmagicRawAPI.so /opt/resolve/bin/BlackmagicRawAPI/libBlackmagicRawAPI.so
	
	keepdir /var/BlackmagicDesign/DaVinci\ Resolve

	insinto /usr/share/applications/
	doins "${RESOLVE_NAME}.desktop"
}
