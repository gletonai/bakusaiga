# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# Firejail profiles for DaVinci Resolve and the auxiliary applications it ships. These
# live here rather than in media-video/davinci-resolve so the application package stays a
# plain binary install and the sandbox can be added or dropped independently.
#
# Each profile is keyed on the launcher name that the application package installs, not
# on the vendor's own binary name, so both 'firejail davinci-resolve' and a firecfg shim
# work. See pkg_postinst for making the sandbox the default for the desktop entries.

EAPI=8

DESCRIPTION="Firejail sandbox profiles for DaVinci Resolve and its auxiliary applications"
HOMEPAGE="https://www.blackmagicdesign.com/products/davinciresolve"

S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
# The application package is amd64-only, so this cannot be keyworded any wider.
KEYWORDS="-* ~amd64"

RDEPEND="
	sys-apps/firejail
	~media-video/davinci-resolve-21.1.1
"

PROFILES=(
	davinci-resolve
	blackmagicraw-player
	blackmagicraw-speedtest
	davinci-control-panels
	davinci-resolve-capture-logs
	davinci-resolve-welcome
	fairlight-studio-utility
)

# The filters a profile's "netfilter" directive can be pointed at. Resolve's is there to cut
# it off from Blackmagic deliberately; the other two have no reason to reach anywhere. One
# file per application rather than one shared: each says which application it is for, and
# loosening the rules for one of them leaves the other two alone.
NETFILTERS=(
	davinci-resolve
	blackmagicraw-player
	davinci-resolve-capture-logs
)

# Where media-video/davinci-resolve installs the tree; only used in the closing message.
RESOLVE_DIR="/opt/davinci-resolve"

src_compile() { :; }

src_install() {
	local p

	insinto /etc/firejail
	for p in "${PROFILES[@]}"; do
		newins "${FILESDIR}/${p}.profile" "${p}.profile"
		newins "${FILESDIR}/${p}.local" "${p}.local"
	done

	# Loaded only by an explicit "netfilter /etc/firejail/<name>.netfilter", which every
	# profile leaves commented out. A bare "netfilter" does not look for a file of this
	# name at all: it takes the netfilter-default setting from firejail.config, or falls
	# back to the filter built into fnetfilter. Naming the file is what makes these count.
	for p in "${NETFILTERS[@]}"; do
		newins "${FILESDIR}/${p}.netfilter" "${p}.netfilter"
	done

	# firecfg parses firecfg.d/*.conf before firecfg.config, and upstream recommends
	# putting customizations here rather than editing the latter, which belongs to
	# sys-apps/firejail. This is what tells firecfg to shim our launcher names.
	insinto /etc/firejail/firecfg.d
	newins "${FILESDIR}/davinci-resolve-firecfg.conf" "davinci-resolve.conf"
}

pkg_postinst() {
	elog "Firejail profiles installed for: ${PROFILES[*]}"
	elog ""
	elog "Sandbox an application with, for example:"
	elog "  firejail davinci-resolve"
	elog ""
	elog "The desktop entries call these same launcher names, so a bare 'davinci-resolve'"
	elog "resolves through PATH and the first match wins. To make the sandbox the default"
	elog "for menu launches, let firecfg create its shim in /usr/local/bin, which precedes"
	elog "/usr/bin:"
	elog "  sudo firecfg"
	elog ""
	elog "This package has already told firecfg which programs to consider, in"
	elog "  /etc/firejail/firecfg.d/davinci-resolve.conf"
	elog "which covers every launcher media-video/davinci-resolve puts in PATH, so nothing"
	elog "it exposes runs unjailed by default. Edit that file to narrow the list."
	elog "'sudo firecfg --clean' removes the shims again."
	elog ""
	elog "Three of them have a sandbox that can look like a bug, so know the knobs: a panel"
	elog "that is not detected is worth testing with"
	elog "  firejail --noprofile davinci-control-panels"
	elog "the log archive may be thinner than expected because"
	elog "davinci-resolve-capture-logs.profile leaves /var/log out of sight; add it to"
	elog "/etc/firejail/davinci-resolve-capture-logs.local if you need it; and when"
	elog "davinci-resolve-welcome starts Resolve for you, that Resolve inherits this sandbox,"
	elog "firejail refusing to nest, and so sees none of your media."
	elog ""
	elog "This only ever covers the launcher names. Running the application's own binaries"
	elog "by path is not sandboxed, because those names match no profile; name one"
	elog "explicitly for that:"
	elog "  firejail --profile=davinci-resolve ${RESOLVE_DIR}/bin/resolve"
	elog ""
	elog "Inside the sandbox each application gets a temporary home holding only the paths it"
	elog "needs. For Resolve that is ~/Videos and ~/Music read-only, ~/Videos/resolve-projects"
	elog "writable, and its configuration under ~/.local/share/DaVinciResolve. Everything else"
	elog "of yours is invisible to it - including footage kept outside those directories,"
	elog "which is the point of the arrangement and the thing most likely to surprise you."
	elog "Removable media is whitelisted read-only as well, so drives still work. Edit"
	elog "/etc/firejail/davinci-resolve.local to bring a path back."
	elog ""
	elog "Resolve can write only to"
	elog "  ~/Videos/resolve-projects"
	elog "so sidecar files and 'Resolve Data' folders are not created next to footage stored"
	elog "elsewhere."
	elog ""
	elog "The jail also hides raw input devices, so Blackmagic control surfaces will not"
	elog "be seen; davinci-resolve.local has the lines to change that."
}
