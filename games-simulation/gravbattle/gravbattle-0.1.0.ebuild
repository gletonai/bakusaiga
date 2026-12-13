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
# needed to configure, build and run it.  The game links libzstd for its
# precompressed ephemeris pack and libOpenColorIO for the ACES display
# transforms, but nothing from CSPICE.
#
# The "spice" flag pulls the NAIF kernel data, the SpiceyPy wrapper (built
# against sci-libs/cspice) and the Python modules that the offline ephemeris
# generator needs.  None of it is required to build or run the game; the
# committed asset already has the ephemeris baked in.
IUSE="+spice"

RDEPEND="
	>=dev-libs/jolt-5.7.0-r1[double-precision]
	>=media-libs/libsdl3-3.2.0
	>=media-libs/opencolorio-2.6.0
	media-libs/vulkan-loader
	app-arch/zstd
	spice? (
		dev-python/spiceypy
		sci-astronomy/spice-kernels
		sci-astronomy/spice-kernels-satellites
		dev-python/numpy
		dev-python/zstandard
	)
"
DEPEND="${RDEPEND}
	dev-util/vulkan-headers
	media-libs/glm
"
BDEPEND="
	>=dev-build/cmake-3.24
	>=dev-build/ninja-1.10
	media-libs/shaderc
"

src_install() {
	# Intentionally just a note: this package only pulls dependencies while
	# the game is built from the local checkout.
	cat > "${T}/README" <<-'EOF' || die
	gravbattle is built from the local source checkout:

	    cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
	    cmake --build build
	    ./build/gravbattle

	Runtime dependencies (Jolt, SDL3, OpenColorIO, Vulkan loader, libzstd)
	are installed for the binary.  The build dependencies provide CMake,
	Ninja, glslc and the Vulkan headers; OpenColorIO's CMake package comes
	from the runtime dependency.

	With USE=spice the NAIF kernel packages, SpiceyPy and the Python modules
	needed by the offline ephemeris generator are installed.  The generator
	is then run against the installed kernels:

	    python3 -I tools/gen_moons_spice.py /usr/share/spice/kernels assets/moon_ephemeris.bin.zst

	None of this is needed to build the game or to run it with the
	committed asset.
	EOF
	dodoc "${T}/README"
}
