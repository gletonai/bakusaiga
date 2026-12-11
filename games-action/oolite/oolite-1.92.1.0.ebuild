# Copyright 1999-2021 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit gnustep-2 desktop

DESCRIPTION="Elite space trading & warfare remake"
HOMEPAGE="http://oolite.space/"
BINRES_REV=4a48496806fad1dce29a92045909cf2d483d7505
OOLITE_REV=1.92.1.0
SDLDEL_REV=dd17796b2ee1257bea04aeffaec660f6c75eadf2
SM_REV=c463e95ea5d1d780301e7f3792783771381125f0
OOLITE_GH="https://github.com/OoliteProject"
SRC_URI="${OOLITE_GH}/oolite/archive/${OOLITE_REV}.tar.gz -> ${P}.tar.gz
	${OOLITE_GH}/oolite-binary-resources/archive/${BINRES_REV}.tar.gz -> oolite-binary-resources-${PV}.tar.gz
	${OOLITE_GH}/oolite-sdl-dependencies/archive/${SDLDEL_REV}.tar.gz -> oolite-sdl-dependencies-${PV}.tar.gz
	${OOLITE_GH}/spidermonkey-ff4/archive/${SM_REV}.tar.gz -> oolite-spidermonkey-${PV}.tar.gz
"
S="${WORKDIR}/${PN}-${OOLITE_REV}"
SPIDERMONKEY_SRC="${WORKDIR}/spidermonkey-ff4-${SM_REV}/js/src"
OOLITE_VER_GITREV=7805 # git rev-list --count HEAD # depends on OOLITE_REV

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE="${IUSE} debug"

# The bundled 2011 SpiderMonkey configure tests omit <stdlib.h> and
# <string.h>, so GCC 16 warns about implicit exit()/memcmp() even
# though the probes still compile, link and return the right answers.
QA_CONFIG_IMPL_DECL_SKIP=( exit memcmp )

RDEPEND="virtual/opengl
		gnustep-base/gnustep-gui
		media-libs/sdl-mixer
		media-libs/sdl-image
		app-accessibility/espeak-ng
		media-libs/libvorbis
		dev-libs/nspr
		media-libs/libpng:0
		media-libs/openal
		virtual/minizip"

DEPEND="${RDEPEND}
		gnustep-base/gnustep-make[-libobjc2]"

PATCHES=( "${FILESDIR}/oolite-1.90-gentoo.patch"
	"${FILESDIR}/oolite-1.90-objc-ivar-mul-ambiguity.patch" )

src_prepare() {
	gnustep-base_src_prepare
	mv "${WORKDIR}/oolite-binary-resources-${BINRES_REV}"/* "${S}"/Resources/Binary/
	mv "${WORKDIR}/oolite-sdl-dependencies-${SDLDEL_REV}"/* "${S}"/deps/Cross-platform-deps/
	sed -i -e 's:.*STRIP.*:	true:' \
		-e '/ADDITIONAL_OBJCFLAGS.*-DXP_UNIX/aADDITIONAL_OBJCFLAGS += -fobjc-exceptions' \
		-e '/ADDITIONAL_OBJC_LIBS.*-lGLU/aADDITIONAL_OBJC_LIBS += -lminizip' \
		-e 's|:src/Core/MiniZip||g' \
		-e 's|-Isrc/Core/MiniZip|-I/usr/include/minizip|' \
		"${S}"/GNUmakefile || die
	# 1.92.1.0 changed these assignments from '=' to '+=', which made
	# the old '=' sed silently miss them. Assert the flags really landed
	# so a future bump fails here instead of at compile/link.
	grep -q -e '-fobjc-exceptions' "${S}"/GNUmakefile || die "failed to add -fobjc-exceptions"
	grep -q -e '-lminizip' "${S}"/GNUmakefile || die "failed to add -lminizip"
	sed "/void png_error/d" -i src/Core/Materials/OOPNGTextureLoader.m
	# 1.92.1.0 renamed the desktop file and its Exec points at the
	# AppImage launcher; use the openapp wrapper installed by this ebuild.
	sed -i 's|^Exec=run_oolite.sh$|Exec=oolite|' \
		installers/FreeDesktop/space.oolite.Oolite.desktop || die
	rm -rf src/Core/MiniZip/
	eapply -d $SPIDERMONKEY_SRC -- \
		"${FILESDIR}/${PN}-recent-compiler-compat.patch" \
		"${FILESDIR}/${PN}-python3-compat.patch"
}

src_compile() {
	egnustep_env
	local LIBJS_DIR="${SPIDERMONKEY_SRC}/build"
	# The bundled SpiderMonkey is from 2011. GCC 16 defaults to C23, where
	# its old-style declarations (void f(); defined as f(int)) are hard
	# errors, so build this part as C17.
	CFLAGS="${CFLAGS} -std=gnu17" emake -f libjs.make \
		debug=$(usex debug yes no) \
		LIBJS_BUILD_DIR="${LIBJS_DIR}"
	# explicit Makefile because there are many and "Makefile" is not choosen by default
	emake -f Makefile \
		$(use debug && echo debug || echo release) \
		DEPS= \
		VER_GITHASH=${OOLITE_REV:0:7} \
		VER_GITREV=${OOLITE_VER_GITREV} \
		LIBJS_DIR="${LIBJS_DIR}" \
		LIBJS_INC_DIR="${LIBJS_DIR}/dist/include"
}

src_install() {
	#gnustep-base_src_install
	egnustep_env
	install_root="$(gnustep-config --variable=GNUSTEP_SYSTEM_APPS)"
	insinto "${install_root}"
	doins -r oolite.app

	echo '#!/bin/sh' > "${T}/oolite"
	echo "exec openapp oolite" >> "${T}/oolite"
	dobin "${T}/oolite"
	fperms a+rx "${install_root}/oolite.app/oolite"
	newicon -s 256 oolite.app/Resources/Textures/oolite-logo1.png \
		space.oolite.Oolite.png
	domenu installers/FreeDesktop/space.oolite.Oolite.desktop
}
