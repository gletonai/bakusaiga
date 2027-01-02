# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# Newer than ::gentoo's 1.16.4.  Basis Universal includes the BC7e scalar
# encoder (basisu_bc7e_scalar.cpp) used for high-quality BC7 output; the CLI
# tools expose BC7 through `basisu_pack -format BC7` and `basisu_image`.

EAPI=8

inherit cmake

DESCRIPTION="Basis Universal GPU texture codec (BC7/BC7e encoder tooling)"
HOMEPAGE="https://github.com/BinomialLLC/basis_universal"
SRC_URI="https://github.com/BinomialLLC/basis_universal/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

# Wuffs, fpng/miniz and the vendored zstd are bundled in the source tree;
# see LICENSES/ in the tarball.
LICENSE="Apache-2.0 BSD-2-Clause BSD-3-Clause CC0-1.0 MIT"
SLOT="0"
KEYWORDS="~amd64"

CPU_USE=(
	x86_{sse4_1,avx2}
)
IUSE="${CPU_USE[*]/#/cpu_flags_} opencl zstd"
REQUIRED_USE="cpu_flags_x86_avx2? ( cpu_flags_x86_sse4_1 )"

RDEPEND="
	opencl? ( virtual/opencl )
	zstd? ( app-arch/zstd:= )
"
DEPEND="${RDEPEND}"

RESTRICT="test"

src_configure() {
	local mycmakeargs=(
		-DBASISU_BUILD_TESTS=OFF
		-DBASISU_EXAMPLES=OFF
		-DBASISU_INSTALL=ON
		-DBASISU_STRIP=OFF
		-DBASISU_MARCH_NATIVE=OFF
		-DBASISU_OPENCL=$(usex opencl)
		-DBASISU_USE_SYSTEM_ZSTD=$(usex zstd)
		# SSE 4.1 and AVX2 are runtime-dispatched in upstream; wire Gentoo's
		# CPU_FLAGS_X86 into the compiler targets instead of assuming the host.
		-DBASISU_SSE=$(usex cpu_flags_x86_sse4_1)
		-DBASISU_AVX2=$(usex cpu_flags_x86_avx2)
	)

	cmake_src_configure
}
