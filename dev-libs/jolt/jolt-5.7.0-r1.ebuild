# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="A multi core friendly rigid body physics and collision detection library"
HOMEPAGE="https://github.com/jrouwe/JoltPhysics"
SRC_URI="https://github.com/jrouwe/JoltPhysics/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/JoltPhysics-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

CPU_FLAGS_X86=(sse4_1 sse4_2 f16c popcnt fma3 avx avx2 avx512f avx512vl)
IUSE="+double-precision test ${CPU_FLAGS_X86[@]/#/cpu_flags_x86_}"
RESTRICT="!test? ( test )"

CMAKE_USE_DIR="${S}/Build"

src_configure() {
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=ON
		-DDOUBLE_PRECISION=$(usex double-precision)
		-DENABLE_INSTALL=ON
		-DENABLE_ALL_WARNINGS=OFF
		-DOVERRIDE_CXX_FLAGS=OFF
		-DINTERPROCEDURAL_OPTIMIZATION=OFF
		# Jolt 5.7 ships optional hair compute shaders that need dxc; we do
		# not use them and disabling them avoids a runtime-only dependency.
		-DJPH_USE_CPU_COMPUTE=OFF
		-DJPH_USE_DX12=OFF
		-DJPH_USE_VK=OFF
		-DJPH_USE_MTL=OFF
		# The cmake eclass builds RelWithDebInfo, which does not get the
		# profiler or debug renderer. Disable them in every configuration so
		# the exported target never defines JPH_PROFILE_ENABLED or
		# JPH_DEBUG_RENDERER for Release/Debug consumers, which would then
		# fail to link against a library built without those symbols.
		-DPROFILER_IN_DEBUG_AND_RELEASE=OFF
		-DDEBUG_RENDERER_IN_DEBUG_AND_RELEASE=OFF
		-DPROFILER_IN_DISTRIBUTION=OFF
		-DDEBUG_RENDERER_IN_DISTRIBUTION=OFF
		-DUSE_SSE4_1=$(usex cpu_flags_x86_sse4_1)
		-DUSE_SSE4_2=$(usex cpu_flags_x86_sse4_2)
		-DUSE_F16C=$(usex cpu_flags_x86_f16c)
		-DUSE_LZCNT=$(usex cpu_flags_x86_popcnt)
		-DUSE_TZCNT=$(usex cpu_flags_x86_popcnt)
		-DUSE_AVX=$(usex cpu_flags_x86_avx)
		-DUSE_AVX2=$(usex cpu_flags_x86_avx2)
		-DUSE_AVX512=$(usex cpu_flags_x86_avx512f $(usex cpu_flags_x86_avx512vl) OFF)
		-DUSE_FMADD=$(usex cpu_flags_x86_fma3)
		-DTARGET_UNIT_TESTS=$(usex test)
		-DTARGET_HELLO_WORLD=OFF
		-DTARGET_PERFORMANCE_TEST=OFF
		-DTARGET_SAMPLES=OFF
		-DTARGET_VIEWER=OFF
	)

	cmake_src_configure
}

src_test() {
	cd "${BUILD_DIR}" || die
	./UnitTests || die "tests failed"
}
