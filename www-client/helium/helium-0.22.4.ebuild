# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Helium pins one Chromium milestone per release; the version pair below is
# fixed by upstream's helium-chromium submodule pointer and must not drift.
CHROMIUM_PV="158.0.8127.88"
HELIUM_COMMIT="41a32da3ed31e0c4a550b7f317f5ab095deee1c9"
HELIUM_LINUX_COMMIT="4c8b8256a29290d57a5dd279c4228e770cf3904e"

PYTHON_COMPAT=( python3_{12..15} )

CHROMIUM_LANGS="af am ar bg bn ca cs da de el en-GB en-US es-419 es
	et fa fi fil fr gu he hi hr hu id it ja kn ko lt lv ml mr ms nb nl
	pl pt-BR pt-PT ro ru sk sl sr sv sw ta te th tr uk ur vi zh-CN zh-TW"

inherit check-reqs chromium-2 desktop multiprocessing pax-utils python-any-r1

DESCRIPTION="Private, fast, and honest web browser based on Chromium"
HOMEPAGE="https://helium.computer/"

SRC_URI="
	https://tarballs.imput.net/chromium-${CHROMIUM_PV}/chromium-${CHROMIUM_PV}-base.tar.zst
	https://tarballs.imput.net/chromium-${CHROMIUM_PV}/chromium-${CHROMIUM_PV}-linux-x64.tar.zst
	https://github.com/imputnet/helium/archive/${HELIUM_COMMIT}.tar.gz
		-> helium-${HELIUM_COMMIT}.tar.gz
	https://github.com/imputnet/helium-linux/archive/${HELIUM_LINUX_COMMIT}.tar.gz
		-> helium-linux-${HELIUM_LINUX_COMMIT}.tar.gz
	https://github.com/imputnet/helium-nonfree-assets/releases/download/202609082320/nonfree-search-engines-data-202609082320.tar.gz
	https://github.com/imputnet/helium-onboarding/releases/download/202610161403/helium-onboarding-202610161403.tar.gz
	https://github.com/imputnet/uBlock/releases/download/1.77.0/uBlock0_1.77.0.chromium.zip
"
S="${WORKDIR}/chromium-${CHROMIUM_PV}"

LICENSE="GPL-3 Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD BSD-2 Base64
	Boost-1.0 CC-BY-3.0 CC-BY-4.0 Clear-BSD FFT2D FTL IJG ISC LGPL-2 LGPL-2.1
	MIT MPL-1.1 MPL-2.0 Ms-PL PSF-2 SGI-B-2.0 SSLeay SunSoft Unicode-3.0
	Unicode-DFS-2015 Unlicense UoI-NCSA ZLIB libtiff openssl"
SLOT="0"
KEYWORDS="~amd64"
IUSE="ccache"

# Upstream publishes the prepared Chromium archives and the Helium trees
# outside the Gentoo mirrors.
RESTRICT="mirror"

HELIUM_SRC="${WORKDIR}/helium-${HELIUM_COMMIT}"
HELIUM_LINUX_SRC="${WORKDIR}/helium-linux-${HELIUM_LINUX_COMMIT}"

COMMON_DEPEND="
	>=app-accessibility/at-spi2-core-2.46.0:2
	app-misc/ca-certificates
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	>=dev-libs/nss-3.26
	media-fonts/liberation-fonts
	media-libs/alsa-lib
	media-libs/mesa[gbm(+)]
	net-misc/curl
	net-print/cups
	sys-apps/dbus
	sys-libs/libcap
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/libdrm
	>=x11-libs/libX11-1.5.0
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/libxshmfence
	x11-libs/pango
	x11-misc/xdg-utils
"

# Chromium is built against the Debian sysroot shipped inside the upstream
# archive, so most headers and libraries come from the tree itself. These are
# the runtime components the resulting binary links against.
DEPEND="${COMMON_DEPEND}
	media-video/pipewire
"
RDEPEND="${COMMON_DEPEND}
	media-video/pipewire
	x11-libs/gtk+:3[X]
"

