# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

JAVA_PKG_IUSE="source"

inherit java-pkg-2 java-pkg-simple

DESCRIPTION="Swing Application Framework (JSR-296)"
HOMEPAGE="https://github.com/pengyoucong/appframework"

# Upstream java.net source is gone; this is a community mirror with sources.
COMMIT="5ff13c526e2dce12c6de389c09a62bb92e9d8d17"
SRC_URI="https://github.com/pengyoucong/appframework/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/appframework-${COMMIT}"

LICENSE="LGPL-2.1"
SLOT="1"
KEYWORDS="~amd64"

DEPEND="
	>=virtual/jdk-1.8:*
"

RDEPEND="
	>=virtual/jre-1.8:*
"

JAVA_SRC_DIR="src"
JAVA_RESOURCE_DIRS="resources"
JAVA_JAR_FILENAME="appframework.jar"

src_prepare() {
	default
	java-pkg-2_src_prepare

	# Replace org.jdesktop.swingworker backport with javax.swing.SwingWorker
	# (available in the JDK since Java 6).
	find src -name '*.java' -exec sed -i \
		's/org\.jdesktop\.swingworker\.SwingWorker/javax.swing.SwingWorker/g' {} + \
		|| die

	# Copy non-Java resources into a separate tree for java-pkg-simple.
	mkdir -p resources || die
	local f
	find src -type f ! -name '*.java' | while read -r f; do
		target="${f#src/}"
		mkdir -p "resources/$(dirname "${target}")" || die
		cp "${f}" "resources/${target}" || die
	done
}

src_install() {
	java-pkg-simple_src_install
}
