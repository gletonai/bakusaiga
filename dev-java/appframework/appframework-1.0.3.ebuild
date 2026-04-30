# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit java-pkg-2

DESCRIPTION="Swing Application Framework (JSR-296)"
HOMEPAGE="https://mvnrepository.com/artifact/org.jdesktop/appframework"

# Upstream source requires javax.jnlp (Java Web Start), which is not
# available in modern JDKs. Install the pre-built Maven JAR instead.
SRC_URI="https://repo1.maven.org/maven2/org/jdesktop/appframework/${PV}/appframework-${PV}.jar"

S="${WORKDIR}"

LICENSE="LGPL-2.1"
SLOT="1"
KEYWORDS="~amd64"

DEPEND="
	dev-java/swing-worker:1
"

RDEPEND="
	>=virtual/jre-1.8:*
	dev-java/swing-worker:1
"

src_unpack() {
	cp "${DISTDIR}/appframework-${PV}.jar" "${S}/" || die
}

src_compile() {
	:
}

src_install() {
	java-pkg_newjar "appframework-${PV}.jar" "appframework.jar"
	java-pkg_register-dependency swing-worker-1
}
