# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop java-pkg-2

DESCRIPTION="IDE for C64/65xx cross-assembler coding"
HOMEPAGE="http://www.popelganda.de/relaunch64.html"
SRC_URI="https://github.com/sjPlot/Relaunch64/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/Relaunch64-${PV}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"
IUSE="doc"

DEPEND="
	>=virtual/jdk-1.8:*
	dev-java/jdom:2
	dev-java/swing-layout:1
	dev-java/appframework:1
	app-editors/jedit
"

RDEPEND="
	>=virtual/jre-1.8:*
"

BDEPEND="app-arch/unzip"

src_prepare() {
	default
	# jEdit's StandaloneTextArea.initPainter expects view.eolMarkerChar
	# to exist, but Relaunch64's bundled jEdit.props omits it.
	echo "view.eolMarkerChar=" >> "${S}/src/de/relaunch64/popelganda/resources/jEdit.props" || die
}

src_compile() {
	local classpath=""
	classpath+="$(java-pkg_getjars --build-only jdom-2)"
	classpath+=":$(java-pkg_getjars --build-only swing-layout-1)"
	classpath+=":$(java-pkg_getjars --build-only appframework-1)"
	classpath+=":$(java-pkg_getjars --build-only swing-worker-1)"
	classpath+=":$(java-pkg_getjars --build-only jedit)"

	local classes="${S}/build"
	mkdir -p "${classes}" || die

	find "${S}/src" -name '*.java' > "${S}/sources.lst" || die
	ejavac -d "${classes}" -encoding UTF-8 -cp "${classpath}" @"${S}/sources.lst" || die

	# Copy resources (exclude .java and .form files), strip src/ prefix
	pushd "${S}/src" > /dev/null || die
	find . -type f ! -name '*.java' ! -name '*.form' \
		-exec cp --parents {} "${classes}" \; || die
	popd > /dev/null || die

	# jEdit's keymaps and modes are needed by StandaloneTextArea at runtime
	# but aren't inside jedit.jar; copy them into our jar
	local jedit_lib="$(dirname "$(java-pkg_getjars --build-only jedit)")"
	if [[ -d "${jedit_lib}/keymaps" ]]; then
		cp -r "${jedit_lib}/keymaps" "${classes}/" || die
	fi
	if [[ -d "${jedit_lib}/modes" ]]; then
		cp -r "${jedit_lib}/modes" "${classes}/" || die
	fi

	jar cvfe "${S}/Relaunch64.jar" \
		de.relaunch64.popelganda.Relaunch64App \
		-C "${classes}" . || die
}

src_install() {
	java-pkg_dojar "${S}/Relaunch64.jar"
	java-pkg_dolauncher "${PN}" --main "de.relaunch64.popelganda.Relaunch64App"

	# Register runtime deps on the jars we compile against
	java-pkg_register-dependency jdom-2
	java-pkg_register-dependency swing-layout-1
	java-pkg_register-dependency appframework-1
	java-pkg_register-dependency jedit

	newicon -s 32 "${S}/r64.png" "${PN}.png"
	newicon -s 64 "${S}/r64large.png" "${PN}.png"
	make_desktop_entry "${PN}" "Relaunch64" "${PN}" "Development;IDE;"

	if use doc; then
		dodoc README.md NEWS.md
	fi
}
