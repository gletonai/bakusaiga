# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# Blackmagic ship no source and no .deb. The Linux download is a zip containing a
# type-2 AppImage, i.e. an ELF header glued to a squashfs, so there is nothing to
# build: this ebuild unpacks the AppImage and installs the tree to /opt/davinci-resolve.
#
# Everything below that looks like installer behaviour is taken from the vendor's own
# scripts/post_install.sh inside the payload, which is the authoritative description of
# what a DaVinci Resolve install is. Where this file diverges it says so and why.
#
# The download is behind a registration form, so it cannot be fetched automatically.

EAPI=8

inherit check-reqs desktop udev xdg-utils

DESCRIPTION="Editing, visual effects, colour correction and audio post production"
HOMEPAGE="https://www.blackmagicdesign.com/products/davinciresolve"
SRC_URI="DaVinci_Resolve_${PV}_Linux.zip"
S="${WORKDIR}"

# The vendor licence file exists in ::gentoo as "all-rights-reserved".
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="-* ~amd64"
IUSE="cuda opencl panels"

# fetch: the download needs a registration form.
# mirror: the vendor forbids redistribution.
# bindist: same, and the tree is prebuilt vendor code.
# binchecks: skip the ELF checks. Everything they raise here concerns the vendor's own signed
# binaries - a relative "./" RPATH in two libraries, @loader_path build paths left behind in
# the kaldi set, null RUNPATHs - and none of it is fixable without patching that code.
# "binchecks strip" is the established pairing for a prebuilt package.
# strip: 7 GiB of signed binaries, and stripping them is a waste of I/O.
RESTRICT="fetch mirror bindist binchecks strip test"
# Paths relative to /, without the leading slash, as portage records them. The two panel
# libraries and the lib/ of runtime pieces beside them are only installed with USE=panels.
QA_PREBUILT="
	opt/davinci-resolve/*
	usr/lib*/libDaVinciPanelAPI.so
	usr/lib*/libFairlightPanelAPI.so
	usr/lib*/lib/*
"

# The tree is 7 GiB installed, and the build peaks at about 11 GiB - the 3.82 GiB the
# AppImage unpacks to plus the tree that comes out of it. Portage reports both at the end
# of a build: 10.8 GiB of build directory, 7.0 GiB of installed tree. An earlier version of
# this file claimed 14 GiB and asked for 20G, which came from summing file sizes over every
# path found in the squashfs and double-counting some of them.
CHECKREQS_DISK_BUILD="12G"
CHECKREQS_DISK_USR="8G"

RESOLVE_DIR="/opt/davinci-resolve"

# --appimage-extract always writes to squashfs-root in the working directory.
MY_PAYLOAD="${WORKDIR}/squashfs-root"

BDEPEND="
	app-arch/unzip
	dev-util/patchelf
"

# The union of three separate sets, because checking only one would be wrong. The
# payload ships 120 of bin/resolve's 138 DT_NEEDED libraries, including its own libc++
# and a complete CUDA 12.8, and the three sources of what it does NOT ship are:
#
#   - bin/resolve itself: the X11, GL, lzma, udev, uuid and OpenCL libraries.
#   - libs/plugins/platforms/libqxcb.so, the Qt xcb platform plugin: the xcb-util,
#     xkbcommon, fontconfig and freetype libraries.
#   - libraries the auxiliary applications load, above all
#     libQt6WebEngineCore.so.6 in the Control Panels Setup, which additionally needs
#     alsa, nss, nspr, expat, drm, xkbfile and Xi. Missing any of these makes that
#     application fail at load time rather than degrade.
#
# libc, libm, libstdc++ and the loader are assumed to come from the base system.
#
# virtual/libcrypt is the one entry that came from somewhere else: the three sets above
# miss it, but the bundled Apache runtime libraries (libapr-1, libaprutil-1) link
# libcrypt.so, and ::gentoo's own QA check asks for it by name - see the "Binary files
# linked to libcrypt.so" notice and bug 699422. A DT_NEEDED sweep of the entry points does
# not see it, which is a good reason not to rely on one.
#
# The two compute backends are chosen by the cuda and opencl flags, and neither drags in a
# toolkit this package does not need. Resolve ships its own CUDA 12.8 userland, so cuda
# wants only the driver that provides libcuda.so.1 - the tree's cuda dependencies are
# almost all dev-util/nvidia-cuda-toolkit, but those build against CUDA and there is
# nothing to build here. opencl takes the virtual, which supplies the ICD loader and
# nothing else; the runtime for the card is deliberately left to the user, because
# virtual/opencl already enumerates the choices in its own pkg_postinst - ROCm or Mesa's
# Rusticl for AMD, the compute runtime for Intel, and the NVIDIA driver again for NVIDIA.
# Choosing one by VIDEO_CARDS flag would be wrong twice over: video_cards_amdgpu is a
# libdrm sub-flag rather than a statement that an AMD card is in use, and forcing ROCm on
# a card it does not support is not this package's call.
#
# Note that the vendor's own CentOSUpdate RPM list, which an ebuild could be tempted to
# copy, covers only a subset of all three and omits glu, OpenCL, libXxf86vm, lzma, udev,
# uuid, zlib, nss, nspr, expat, alsa and xkbfile.
RDEPEND="
	acct-group/resolve
	app-arch/xz-utils
	dev-libs/expat
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/fontconfig
	media-libs/freetype
	media-libs/glu
	media-libs/libglvnd
	sys-apps/dbus
	sys-apps/util-linux
	virtual/libcrypt:=
	virtual/libudev
	virtual/opengl
	virtual/opencl
	virtual/zlib
	x11-libs/libICE
	x11-libs/libSM
	x11-libs/libX11
	x11-libs/libXext
	x11-libs/libXi
	x11-libs/libXxf86vm
	x11-libs/libdrm
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/libxkbfile
	x11-libs/xcb-util
	x11-libs/xcb-util-image
	x11-libs/xcb-util-keysyms
	x11-libs/xcb-util-renderutil
	x11-libs/xcb-util-wm
	cuda? ( x11-drivers/nvidia-drivers )
	opencl? ( virtual/opencl )
"

pkg_nofetch() {
	einfo "DaVinci Resolve is downloaded from a registration form, so it cannot be"
	einfo "fetched automatically. Visit"
	einfo ""
	einfo "  https://www.blackmagicdesign.com/support/family/davinci-resolve-and-fusion"
	einfo ""
	einfo "pick DaVinci Resolve and then the Linux build, and place the resulting zip in"
	einfo "your DISTDIR as"
	einfo ""
	einfo "  ${SRC_URI}"
}

pkg_pretend() {
	check-reqs_pkg_pretend
}

pkg_setup() {
	check-reqs_pkg_setup
}

src_unpack() {
	default

	cd "${WORKDIR}" || die
	local run="DaVinci_Resolve_${PV}_Linux.run"

	[[ -f ${run} ]] || die "expected ${run} inside ${SRC_URI}"

	# The extractor creates the tree with the process umask applied to it, and a first
	# install came out with every directory 0700 and the group and other bits cleared from
	# the files below them. Ask for a sane umask before unpacking; src_install puts back
	# whatever is still missing afterwards, so this is belt to that braces.
	umask 022

	# --appimage-extract needs neither FUSE nor root; it just unsquashes.
	chmod +x "${run}" || die
	"./${run}" --appimage-extract >/dev/null || die

	[[ -d ${MY_PAYLOAD} ]] || die "--appimage-extract produced no ${MY_PAYLOAD}"

	# Said loudly rather than discovered after installing 7 GiB that will not run: the
	# execute bit on the entry point is the first thing a restricted umask takes away, and
	# if it is gone here then nothing downstream can put it back.
	[[ -x ${MY_PAYLOAD}/bin/resolve ]] || ewarn \
		"bin/resolve came out of the extractor without its execute bit - if the" \
		"installed package will not run, this is why"
}

src_install() {
	local d="${ED}${RESOLVE_DIR}"

	# The GUI installer, its data file and the AppImage entry point belong to the
	# vendor's own install flow. CentOSUpdate is 22 RHEL 7 RPMs that post_install.sh
	# would yum-install on a CentOS target, and filelist.txt is the installer's own
	# manifest. None of it belongs in a package.
	rm -rf "${MY_PAYLOAD}"/{installer,installer.dat,AppRun,AppRun.desktop,CentOSUpdate,filelist.txt} || die

	# cp -a rather than doins: doins flattens everything to 0644 and there are 1108
	# vendor executables in this tree. Symlinks are preserved too.
	dodir "${RESOLVE_DIR}" || die
	cp -a "${MY_PAYLOAD}"/. "${d}"/ || die

	# That cp -a copies the source directory's own mode onto the destination as well, and
	# the AppImage extractor creates squashfs-root 0700, unsquashfs having that as its
	# default. Left alone the installed tree is untraversable, and every launcher in
	# /usr/bin is dead for anyone but root while still looking correct. post_install.sh
	# closes with a chmod 0755 on the install directory for the same reason. Everything
	# below it comes out of the archive and is already 0755, so this is the only one.
	fperms 0755 "${RESOLVE_DIR}" || die

	# The payload marks 31 files 0444 and the panel libraries 0555. A read-only
	# root-owned tree loads fine, but Resolve writes into LUT and easyDCP, and the aux
	# binaries below get rewritten, so grant the owner write access. u+rwX leaves every
	# execute bit exactly as the vendor set it.
	chmod -R u+rwX "${d}" || die

	# Then put back the group and other bits the extractor took away. It created the tree
	# under a restrictive umask, so a first install arrived with every directory 0700 and
	# the group and other bits cleared from everything beneath, which is unusable by
	# anyone but root - and being below the root directory, the fperms on that one did not
	# reach them. A umask only clears bits, so the owner's execute bits survived, and X
	# hands them on to group and other: directories and programs come out 0755, plain
	# files 0644, and the vendor's 0444 files stay read-only.
	chmod -R go+rX "${d}" || die

	tree_owner_fixup
	install_launchers "${d}"
	install_desktop_entries "${d}"
	install_menu
	install_icons "${d}"
	install_mime "${d}"

	if use panels; then
		install_panels "${d}"
	fi
}

# post_install.sh makes these 0775 and chowns them to whoever ran it, so Resolve can write
# there; it creates its own shared data directory 0777. A package has no user to chown to,
# and world-writable directories inside a root-owned tree are not something to ship, so
# they go to the resolve group instead - which upstream expects to exist anyway, since the
# same script writes GROUP="resolve" into the panel udev rule. Only LUT is in the payload;
# there is a libs/easyDCP directory, but that is the Fraunhofer SDK's data and not this.
tree_owner_fixup() {
	local d

	# LUT is in the payload rather than created, and it is one of the three directories
	# post_install.sh chowns - people keep their own LUTs in it, so it needs the group.
	fowners root:resolve "${RESOLVE_DIR}/LUT" || die
	fperms 0775 "${RESOLVE_DIR}/LUT" || die

	# The vendor's GUI installer creates these in the install tree, and Resolve writes into
	# them on first run. Without them it prints "Failed to create application support
	# directories" and exits, because /opt/davinci-resolve belongs to root and it cannot
	# make them for itself. keepdir and not dodir: portage does not install an empty
	# directory, so a dodir'd one never appears - a first install run confirmed it, .license
	# and easyDCP missing from the package's own file list while a keepdir'd sibling was
	# recorded with its .keep. keepdir leaves a .keep file behind, harmless in all of these.
	for d in .license configs DolbyVision easyDCP logs; do
		keepdir "${RESOLVE_DIR}/${d}" || die
		fowners root:resolve "${RESOLVE_DIR}/${d}" || die
		fperms 0775 "${RESOLVE_DIR}/${d}" || die
	done

	keepdir "/var/BlackmagicDesign/DaVinci Resolve" || die
	fowners root:resolve "/var/BlackmagicDesign/DaVinci Resolve" || die
	fperms 0775 "/var/BlackmagicDesign/DaVinci Resolve" || die
}

# One launcher per GUI entry point, each also the name its firejail profile is keyed on,
# so media-video/davinci-resolve-firejail can confine them individually. The desktop
# entries below call these bare names, which is what lets firecfg's /usr/local/bin shim
# put a sandbox in front of them without this package knowing anything about firejail.
install_launchers() {
	local d=$1 f cur

	dosym -r "${RESOLVE_DIR}/bin/resolve" /usr/bin/davinci-resolve
	dosym -r "${RESOLVE_DIR}/BlackmagicRAWPlayer/BlackmagicRAWPlayer" \
		/usr/bin/blackmagicraw-player
	dosym -r "${RESOLVE_DIR}/BlackmagicRAWSpeedTest/BlackmagicRAWSpeedTest" \
		/usr/bin/blackmagicraw-speedtest
	dosym -r "${RESOLVE_DIR}/DaVinci Control Panels Setup/DaVinci Control Panels Setup" \
		/usr/bin/davinci-control-panels
	dosym -r "${RESOLVE_DIR}/scripts/script.getlogs.v4" \
		/usr/bin/davinci-resolve-capture-logs
	dosym -r "${RESOLVE_DIR}/Fairlight Studio Utility/Fairlight Studio Utility" \
		/usr/bin/fairlight-studio-utility
	dosym -r "${RESOLVE_DIR}/Onboarding/DaVinci_Resolve_Welcome" \
		/usr/bin/davinci-resolve-welcome

	# Every ELF under bin/ already carries a correct DT_RPATH, so resolve and the
	# helpers need nothing, and neither does Onboarding/DaVinci_Resolve_Welcome, which
	# has its own ($ORIGIN/../libs). These five are the exception: they rely on
	# DT_RUNPATH instead, and a bare-name dlopen honours RPATH but not RUNPATH.
	# force-rpath converts the RUNPATH, and the original entries go first so their own
	# resolution is unchanged. For Fairlight Studio Utility that original entry is
	# $ORIGIN, which is where its own Qt6 libraries actually are.
	for f in \
		"BlackmagicRAWPlayer/BlackmagicRAWPlayer" \
		"BlackmagicRAWSpeedTest/BlackmagicRAWSpeedTest" \
		"DaVinci Control Panels Setup/DaVinci Control Panels Setup" \
		"DaVinci Control Panels Setup/QtWebEngineProcess" \
		"Fairlight Studio Utility/Fairlight Studio Utility"
	do
		[[ -f ${d}/${f} ]] || continue

		cur=$(patchelf --print-rpath "${d}/${f}") || die "patchelf failed on ${f}"
		[[ ${cur} == *"${RESOLVE_DIR}/libs"* ]] && continue

		# Nothing to keep must not turn into a leading colon: an empty entry in an
		# rpath list means the current directory, which is no place to look for a
		# library to load.
		if [[ -z ${cur} ]]; then
			cur="${RESOLVE_DIR}/libs"
		else
			cur="${cur}:${RESOLVE_DIR}/libs"
		fi
		patchelf --force-rpath --set-rpath "${cur}" "${d}/${f}" \
			|| die "patchelf failed on ${f}"
	done
}

# The vendor desktop files carry RESOLVE_INSTALL_LOCATION placeholders that
# post_install.sh rewrites, and name their own absolute icon paths. They are installed
# under the vendor's com.blackmagicdesign names, with the Exec line reduced to the launcher
# installed above so that PATH decides whether a sandbox gets in front of it, and with Icon
# pointed at the icon this package installs instead of at a placeholder.
#
# The Path line is dropped rather than rewritten. The vendor points it at the install tree
# because their installer leaves parts of that tree writable, but on a distribution package
# /opt/davinci-resolve belongs to root, so every one of these applications would start in a
# working directory it cannot write to. Anything done relative to the working directory then
# either fails with a permission error or, where the tree is world-writable, quietly drops
# files into a system directory. Omitting the line leaves the desktop environment's usual
# choice of the user's home.
#
# The Uninstaller entry is deliberately absent: it runs the "installer" we pruned.
install_desktop_entries() {
	local d=$1 w="${WORKDIR}/desktop"

	mkdir -p "${w}" || die

	sed -e "s:RESOLVE_INSTALL_LOCATION:${RESOLVE_DIR}:g" \
		-e "s:^Exec=.*:Exec=davinci-resolve %u:" \
		-e "s:^Icon=.*:Icon=DaVinci-Resolve:" \
		-e "/^Path=/d" \
		"${d}/share/DaVinciResolve.desktop" \
		> "${w}/com.blackmagicdesign.resolve.desktop" || die

	# This one's own output lands beside the logs it collects, so it wants no Path either.
	sed -e "s:RESOLVE_INSTALL_LOCATION:${RESOLVE_DIR}:g" \
		-e "s:^Exec=.*:Exec=davinci-resolve-capture-logs:" \
		-e "/^Path=/d" \
		"${d}/share/DaVinciResolveCaptureLogs.desktop" \
		> "${w}/com.blackmagicdesign.resolve-CaptureLogs.desktop" || die

	sed -e "s:RESOLVE_INSTALL_LOCATION:${RESOLVE_DIR}:g" \
		-e "s:^Exec=.*:Exec=davinci-control-panels:" \
		-e "s:^Icon=.*:Icon=DV_Panels:" \
		-e "/^Path=/d" \
		"${d}/share/DaVinciControlPanelsSetup.desktop" \
		> "${w}/com.blackmagicdesign.resolve-Panels.desktop" || die

	sed -e "s:RESOLVE_INSTALL_LOCATION:${RESOLVE_DIR}:g" \
		-e "s:^Exec=.*:Exec=blackmagicraw-player %f:" \
		-e "s:^Categories=.*:Categories=AudioVideo;Video;:" \
		-e "/^Path=/d" \
		"${d}/share/blackmagicraw-player.desktop" \
		> "${w}/com.blackmagicdesign.rawplayer.desktop" || die

	sed -e "s:RESOLVE_INSTALL_LOCATION:${RESOLVE_DIR}:g" \
		-e "s:^Exec=.*:Exec=blackmagicraw-speedtest %f:" \
		-e "s:^Categories=.*:Categories=AudioVideo;Video;:" \
		-e "/^Path=/d" \
		"${d}/share/blackmagicraw-speedtest.desktop" \
		> "${w}/com.blackmagicdesign.rawspeedtest.desktop" || die

	# The two the vendor ships no entry for, and so the only ones written here rather than
	# rewritten from the payload: post_install.sh installs no shortcut for either the
	# Fairlight Studio Utility or the onboarding application, and neither has an icon of its
	# own in graphics/, so both fall back to the icon this package installs for Resolve.
	cp "${FILESDIR}"/com.blackmagicdesign.resolve-Fairlight.desktop \
		"${FILESDIR}"/com.blackmagicdesign.resolve-Welcome.desktop "${w}/" || die

	domenu "${w}"/*.desktop
}

# What puts all of the above under one "DaVinci Resolve" heading in the application menu,
# rather than leaving the entries scattered through AudioVideo with everything else. The
# vendor's installer writes both halves of it, system-wide, when it runs as root: the menu
# fragment to /etc/xdg/menus/applications-merged and the directory entry it is labelled by
# to /usr/share/desktop-directories.
#
# These are its files with three changes. The icon is the theme name this package installs
# rather than an absolute path into the install tree, which is what the desktop entries
# above do with theirs. The entry for the uninstaller is gone, since this package does not
# install one, and the two launchers added above are listed so that they join the group
# rather than sitting outside it.
#
# Desktops that follow the XDG menu spec - KDE, XFCE - honour this; GNOME Shell ignores
# menu layout and shows the entries by category either way. It adds a submenu, it does not
# move the entries out of the categories they declare.
install_menu() {
	insinto /usr/share/desktop-directories
	doins "${FILESDIR}/com.blackmagicdesign.resolve.directory"

	insinto /etc/xdg/menus/applications-merged
	doins "${FILESDIR}/com.blackmagicdesign.resolve.menu"
}

# MIME types for Resolve's project files and for Blackmagic RAW. post_install.sh runs
# xdg-mime on both; the mime database is rebuilt in pkg_postinst.
install_mime() {
	local d=$1

	insinto /usr/share/mime/packages
	newins "${d}/share/resolve.xml" davinci-resolve.xml
	newins "${d}/share/blackmagicraw.xml" blackmagicraw.xml
}

# The payload names its icons <name>_<size>_<context>.png, which is exactly the layout
# needed to install them as theme icons; post_install.sh does the same through
# xdg-icon-resource. The two Blackmagic RAW entries need these by name, because unlike
# the Resolve entries their Icon= is a theme name and not an absolute path.
install_icons() {
	local d=$1 g="${d}/graphics"

	newicon -s 128 "${g}/DV_Resolve.png" DaVinci-Resolve.png
	newicon -s 128 "${g}/DV_Panels.png" DV_Panels.png

	newicon -s 256 "${g}/blackmagicraw-player_256x256_apps.png" blackmagicraw-player.png
	newicon -s 48 "${g}/blackmagicraw-player_48x48_apps.png" blackmagicraw-player.png
	newicon -s 256 "${g}/blackmagicraw-speedtest_256x256_apps.png" blackmagicraw-speedtest.png
	newicon -s 48 "${g}/blackmagicraw-speedtest_48x48_apps.png" blackmagicraw-speedtest.png

	newicon -s 256 -c mimetypes \
		"${g}/application-x-braw-clip_256x256_mimetypes.png" application-x-braw-clip.png
	newicon -s 48 -c mimetypes \
		"${g}/application-x-braw-clip_48x48_mimetypes.png" application-x-braw-clip.png
	newicon -s 256 -c mimetypes \
		"${g}/application-x-braw-sidecar_256x256_mimetypes.png" application-x-braw-sidecar.png
	newicon -s 48 -c mimetypes \
		"${g}/application-x-braw-sidecar_48x48_mimetypes.png" application-x-braw-sidecar.png

	local pair
	while read -r src name; do
		[[ -f ${g}/${src} ]] || continue
		newicon -s 128 -c mimetypes "${g}/${src}" "${name}.png"
	done <<-EOF
		DV_ResolveBin.png application-x-resolvebin
		DV_ResolveProj.png application-x-resolveproj
		DV_ResolveTimeline.png application-x-resolvetimeline
		DV_ServerAccess.png application-x-resolvedbkey
		DV_TemplateBundle.png application-x-resolvetemplatebundle
	EOF
}

# Shared libraries for Blackmagic's control surfaces, plus its udev rules. This puts
# vendor libraries into /usr/lib64 and hands group access to Blackmagic USB and hidraw
# devices, so it is behind a flag: only enable it if you own the hardware.
#
# The rules are the vendor's own with one change. It ships them MODE="0666" - the panels
# and the Editor and Speed Editor keyboards readable and writable by every process on the
# machine - while post_install.sh appends a rule of its own that names a "resolve" group.
# That group is the one this package already puts the writable directories in the install
# tree under, so the devices go to it at 0660 rather than to everyone.
#
# post_install.sh also chmods devices that happen to be attached and writes a rule for SDI
# capture hardware that is not part of this tree; this ebuild does neither. udev applies a
# rule when a device is added, so one that was plugged in under older rules keeps its old
# mode until it is replugged.
install_panels() {
	local d=$1 tmp="${WORKDIR}/dvpanel" r
	local libdir=/usr/lib64

	# post_install.sh falls back to /usr/lib for distributions that do not use lib64.
	[[ -e ${EROOT}/usr/lib64 ]] || libdir=/usr/lib

	[[ -f ${d}/share/panels/dvpanel-framework-linux-x86_64.tgz ]] || return 0

	# The tarball carries libDaVinciPanelAPI.so, libFairlightPanelAPI.so and its own
	# lib/ of clang-12 runtime pieces. post_install.sh untars it straight into
	# /usr/lib64, so the lib/ subdirectory is intentional and is reproduced here.
	mkdir -p "${tmp}" || die
	# --no-same-owner: the archive stores the vendor's build uid and gid.
	tar -xf "${d}/share/panels/dvpanel-framework-linux-x86_64.tgz" \
		-C "${tmp}" --no-same-owner || die

	exeinto "${libdir}"
	doexe "${tmp}/libDaVinciPanelAPI.so" "${tmp}/libFairlightPanelAPI.so"

	insinto "${libdir}/lib"
	doins "${tmp}"/lib/*

	# post_install.sh overwrites the clang-12 libc++ the tarball ships with the clang-20
	# one the application tree carries, which libDaVinciPanelAPI.so links against.
	cp -f "${d}"/libs/libc++*.so.1 "${ED}${libdir}/lib/" || die

	# The vendor's rule files with the world-writable modes replaced. Asserting the result
	# rather than the substitution, so that a vendor change to the wording fails the build
	# instead of quietly installing MODE="0666".
	for r in 99-BlackmagicDevices 99-ResolveKeyboardHID; do
		sed -e 's/MODE="0666"/MODE="0660", GROUP="resolve"/g' \
			"${d}/share/etc/udev/rules.d/${r}.rules" > "${tmp}/${r}.rules" || die

		grep -q 'MODE="0660", GROUP="resolve"' "${tmp}/${r}.rules" \
			|| die "${r}.rules came out without the group mode - the vendor's rule text has changed"
	done

	insinto /usr/lib/udev/rules.d
	newins "${tmp}/99-BlackmagicDevices.rules" 75-davincipanel.rules
	newins "${tmp}/99-ResolveKeyboardHID.rules" 75-davincikb.rules
}

pkg_postrm() {
	use panels && udev_reload
}

pkg_postinst() {
	xdg_icon_cache_update
	xdg_desktop_database_update
	xdg_mimeinfo_database_update

	use panels && udev_reload

	einfo "DaVinci Resolve is installed in ${RESOLVE_DIR}."
	einfo ""
	einfo "Resolve writes into directories inside its own install tree - .license, configs,"
	einfo "DolbyVision, easyDCP and logs - and into /var/BlackmagicDesign. The vendor's"
	einfo "installer chowns those to whoever ran it; a package cannot know that, so they"
	einfo "belong to the resolve group at 0775 instead. Join it, or Resolve will not be able"
	einfo "to write its configuration:"
	einfo ""
	einfo "  sudo gpasswd -a \${USER} resolve"
	einfo ""
	einfo "and log out and back in for the new membership to take effect. LUT is in the"
	einfo "group as well, since that is where your own lookup tables go."
	einfo ""
	einfo "With USE=panels the udev rules for the Blackmagic control surfaces name the same"
	einfo "group, and give the devices to it at 0660 rather than to everyone as the vendor"
	einfo "shipped them. So a panel needs that membership too, and a panel that was already"
	einfo "plugged in when the rules changed needs replugging or 'udevadm trigger': udev"
	einfo "applies a rule when a device is added, not when the rule is."
	einfo ""
	einfo "Resolve computes on the GPU, through CUDA or through OpenCL, and the use flags"
	einfo "decide which it is allowed to use:"
	einfo ""
	einfo "  USE=cuda    pulls in x11-drivers/nvidia-drivers, which is what provides"
	einfo "              libcuda.so.1. Resolve's own CUDA is bundled, so nothing else is"
	einfo "              wanted, and in particular not nvidia-cuda-toolkit."
	einfo "  USE=opencl  pulls in virtual/opencl for the ICD loader. The runtime for your"
	einfo "              card is yours to choose - ROCm or Mesa's Rusticl for AMD, the"
	einfo "              compute runtime for Intel, and the NVIDIA driver again for NVIDIA."
	einfo "              Read that virtual's pkg_postinst, or 'equery d virtual/opencl',"
	einfo "              for the current list."
	einfo ""
	einfo "With neither flag Resolve installs but has no GPU backend to compute on."
	einfo ""
	einfo "To make .drp, .drb, .drt, .drfx and .braw files open in Resolve or the Blackmagic"
	einfo "RAW Player by default, set that per user:"
	einfo "  xdg-mime default com.blackmagicdesign.resolve.desktop application/x-resolveproj"
	einfo ""
	einfo "The vendor's GUI installer, its bundled CentOS 7 RPMs and its uninstaller entry"
	einfo "are not installed; remove the package with emerge -C instead."
}
