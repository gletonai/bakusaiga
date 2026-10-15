# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Kept in step with the Ghidra this wraps: an extension only loads when its own version
# matches the installation's.
GHIDRA_PV="12.1.4"

DESCRIPTION="Ghidra script recovering jump tables that its analysis missed"
HOMEPAGE="https://github.com/Narmjep/RecoverJumpTable"
# upstream publishes no releases and no tags, so this pins main as of 2026-07-16.
SRC_URI="https://github.com/Narmjep/RecoverJumpTable/archive/48636f4e4029939889de569f1919b0b99a8d9fcb.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/RecoverJumpTable-48636f4e4029939889de569f1919b0b99a8d9fcb"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RDEPEND="~dev-util/ghidra-${GHIDRA_PV}"

# Upstream ships a bare script, and Ghidra only finds system-wide scripts inside a module,
# so wrap it in the minimal extension layout carried in files/.
src_install() {
	local ext=/usr/share/ghidra/Ghidra/Extensions/RecoverJumpTable

	insinto "${ext}"
	doins LICENSE
	newins "${FILESDIR}/extension.properties" extension.properties
	# Ghidra takes the mere presence of Module.manifest as the mark of an installed
	# extension, and a simple one has nothing to declare, so it stays empty.
	touch "${ED}${ext}/Module.manifest" || die

	insinto "${ext}/ghidra_scripts"
	doins RecoverJumpTable.java

	sed -i "s/^version=.*/version=${GHIDRA_PV}/" "${ED}${ext}/extension.properties" || die
}
