# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="The moving parts of a hard-vacuum sandbox"
HOMEPAGE="https://github.com/gletonai/gravbattle"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# The game is built from the source checkout; this package installs what is
# needed to configure and run it, plus the SPICE kernels used to regenerate
# the ephemeris pack.
RDEPEND="
	>=dev-libs/jolt-5.7.0-r1[double-precision]
	>=media-libs/libsdl3-3.2.0
	media-libs/vulkan-loader
"
DEPEND="${RDEPEND}
	dev-util/vulkan-headers
	media-libs/glm
"
BDEPEND="
	>=dev-build/cmake-3.24
	>=dev-build/ninja-1.10
	media-libs/shaderc
	sci-astronomy/spice-kernels
	sci-astronomy/spice-kernels-satellites
"

src_install() {
	# Intentionally just a note: this package only pulls dependencies while
	# the game is built from the local checkout.
	cat > "${T}/README" <<-EOF || die
	gravbattle is built from the local source checkout:

	    cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
	    cmake --build build
	    ./build/gravbattle

	Runtime dependencies (Jolt, SDL3, Vulkan loader) are installed for the
	binary, the build dependencies provide CMake, Ninja, glslc and the
	Vulkan headers, and the two kernel packages supply the NAIF data the
	offline ephemeris generator needs.
	EOF
	dodoc "${T}/README"
}
