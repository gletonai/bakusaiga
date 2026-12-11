# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Meta package pulling the build and runtime dependencies for gravbattle"
HOMEPAGE="https://github.com/gletonai/gravbattle"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# The game itself is currently built from the local checkout while the
# repository is private. This package exists so a single emerge installs the
# toolchain and libraries needed to configure and run it.
RDEPEND="
	>=dev-build/cmake-3.24
	>=dev-build/ninja-1.10
	>=dev-libs/jolt-5.7.0[double-precision]
	>=media-libs/libsdl3-3.2.0
	media-libs/glm
	media-libs/shaderc
	media-libs/vulkan-loader
	dev-util/vulkan-headers
	>=sci-libs/cspice-67
	>=sci-astronomy/spice-kernels-20261211
	>=sci-astronomy/spice-kernels-satellites-20261211
"
DEPEND="${RDEPEND}"

src_install() {
	# Intentionally just a note: this package only pulls dependencies while
	# the game is built from the local checkout.
	cat > "${T}/README" <<-EOF || die
	gravbattle is currently built from the local source checkout:

	    cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
	    cmake --build build
	    ./build/gravbattle

	This package installs the toolchain, libraries and SPICE kernels needed
	to build and run it. The kernels are installed in
	/usr/share/spice/kernels.
	EOF
	dodoc "${T}/README"
}
