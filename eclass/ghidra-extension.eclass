# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: ghidra-extension.eclass
# @MAINTAINER:
# Letonai Gáspár <gletonai@gmail.com>
# @SUPPORTED_EAPIS: 8
# @BLURB: Build and install a Ghidra extension from source
# @DESCRIPTION:
# Builds a Ghidra extension with the upstream-supported `buildExtension` Gradle
# task - shipped by Ghidra itself as support/buildExtension.gradle - against the
# installation of dev-util/ghidra named by GHIDRA_EXT_PV, and installs the
# resulting archive into that installation's Ghidra/Extensions directory.
#
# Extensions are compiled against the API jars of one specific Ghidra release,
# and Ghidra does not enforce the match at load time: it only offers an
# "Install Anyway" dialog, and a stale extension dies later with
# NoSuchMethodError. The dependency is therefore pinned exactly.
#
# If the extension resolves anything from Maven, the ebuild should additionally
# inherit gradle (eclass/gradle.eclass) with a GRADLE_DEPS list; this eclass then
# drives the build through egradle so those artifacts are served locally. With
# no GRADLE_DEPS the build resolves nothing and stays offline by itself.
#
# @EXAMPLE:
# @CODE
# GHIDRA_EXT_PV="12.1.4"
#
# inherit ghidra-extension
#
# DESCRIPTION="A loader for ..."
# HOMEPAGE="https://github.com/example/ghidra-loader"
# SRC_URI="https://github.com/example/ghidra-loader/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
# LICENSE="Apache-2.0"
# @CODE

case ${EAPI} in
	8) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

if [[ -z ${_GHIDRA_EXTENSION_ECLASS} ]]; then
_GHIDRA_EXTENSION_ECLASS=1

inherit edo

# @ECLASS_VARIABLE: GHIDRA_EXT_PV
# @REQUIRED
# @PRE_INHERIT
# @DESCRIPTION:
# The version of dev-util/ghidra to build against, and to pin at runtime.

# @ECLASS_VARIABLE: GHIDRA_EXT_USE
# @DEFAULT_UNSET
# @PRE_INHERIT
# @DESCRIPTION:
# USE flag dependencies to require of dev-util/ghidra, e.g. "bsim" for an
# extension that links against a module disabled in a lean Ghidra build.

# @ECLASS_VARIABLE: GHIDRA_EXT_GRADLE_SLOT
# @PRE_INHERIT
# @DESCRIPTION:
# The dev-java/gradle-bin slot to build with. Keep this in step with the Gradle
# that any GRADLE_DEPS list was harvested under, or the offline repository may
# not cover what this Gradle resolves.

# @ECLASS_VARIABLE: GHIDRA_EXT_DEP
# @OUTPUT_VARIABLE
# @DESCRIPTION:
# The dev-util/ghidra atom this extension builds against, and requires at
# runtime. Append to RDEPEND/BDEPEND when a package needs more than this.

: "${GHIDRA_EXT_GRADLE_SLOT:=9.7.0}"

# @ECLASS_VARIABLE: GHIDRA_EXT_DISTDIR
# @PRE_INHERIT
# @DESCRIPTION:
# Where buildExtension leaves its archive, relative to S. Upstream's own
# buildExtension task writes to dist/, but an extension with a hand-written one may
# differ; ghidra-mcp uses build/distributions.
: "${GHIDRA_EXT_DISTDIR:=dist}"

[[ -n ${GHIDRA_EXT_PV} ]] ||
	die "${ECLASS}: GHIDRA_EXT_PV is not set"

GHIDRA_EXT_DEP="~dev-util/ghidra-${GHIDRA_EXT_PV}${GHIDRA_EXT_USE:+[${GHIDRA_EXT_USE}]}"

RDEPEND="${GHIDRA_EXT_DEP}"
BDEPEND="
	${GHIDRA_EXT_DEP}
	app-arch/unzip
	dev-java/gradle-bin:${GHIDRA_EXT_GRADLE_SLOT}
"

EXPORT_FUNCTIONS src_prepare src_compile src_install

# @FUNCTION: ghidra-extension_src_prepare
# @DESCRIPTION:
# Drops build output committed upstream. Several extensions keep historical
# archives in dist/, so without this a dist/*.zip glob would pick a stale
# extension built for an older Ghidra instead of the one built here.
ghidra-extension_src_prepare() {
	debug-print-function ${FUNCNAME} "$@"

	default
	rm -rf "${GHIDRA_EXT_DISTDIR}" || die
}

# @FUNCTION: ghidra-extension_src_compile
# @DESCRIPTION:
# Runs the buildExtension task from the Ghidra installation.
ghidra-extension_src_compile() {
	debug-print-function ${FUNCNAME} "$@"

	export GHIDRA_INSTALL_DIR="${EPREFIX}/usr/share/ghidra"

	if declare -f egradle >/dev/null; then
		# eclass/gradle.eclass serves the artifacts in GRADLE_DEPS from a
		# repository assembled in ${T}, so nothing is resolved over the network.
		egradle buildExtension
		return
	fi

	# Nothing is declared to resolve, so Gradle reaches the network for nothing.
	export GRADLE_USER_HOME="${T}/gradle-home"
	mkdir -p "${GRADLE_USER_HOME}" || die
	export _JAVA_OPTIONS="${_JAVA_OPTIONS-} -Duser.home=${GRADLE_USER_HOME} -Djava.io.tmpdir=${T}"

	local gradle="${BROOT}/usr/bin/gradle-bin-${GHIDRA_EXT_GRADLE_SLOT}"
	[[ -x ${gradle} ]] ||
		gradle="${BROOT}/usr/share/gradle-bin-${GHIDRA_EXT_GRADLE_SLOT}/bin/gradle"
	[[ -x ${gradle} ]] ||
		die "${ECLASS}: no dev-java/gradle-bin:${GHIDRA_EXT_GRADLE_SLOT} installed"

	edo "${gradle}" --no-daemon --console=plain buildExtension
}

# @FUNCTION: ghidra-extension_src_install
# @DESCRIPTION:
# Extracts the built extension into the installation's Ghidra/Extensions.
# The archive holds a single top-level directory whose extension.properties
# sits exactly two path segments deep, which is the layout Ghidra requires; the
# Module.manifest inside it is what marks the extension installed.
ghidra-extension_src_install() {
	debug-print-function ${FUNCNAME} "$@"

	local zips=( "${GHIDRA_EXT_DISTDIR}"/*.zip )
	[[ -f ${zips[0]} ]] ||
		die "${ECLASS}: no extension archive produced in ${PWD}/${GHIDRA_EXT_DISTDIR}"

	insinto /usr/share/ghidra/Ghidra/Extensions
	unzip -q -o "${zips[0]}" -d "${ED}/usr/share/ghidra/Ghidra/Extensions" || die
}

fi
