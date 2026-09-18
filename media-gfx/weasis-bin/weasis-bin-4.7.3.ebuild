# Copyright 2022-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop java-pkg-2 unpacker xdg

DESCRIPTION="DICOM viewer available as desktop or web-based application"
HOMEPAGE="https://nroduit.github.io/ https://github.com/nroduit/Weasis"
SRC_URI="
	amd64? ( https://github.com/nroduit/Weasis/releases/download/v${PV}/weasis_${PV}-1_amd64.deb )
	arm64? ( https://github.com/nroduit/Weasis/releases/download/v${PV}/weasis_${PV}-1_arm64.deb )
"

S="${WORKDIR}"

LICENSE="EPL-2.0"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64"

# Weasis requires JDK 22+; Gentoo only ships 21, 25, 26, 27
RDEPEND="
	dev-java/felix-framework:0
	|| ( dev-java/openjdk-bin:25 dev-java/openjdk-bin:26 dev-java/openjdk-bin:27 )
	x11-misc/shared-mime-info
"
DEPEND="dev-java/felix-framework:0"

RESTRICT="mirror strip"

WEASIS_JAVA_HELPER="/opt/weasis/bin/weasis-java"

src_unpack() {
	unpacker_src_unpack
	# Remove bundled JRE — we use the system JDK
	rm -r opt/weasis/lib/runtime || die "Failed to remove bundled JRE"
}

src_install() {
	# Install application to /opt/weasis/lib (bin/ is replaced by wrapper scripts)
	insinto /opt/weasis
	doins -r opt/weasis/lib
	doins -r opt/weasis/share

	# Replace bundled felix.jar with system felix-framework
	rm "${ED}"/opt/weasis/lib/app/felix.jar || die
	dosym "$(java-pkg_getjar felix-framework felix-framework.jar)" /opt/weasis/lib/app/felix.jar

	# Remove jpackage native launcher helper (we use shell wrappers instead)
	rm -f "${ED}"/opt/weasis/lib/libapplauncher.so || die

	# Disable update checker — package manager handles updates
	sed -i '/"weasis.update.release"/{n;s/"true"/"false"/}' \
		"${ED}"/opt/weasis/lib/app/conf/base.json || die
	sed -i '/"weasis.show.release"/{n;s/"true"/"false"/}' \
		"${ED}"/opt/weasis/lib/app/conf/base.json || die

	# XZ-compressed bundle JARs are decompressed by Felix at runtime
	find "${ED}"/opt/weasis/lib/app/bundle -name "*.jar.xz" -exec chmod 0644 {} + || die
	find "${ED}"/opt/weasis/lib/app/bundle-i18n -name "*.jar.xz" -exec chmod 0644 {} + || die

	# Install desktop entries
	domenu opt/weasis/lib/weasis-Weasis.desktop
	domenu opt/weasis/lib/weasis-Dicomizer.desktop

	# Browser protocol handlers
	local urlwlpath
	for urlwlpath in "etc/opt/chrome/policies/managed/" "etc/chromium/policies/managed/"; do
		mkdir -p "${ED}"/${urlwlpath} || die
		echo '{"URLWhitelist": ["weasis://*"]}' > "${ED}"/${urlwlpath}weasis.json || die
	done

	# Helper to find the highest installed openjdk-bin >= 25
	mkdir -p "${ED}"/opt/weasis/bin || die
	cat > "${ED}"${WEASIS_JAVA_HELPER} <<'HELPER' || die
#!/bin/sh
# Find the highest installed openjdk-bin >= 25
for v in 27 26 25; do
	java="/opt/openjdk-bin-${v}/bin/java"
	[ -x "${java}" ] && echo "${java}" && exit 0
done
echo "ERROR: no openjdk-bin >= 25 found" >&2
exit 1
HELPER
	fperms a+x ${WEASIS_JAVA_HELPER}

	# Shell wrapper using system java instead of jpackage native launcher
	cat > "${ED}"/opt/weasis/bin/Weasis <<'WRAPPER' || die
#!/bin/sh
APPDIR="/opt/weasis/lib/app"
JAVA=$(/opt/weasis/bin/weasis-java) || exit 1

exec "${JAVA}" \
	-Djpackage.app.version=@PV@ \
	-splash:"${APPDIR}"/resources/images/about-round.png \
	-Dgosh.port=17179 \
	-Djavax.accessibility.assistive_technologies=org.weasis.launcher.EmptyAccessibilityProvider \
	-Djavax.accessibility.screen_magnifier_present=false \
	--add-exports java.base/sun.net.www.protocol.http=ALL-UNNAMED \
	--add-exports java.base/sun.net.www.protocol.file=ALL-UNNAMED \
	--add-exports java.base/sun.net.www.protocol.https=ALL-UNNAMED \
	--add-exports java.base/sun.net.www.protocol.ftp=ALL-UNNAMED \
	--add-exports java.base/sun.net.www.protocol.jar=ALL-UNNAMED \
	--add-exports jdk.unsupported/sun.misc=ALL-UNNAMED \
	--add-opens java.base/java.net=ALL-UNNAMED \
	--add-opens java.base/java.lang=ALL-UNNAMED \
	--add-opens java.base/java.security=ALL-UNNAMED \
	--add-opens java.base/java.io=ALL-UNNAMED \
	--add-opens java.desktop/javax.imageio.stream=ALL-UNNAMED \
	--add-opens java.desktop/javax.imageio=ALL-UNNAMED \
	--add-opens java.desktop/com.sun.awt=ALL-UNNAMED \
	-cp "${APPDIR}/weasis-launcher.jar:${APPDIR}/felix.jar" \
	org.weasis.launcher.AppLauncher \
	"$@"
WRAPPER
	sed -i "s/@PV@/${PV}/" "${ED}"/opt/weasis/bin/Weasis || die
	fperms a+x /opt/weasis/bin/Weasis

	cat > "${ED}"/opt/weasis/bin/Dicomizer <<'WRAPPER' || die
#!/bin/sh
APPDIR="/opt/weasis/lib/app"
JAVA=$(/opt/weasis/bin/weasis-java) || exit 1

exec "${JAVA}" \
	-Djpackage.app.version=@PV@ \
	-Dfelix.extended.config.properties=file:conf/dicomizer.json \
	-Dgosh.port=17179 \
	-Djavax.accessibility.assistive_technologies=org.weasis.launcher.EmptyAccessibilityProvider \
	-Djavax.accessibility.screen_magnifier_present=false \
	--add-exports java.base/sun.net.www.protocol.http=ALL-UNNAMED \
	--add-exports java.base/sun.net.www.protocol.file=ALL-UNNAMED \
	--add-exports java.base/sun.net.www.protocol.https=ALL-UNNAMED \
	--add-exports java.base/sun.net.www.protocol.ftp=ALL-UNNAMED \
	--add-exports java.base/sun.net.www.protocol.jar=ALL-UNNAMED \
	--add-exports jdk.unsupported/sun.misc=ALL-UNNAMED \
	--add-opens java.base/java.net=ALL-UNNAMED \
	--add-opens java.base/java.lang=ALL-UNNAMED \
	--add-opens java.base/java.security=ALL-UNNAMED \
	--add-opens java.base/java.io=ALL-UNNAMED \
	--add-opens java.desktop/javax.imageio.stream=ALL-UNNAMED \
	--add-opens java.desktop/javax.imageio=ALL-UNNAMED \
	--add-opens java.desktop/com.sun.awt=ALL-UNNAMED \
	-cp "${APPDIR}/weasis-launcher.jar:${APPDIR}/felix.jar" \
	org.weasis.launcher.AppLauncher \
	"$@"
WRAPPER
	sed -i "s/@PV@/${PV}/" "${ED}"/opt/weasis/bin/Dicomizer || die
	fperms a+x /opt/weasis/bin/Dicomizer
}

pkg_postinst() {
	xdg_pkg_postinst
}