BDEPEND="
	app-arch/unzip
	app-arch/zstd
	dev-lang/perl
	dev-util/gperf
	dev-vcs/git
	sys-devel/bison
	sys-devel/flex
	sys-devel/patch
	virtual/pkgconfig
	${PYTHON_DEPS}
	$(python_gen_any_dep '
		dev-python/jinja2[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		dev-python/setuptools[${PYTHON_USEDEP}]
	')
	ccache? ( dev-util/ccache )
"

# Sized for a symbol-less build tree: source (12.56 GiB) plus out/Default
# plus the install image. With upstream's symbol_level=1 the same build needs
# close to 35G and will not fit a 32G tmpfs.
CHECKREQS_DISK_BUILD="26G"
CHECKREQS_DISK_USR="1G"
CHECKREQS_MEMORY="8G"

QA_FLAGS_IGNORED="opt/helium/.*"
QA_EXECSTACK="opt/helium/.*"

python_check_deps() {
	python_has_version "dev-python/jinja2[${PYTHON_USEDEP}]" &&
	python_has_version "dev-python/pillow[${PYTHON_USEDEP}]" &&
	python_has_version "dev-python/setuptools[${PYTHON_USEDEP}]"
}

pkg_pretend() {
	check-reqs_pkg_pretend
}

pkg_setup() {
	check-reqs_pkg_setup
	python-any-r1_pkg_setup
	chromium_suid_sandbox_check_kernel_config
}

src_unpack() {
	# The Chromium archives are layers over one shared top-level directory,
	# so they cannot be unpacked independently by portage's unpack helper.
	mkdir -p "${S}" || die
	local layer
	for layer in base linux-x64; do
		tar -I zstd -xf "${DISTDIR}/chromium-${CHROMIUM_PV}-${layer}.tar.zst" \
			--strip-components=1 -C "${S}" || die "Failed to unpack ${layer} layer"
	done

	unpack "helium-${HELIUM_COMMIT}.tar.gz" \
		"helium-linux-${HELIUM_LINUX_COMMIT}.tar.gz"

	# Upstream fetches these three components from deps.ini during its own
	# build; the pruning list and the GN build both expect them in place.
	local search_engines_dir="${S}/third_party/search_engines_data/resources_internal"
	mkdir -p "${search_engines_dir}" \
		"${S}/components/helium_onboarding" \
		"${S}/third_party/ublock" || die
	tar -xzf "${DISTDIR}/nonfree-search-engines-data-202609082320.tar.gz" \
		-C "${search_engines_dir}" || die
	tar -xzf "${DISTDIR}/helium-onboarding-202610161403.tar.gz" \
		-C "${S}/components/helium_onboarding" || die
	unzip -q "${DISTDIR}/uBlock0_1.77.0.chromium.zip" -d "${WORKDIR}/ublock" || die
	cp -a "${WORKDIR}/ublock/uBlock0.chromium/." "${S}/third_party/ublock/" || die
}

src_prepare() {
	python_setup
	export PATH="${T}/bin:${PATH}"
	mkdir -p "${T}/bin" || die
	ln -sf "$(type -P "${EPYTHON}")" "${T}/bin/python3" || die

	# Remove development-only payload that upstream's own build drops as well,
	# while keeping the bundled toolchain, sysroot and code generators.
	einfo "Pruning unused binaries"
	"${EPYTHON}" "${HELIUM_SRC}/utils/prune_binaries.py" \
		--keep-build-dependencies "${S}" "${HELIUM_SRC}/pruning.list" || die

	einfo "Applying Helium and ungoogled-chromium patches"
	"${EPYTHON}" "${HELIUM_SRC}/utils/patches.py" apply \
		"${S}" "${HELIUM_SRC}/patches" "${HELIUM_LINUX_SRC}/patches" || die

	# A top-level `utils` package in site-packages (app-misc/hermes-agent
	# installs one) shadows spirv-tools' own `utils` namespace package:
	# ggt.py appends its repo root to sys.path, which loses to site-packages.
	# Search the repo root first so the codegen action finds its table modules.
	sed -i \
		-e 's|sys\.path\.append(os\.path\.dirname|sys.path.insert(0, os.path.dirname|' \
		"${S}/third_party/spirv-tools/src/utils/ggt.py" || die
	grep -q 'sys.path.insert(0, os.path.dirname' \
		"${S}/third_party/spirv-tools/src/utils/ggt.py" \
		|| die "Failed to fix the spirv-tools ggt.py import path"

	einfo "Applying domain substitution"
	"${EPYTHON}" "${HELIUM_SRC}/utils/domain_substitution.py" apply \
		-r "${HELIUM_SRC}/domain_regex.list" \
		-f "${HELIUM_SRC}/domain_substitution.list" "${S}" || die

	einfo "Applying name substitution"
	"${EPYTHON}" "${HELIUM_SRC}/utils/name_substitution.py" --sub \
		-t "${S}" --backup-path "${WORKDIR}/namesubs.tar" || die

	einfo "Applying translations"
	"${EPYTHON}" "${HELIUM_SRC}/utils/i18n_apply.py" -t "${S}" || die

	einfo "Writing Helium version information"
	"${EPYTHON}" "${HELIUM_SRC}/utils/helium_version.py" \
		--tree "${HELIUM_SRC}" \
		--platform-tree "${HELIUM_LINUX_SRC}" \
		--chromium-tree "${S}" || die

	einfo "Installing branding resources"
	"${EPYTHON}" "${HELIUM_SRC}/utils/generate_resources.py" \
		"${HELIUM_SRC}/resources/generate_resources.txt" \
		"${HELIUM_SRC}/resources" || die
	"${EPYTHON}" "${HELIUM_SRC}/utils/replace_resources.py" \
		"${HELIUM_SRC}/resources/helium_resources.txt" \
		"${HELIUM_SRC}/resources" "${S}" || die

	default
}

src_configure() {
	export HOME="${T}/home"
	export XDG_CACHE_HOME="${T}/cache"
	mkdir -p "${HOME}" "${XDG_CACHE_HOME}" || die

	mkdir -p "${S}/out/Default" || die
	# Upstream builds with symbol_level=1, which roughly doubles out/Default.
	# Portage strips the installed binaries anyway, so build without symbols;
	# that keeps the tree within a 32G build filesystem.
	sed '/^symbol_level[[:space:]]*=/d' \
		"${HELIUM_SRC}/flags.gn" "${HELIUM_LINUX_SRC}/flags.linux.gn" \
		> "${S}/out/Default/args.gn" || die
	cat >> "${S}/out/Default/args.gn" <<-EOF || die
		target_cpu = "x64"
		v8_target_cpu = "x64"
		symbol_level = 0
	EOF
	if use ccache; then
		echo 'cc_wrapper = "ccache"' >> "${S}/out/Default/args.gn" || die
	fi

	# The bundled toolchain ignores the rest of make.conf's flags, but the
	# optimisation level is worth honouring. Append it through a config that
	# is registered last, so it overrides Chromium's own -O choice.
	local optflag
	optflag=$("${EPYTHON}" - <<-'PY'
		import os, shlex
		flags = [f for f in shlex.split(os.environ.get("CFLAGS", "")) if f.startswith("-O")]
		print(flags[-1] if flags else "")
	PY
	)
	if [[ -n ${optflag} ]]; then
		{
			printf 'config("helium_opt_flags") {\n'
			printf '  cflags = [ "%s" ]\n' "${optflag}"
			printf '}\n'
		} >> "${S}/build/config/compiler/BUILD.gn" || die
		awk '
			/^default_compiler_configs = \[/ { inlist = 1 }
			inlist && /^\]/ {
				print "  \"//build/config/compiler:helium_opt_flags\","
				inlist = 0
			}
			{ print }
		' "${S}/build/config/BUILDCONFIG.gn" > "${T}/BUILDCONFIG.gn" || die
		grep -q 'compiler:helium_opt_flags' "${T}/BUILDCONFIG.gn" \
			|| die "Could not hook the optimisation flag into the GN configs"
		mv "${T}/BUILDCONFIG.gn" "${S}/build/config/BUILDCONFIG.gn" || die
	fi

	cd "${S}" || die
	./buildtools/linux64/gn gen out/Default --fail-on-unused-args || die
}

src_compile() {
	python_setup

	# The final link needs a large number of file descriptors.
	ulimit -n 2048

	export HOME="${T}/home"
	export XDG_CACHE_HOME="${T}/cache"
	export PATH="${S}/third_party/ninja:${T}/bin:${PATH}"
	export SISO_PATH="${S}/third_party/siso/cipd/siso"
	export DEPOT_TOOLS_METRICS=0 DEPOT_TOOLS_UPDATE=0

	cd "${S}" || die
	# autoninja translates -j into siso's -local_jobs, so MAKEOPTS is honoured
	# when it names a job count. Without one, siso sizes itself to the CPUs.
	local -a build_args=( -C out/Default )
	if [[ ${MAKEOPTS} == *-j* ]]; then
		build_args+=( "-j$(get_makeopts_jobs)" )
	fi
	build_args+=( chrome chromedriver )
	"${EPYTHON}" third_party/depot_tools/autoninja.py "${build_args[@]}" \
		|| die "Build failed"

	pax-mark m out/Default/helium || die
	local obj
	for obj in mksnapshot v8_context_snapshot_generator code_cache_generator; do
		if [[ -e "out/Default/${obj}" ]]; then
			pax-mark m "out/Default/${obj}"
		fi
	done
}

src_install() {
	local CHROMIUM_HOME="/opt/helium"

	exeinto "${CHROMIUM_HOME}"
	doexe out/Default/helium
	doexe out/Default/helium_crashpad_handler
	doexe out/Default/chromedriver
	# Upstream's packaging script lists these, but Chromium no longer emits
	# them; the released tarballs do not contain them either.
	if [[ -e out/Default/xdg-mime ]]; then
		doexe out/Default/xdg-mime
	fi
	if [[ -e out/Default/xdg-settings ]]; then
		doexe out/Default/xdg-settings
	fi

	insinto "${CHROMIUM_HOME}"
	doins out/Default/*.pak
	doins out/Default/*.bin
	doins out/Default/icudtl.dat
	doins out/Default/vk_swiftshader_icd.json
	(
		shopt -s nullglob
		local files=(out/Default/*.so out/Default/*.so.[0-9])
		if [[ ${#files[@]} -gt 0 ]]; then
			doins "${files[@]}"
		fi
	)

	pushd out/Default/locales > /dev/null || die
	chromium_remove_language_paks
	popd > /dev/null || die
	insinto "${CHROMIUM_HOME}/locales"
	doins out/Default/locales/*.pak

	# Some tooling and crash reports look for a binary named "chrome".
	dosym helium "${CHROMIUM_HOME}/chrome"

	# Wrapper used by the /usr/bin entry point, mirroring upstream packaging.
	cat > "${T}/helium-wrapper" <<-EOF || die
		#!/bin/sh
		CHROME_VERSION_EXTRA="gentoo"
		export CHROME_VERSION_EXTRA
		CHROME_WRAPPER="\$(readlink -f "\$0")"
		HERE="\$(dirname "\${CHROME_WRAPPER}")"
		export CHROME_WRAPPER
		export LD_LIBRARY_PATH="\${HERE}:\${HERE}/lib\${LD_LIBRARY_PATH:+:\${LD_LIBRARY_PATH}}"
		exec "\${HERE}/helium" "\$@"
	EOF
	exeinto "${CHROMIUM_HOME}"
	newexe "${T}/helium-wrapper" helium-wrapper
	dosym "${CHROMIUM_HOME}/helium-wrapper" /usr/bin/helium

	newicon -s 256 out/Default/product_logo_256.png helium.png
	domenu "${HELIUM_LINUX_SRC}/package/helium.desktop"
	insinto /usr/share/metainfo
	doins "${HELIUM_LINUX_SRC}/package/net.imput.helium.metainfo.xml"

	pax-mark m "${ED}${CHROMIUM_HOME}/helium" || die
}
