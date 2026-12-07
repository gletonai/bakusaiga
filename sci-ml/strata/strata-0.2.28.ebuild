# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
#
# Based on the sci-ml/strata ebuild from the ruizhi-overlay by Ruizhi Zhong.

EAPI=8

# dev-python/textual (the terminal's launch screens) supports 3.13 and 3.14 only.
PYTHON_COMPAT=( python3_{13..14} )
PYTHON_REQ_USE="ssl(+)"
# Upstream builds the engine with CMAKE_BUILD_TYPE=Release (-O3, no -g) and expects that: the binary is
# packaged with a SHA-256 manifest, so it is not stripped after src_install, and a RelWithDebInfo build
# would double the installed size of something Portage cannot shrink.
CMAKE_BUILD_TYPE=Release
# Strata's HIP backend needs the ROCm 7 wave32 compiler stack (gfx1103, gfx115x and gfx120x targets).
ROCM_VERSION="7.0"

inherit cmake cuda multiprocessing python-single-r1 rocm toolchain-funcs

# Up to 0.2.15 the engine built ggml from a llama.cpp checkout pinned in third_party/ggml/VERSION.txt,
# which this ebuild carried as a second distfile. 0.2.16 vendors the very same llama.cpp commit
# (3cf03257f219afbe7334045ff7c6a06ac68c627d) as engine/third_party/strata-ggml, and the picture reader
# became Strata's own tower with no llama.cpp or ggml inside, so the tarball builds offline on its own.

DESCRIPTION="Inference engine and terminal for Qwen3.8-Flash-Next and Qwen3.6-35B-A3B"
HOMEPAGE="https://github.com/Niko1221/Strata"
SRC_URI="https://github.com/Niko1221/Strata/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/Strata-${PV}"
# Upstream moved the engine, the terminal and its build helpers into their own top-level folders.
ENGINE_S="${S}/engine"
TERMINAL_S="${S}/terminal"
# cmake.eclass looks for CMakeLists.txt in ${S}; since 0.2.16 the top-level project is engine/CMakeLists.txt,
# so point both the configure and the patch hook at it. Without this, src_prepare dies on "Unable to find
# CMakeLists.txt" before anything is built.
CMAKE_USE_DIR="${ENGINE_S}"

# The terminal installs data/dflash2-tuned, which is Apache-2.0.
LICENSE="MIT Apache-2.0"
SLOT="0"
# ~arm64 (the DGX Spark builds) is left out until someone has merged this there: the engine, the
# reader and the component platform key are all in place, but nothing has run it on that hardware.
KEYWORDS="~amd64"
# hy4, inkling, ling32 and qwen4 build the shape engines of the model families the terminal's
# catalogue offers beside the two Qwen families (components strata-hy4, strata-inkling,
# strata-ling32 and strata-q4-lite under <components>/shapes/).
#
# The CUDA device code is chosen per compute capability with the cuda_sm_* flags: the engine
# needs sm_75 or newer, and 75, 86, 89 and 120 are what upstream's release grid validates.
# With cuda and no cuda_sm_* flag the build is "native" (this machine's cards); otherwise the
# selected capabilities are filtered against what the installed toolkit can target. Neither
# cuda nor hip is on by default; exactly one backend must be selected.
CUDA_SM_TARGETS=( 75 80 86 89 90 100 120 )
CUDA_SM_FLAGS=( "${CUDA_SM_TARGETS[@]/#/cuda_sm_}" )
IUSE="cuda hip +terminal +vision +hy4 +inkling +ling32 +qwen4 ${CUDA_SM_FLAGS[*]}"
REQUIRED_USE="
	^^ ( cuda hip )
	${CUDA_SM_FLAGS[*]/%/? ( cuda )}
	hip? ( ${ROCM_REQUIRED_USE} )
	terminal? ( ${PYTHON_REQUIRED_USE} )
"
# The engine component records the SHA-256 of every file and the terminal verifies it at every start;
# stripping (or splitdebug) after src_install would break that check.
RESTRICT="strip"

# The engine links its GPU libraries at run time, so the toolkit and the ROCm stack stay in RDEPEND;
# only their headers are a build-time need.
CUDA_DEP="dev-util/nvidia-cuda-toolkit"
# hy4 pulls in app-arch/zstd because strata-hy4 links the system zstd; the other component
# programs (ling32, q4lite, inkling2) link the vendored decoder instead.
CDEPEND="
	cuda? (
		${CUDA_DEP}:=
		x11-drivers/nvidia-drivers
	)
	hip? (
		dev-util/hip:=
		dev-util/rocminfo
		dev-util/rocm-smi
		sci-libs/hipBLAS[${ROCM_USEDEP}]
		sci-libs/hipBLASLt[${ROCM_USEDEP}]
		sci-libs/rocBLAS[${ROCM_USEDEP}]
	)
	hy4? ( app-arch/zstd )
	terminal? (
		$(python_gen_cond_dep '
			dev-python/jinja2[${PYTHON_USEDEP}]
			>=dev-python/numpy-2.5.3[${PYTHON_USEDEP}]
			>=dev-python/pillow-13[${PYTHON_USEDEP}]
			dev-python/psutil[${PYTHON_USEDEP}]
			>=dev-python/pyyaml-6.0.3[${PYTHON_USEDEP}]
			>=dev-python/regex-2026.9.10[${PYTHON_USEDEP}]
			>=dev-python/requests-2.34.2[${PYTHON_USEDEP}]
			>=dev-python/rich-14[${PYTHON_USEDEP}]
			dev-python/textual[${PYTHON_USEDEP}]
			>=dev-python/tqdm-4.70.1[${PYTHON_USEDEP}]
			>=dev-python/truststore-0.10.5[${PYTHON_USEDEP}]
			>=dev-python/zstandard-0.25[${PYTHON_USEDEP}]
		')
	)
"
DEPEND="
	${CDEPEND}
	cuda? ( ${CUDA_DEP}:= )
"
RDEPEND="
	${CDEPEND}
	${PYTHON_DEPS}
"
# hipcc is the only compiler that accepts the engine's .cu sources; the terminal is plain Python.
BDEPEND="
	hip? (
		dev-util/hip
		dev-build/rocm-cmake
	)
	terminal? ( ${PYTHON_DEPS} )
"

PATCHES=(
	"${FILESDIR}/redact-portage-managed.patch"
	# The usage text is a fprintf() format string; "3% slower" is read as a
	# %s conversion with no argument, which the compiler reports and which is
	# undefined behaviour when the help is printed.
	"${FILESDIR}/strata-0.2.28-usage-percent.patch"
)

src_prepare() {
	# cmake_src_prepare applies PATCHES and then eapply_user, which Portage requires of every
	# src_prepare(). The patch makes `strata install` and `strata update` refuse under Portage.
	cmake_src_prepare
}

pkg_setup() {
	use terminal && python-single-r1_pkg_setup
}

# The CUDA capabilities the engine is compiled for. Precedence:
#
#   1. CUDAARCHS - the standard CMake/CUDA variable, read here as an explicit override
#      (set it per package in /etc/portage/env/sci-ml/strata + package.env);
#   2. the cuda_sm_* USE flags (the overlay also declares a CUDA_SM USE_EXPAND group);
#   3. neither - "native": the cards in this machine, resolved here rather than by CMake.
#
# USE-selected flags are filtered against what the installed toolkit can target
# (nvcc --list-gpu-arch, toolkit metadata, not a query of the GPUs). An explicit CUDAARCHS
# is kept as given, with a warning if nvcc does not list it.
cuda_sm_selected() {
	local t
	for t in "${CUDA_SM_TARGETS[@]}"; do
		use "cuda_sm_${t}" && echo "${t}"
	done
}

cuda_toolkit_archs() {
	nvcc --list-gpu-arch 2>/dev/null \
		| sed -n 's/^compute_\([0-9][0-9a-z]*\)$/\1/p' \
		| paste -sd' ' -
}

# A bare architecture means real and virtual, as CMake documents: "8.9", "sm_89", "89"
# -> "89 both". "-real" selects the cubin only, "-virtual" the PTX only. "+PTX" is
# PyTorch's spelling of "both".
_cuda_normalize_arch() {
	local a=$1 kind=both
	if [[ ${a} == *+[Pp][Tt][Xx] ]]; then
		a=${a%+*}
	elif [[ ${a} == *-virtual ]]; then
		kind=virtual
		a=${a%-virtual}
	elif [[ ${a} == *-real ]]; then
		kind=real
		a=${a%-real}
	fi
	a=${a#sm_}
	a=${a#compute_}
	a=${a/./}
	[[ ${a} =~ ^[0-9]+[a-z]?$ ]] || die "CUDAARCHS: '${1}' is not a CUDA architecture"
	echo "${a} ${kind}"
}

# all-major: one real architecture per major version, the baseline one, which is what
# nvcc -arch=all-major picks: 75, 80, 90, 100, 110, 120 on CUDA 13.4.
_cuda_first_per_major() {
	local -A best=()
	local a maj
	for a in "$@"; do
		[[ ${a} =~ ^[0-9]+$ ]] || continue
		if (( ${#a} == 3 )); then maj=${a:0:2}; else maj=${a:0:1}; fi
		if [[ -z ${best[${maj}]} ]] || (( a < best[${maj}] )); then
			best[${maj}]=${a}
		fi
	done
	for maj in $(printf '%s\n' "${!best[@]}" | sort -n); do
		echo "${best[${maj}]}"
	done
}

# "native": build for the cards in this machine. The cards are resolved here (CMake's own
# "native" runs the same query, which fails in the Portage sandbox), and both the cubin and
# the PTX are recorded, as CMake does for a bare architecture.
_cuda_native_archs() {
	local caps n
	local -a nums=() real=() virt=() pkg=() cmake=()
	caps=$(__nvcc_device_query 2>/dev/null) || caps=
	[[ -n ${caps} ]] || caps=$(nvidia-smi --query-gpu=compute_cap --format=csv,noheader 2>/dev/null | tr -d '.')
	[[ -n ${caps} ]] || die "no CUDA architecture is selected and this machine's GPU could not be \
queried; set CUDAARCHS or enable a cuda_sm_* flag"
	mapfile -t nums < <(printf '%s\n' "${caps}" | tr -s '[:space:]' '\n')
	for n in "${nums[@]}"; do
		[[ -n ${n} ]] || continue
		real+=( "${n}" )
		virt+=( "${n}" )
		pkg+=( "sm_${n}" "compute_${n}" )
	done
	[[ ${#real[@]} -gt 0 ]] || die "the GPU query returned no compute capability"
	for n in "${real[@]}"; do
		cmake+=( "${n}-real" )
	done
	for n in "${virt[@]}"; do
		cmake+=( "${n}-virtual" )
	done
	local IFS=';'
	_STRATA_CUDA_ARCHS="${cmake[*]}"
	_STRATA_CUDA_PACKAGE_ARCHS=( "${pkg[@]}" )
	_STRATA_CUDA_NATIVE=1
}

# "all" / "all-major": pass the CMake value through and record the real architectures nvcc
# compiles for, plus the highest-major PTX CMake/nvcc add.
_cuda_special_manifest() {
	local mode=$1 a top
	local -a all=() nums=() pkg=()
	mapfile -t all < <(cuda_toolkit_archs | tr ' ' '\n')
	[[ ${#all[@]} -gt 0 ]] || die "nvcc --list-gpu-arch returned nothing for CUDAARCHS=${mode}"
	top=$(printf '%s\n' "${all[@]}" | sort -n | tail -n 1)
	if [[ ${mode} == all-major ]]; then
		mapfile -t nums < <(_cuda_first_per_major "${all[@]}")
	else
		nums=( "${all[@]}" )
	fi
	for a in "${nums[@]}"; do
		pkg+=( "sm_${a}" )
	done
	pkg+=( "compute_${top}" )
	_STRATA_CUDA_PACKAGE_ARCHS=( "${pkg[@]}" )
}

# Resolve the selection once. _STRATA_CUDA_ARCHS is the CMake value,
# _STRATA_CUDA_PACKAGE_ARCHS the concrete values for the component manifest. Called directly
# from src_configure so Portage saves both for the later phases.
_cuda_resolve() {
	[[ -n ${_STRATA_CUDA_ARCHS} ]] && return 0

	local -a tokens=() real=() virt=() pkg=() real2=() virt2=() pkg2=() cmake=()
	local t n kind supported
	local -A seen=()

	if [[ -n ${CUDAARCHS} ]]; then
		if [[ -n $(cuda_sm_selected) ]]; then
			ewarn "CUDAARCHS is set; ignoring the cuda_sm_* USE flags"
		fi
		case ${CUDAARCHS} in
			native)
				_cuda_native_archs
				return 0 ;;
			all|all-major)
				_cuda_special_manifest "${CUDAARCHS}"
				_STRATA_CUDA_ARCHS=${CUDAARCHS}
				return 0 ;;
			*)
				mapfile -t tokens < <(printf '%s\n' "${CUDAARCHS}" | tr -s ' ;,' '\n') ;;
		esac
		[[ ${#tokens[@]} -gt 0 ]] || die "CUDAARCHS='${CUDAARCHS}' names no CUDA architecture"
		supported=$(cuda_toolkit_archs)
		for t in "${tokens[@]}"; do
			n= kind=
			read -r n kind < <(_cuda_normalize_arch "${t}")
			[[ -n ${n} && -n ${kind} ]] || die "CUDAARCHS: cannot parse '${t}'"
			if [[ -n ${supported} ]] && ! has "${n}" ${supported}; then
				ewarn "CUDAARCHS: ${n} is not listed by nvcc --list-gpu-arch; keeping it as given"
			fi
			case ${kind} in
				virtual)
					virt+=( "${n}" )
					pkg+=( "compute_${n}" ) ;;
				both)
					real+=( "${n}" )
					virt+=( "${n}" )
					pkg+=( "sm_${n}" "compute_${n}" ) ;;
				*)
					real+=( "${n}" )
					pkg+=( "sm_${n}" ) ;;
			esac
		done
	else
		mapfile -t tokens < <(cuda_sm_selected)
		if [[ ${#tokens[@]} -eq 0 ]]; then
			_cuda_native_archs
			return 0
		fi
		supported=$(cuda_toolkit_archs)
		if [[ -z ${supported} ]]; then
			ewarn "nvcc --list-gpu-arch returned nothing; using the cuda_sm_* flags unfiltered"
		fi
		for n in "${tokens[@]}"; do
			if [[ -n ${supported} ]] && ! has "${n}" ${supported}; then
				ewarn "cuda_sm_${n} is not supported by the installed CUDA toolkit; dropping it"
				continue
			fi
			real+=( "${n}" )
			pkg+=( "sm_${n}" )
		done
		[[ ${#real[@]} -gt 0 ]] || die "none of the enabled cuda_sm_* flags is supported by the installed CUDA toolkit"
		# the newest selected capability also gets PTX, as upstream's release builds do
		n=${real[-1]}
		virt+=( "${n}" )
		pkg+=( "compute_${n}" )
	fi

	for t in "${real[@]}"; do
		[[ -n ${seen[r:${t}]} ]] && continue
		seen[r:${t}]=1
		real2+=( "${t}" )
	done
	for t in "${virt[@]}"; do
		[[ -n ${seen[v:${t}]} ]] && continue
		seen[v:${t}]=1
		virt2+=( "${t}" )
	done
	for t in "${pkg[@]}"; do
		[[ -n ${seen[p:${t}]} ]] && continue
		seen[p:${t}]=1
		pkg2+=( "${t}" )
	done

	for t in "${real2[@]}"; do
		cmake+=( "${t}-real" )
	done
	for t in "${virt2[@]}"; do
		cmake+=( "${t}-virtual" )
	done
	local IFS=';'
	_STRATA_CUDA_ARCHS="${cmake[*]}"
	_STRATA_CUDA_PACKAGE_ARCHS=( "${pkg2[@]}" )
}

# The CMake value: "75-real;89-real;89-virtual", or "native".
cuda_architectures() {
	_cuda_resolve
	echo "${_STRATA_CUDA_ARCHS}"
}

# The plain capability numbers for q4lite; "native" is passed through as CMake understands it.
cuda_arch_numbers() {
	local archs a out=()
	archs=$(cuda_architectures)
	case ${archs} in
		native|all|all-major)
			echo "${archs}"
			return ;;
	esac
	for a in ${archs//;/ }; do
		a=${a%%-*}
		[[ " ${out[*]} " == *" ${a} "* ]] || out+=( "${a}" )
	done
	local IFS=';'
	echo "${out[*]}"
}

# The concrete sm_*/compute_* values the component manifest records.
cuda_package_archs() {
	_cuda_resolve
	[[ ${#_STRATA_CUDA_PACKAGE_ARCHS[@]} -gt 0 ]] || die "no CUDA architecture to record in the component manifest"
	printf '%s\n' "${_STRATA_CUDA_PACKAGE_ARCHS[@]}"
}

# The component's platform key, as strata_control.targets.host_platform() spells it: the terminal
# only starts a package whose platform matches this machine.
engine_platform() {
	case $(tc-arch) in
		amd64)  echo "linux-x86_64" ;;
		arm64)  echo "linux-aarch64" ;;
		*)      die "${CATEGORY}/${PN} has no engine platform for $(tc-arch)" ;;
	esac
}

engine_version() {
	local ver
	# Upstream's project() line in engine/CMakeLists.txt carries the engine build number, not PV.
	# A second project() line does not exist, but take the first anyway.
	ver=$(sed -n 's/^[[:space:]]*project([^)]*VERSION[[:space:]]*\([0-9][0-9.]*\).*/\1/p' \
		"${ENGINE_S}/CMakeLists.txt" | head -n 1)
	[[ -n ${ver} ]] || die "could not read the engine version from engine/CMakeLists.txt"
	echo "${ver}"
}

src_configure() {
	local mycmakeargs=(
		-DSTRATA_BUILD_TESTS=OFF
		# upstream's release engine is portable: an AVX2 baseline instead of whatever CPU compiled it
		-DSTRATA_PORTABLE=ON
		# 0.2.25's package_engine.py (tools/packaging/elf_check.py) refuses a binary whose RUNPATH names a
		# build-machine folder such as the CUDA toolkit's; the component layout resolves its libraries
		# beside the binary, so the install RPATH is $ORIGIN, exactly as upstream's packaging scripts pass it.
		-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON
		-DCMAKE_SKIP_BUILD_RPATH=OFF
		'-DCMAKE_INSTALL_RPATH=$ORIGIN'
	)
	# 0.2.16 keeps ggml in engine/third_party/strata-ggml and gives the reader no llama.cpp at all, so
	# -DSTRATA_GGML_DIR is left unset: it is the override for a llama.cpp checkout, not a requirement.
	# The strata binary runs both Flash-Next and Qwen3.6, selecting the latter's engine path from the
	# GGUF architecture, so the separate strata-q36 wrapper is not needed in the component.
	#
	# The other model families run on shape engines, separate programs packaged as their own components
	# under components/shapes/<shape>/ (strata_control/shape_engine.py):
	#   hy4     -> strata-hy4     (engine/src/hy4flash, target behind STRATA_BUILD_HY4, CUDA or HIP)
	#   inkling -> strata-inkling (engine/src/inkling2, target ON by default, CUDA or HIP)
	#   ling32  -> strata-ling32  (engine/src/ling32, its own CMake project, CUDA or HIP)
	#   qwen4   -> strata-q4-lite (TWO programs: the main engine rebuilt at the q4_lite geometry for the
	#              GGUF build, plus the standalone host of engine/src/q4lite for the .strata tiers)
	# STRATA_BUILD_SPLIT (the sFNX split engine, OFF) stays off.
	mycmakeargs+=(
		-DSTRATA_BUILD_HY4=$(usex hy4)
		-DSTRATA_BUILD_INKLING=$(usex inkling)
		-DSTRATA_BUILD_INKLING2=$(usex inkling)
	)

	if use hip; then
		# cmake/hip_backend.cmake refuses every architecture it does not know, so the list comes from
		# the eclass's USE_EXPAND and never from a probe of the build host.
		mycmakeargs+=(
			-DSTRATA_ENABLE_CUDA=OFF
			-DSTRATA_ENABLE_HIP=ON
			-DCMAKE_HIP_ARCHITECTURES="$(get_amdgpu_flags)"
		)
		export ROCM_TARGET_LST="${T}/rocm-targets.lst"
		printf '%s\n' "${AMDGPU_TARGETS[@]}" > "${ROCM_TARGET_LST}" || die
		rocm_add_sandbox
	elif use cuda; then
		# A native build asks the driver which cards exist; grant the device nodes first.
		cuda_add_sandbox -w
		addpredict "/dev/char/"
		# Resolve in this shell (not a command substitution) so Portage saves the values
		# for src_compile and src_install.
		_cuda_resolve
		local strata_cuda_archs
		strata_cuda_archs=$(cuda_architectures)
		[[ -n ${strata_cuda_archs} ]] || die "no usable CUDA architecture (see the cuda_sm_* warnings)"
		mycmakeargs+=(
			-DSTRATA_ENABLE_CUDA=ON
			-DSTRATA_ENABLE_HIP=OFF
			# upstream's release default: no llama.cpp MMQ prompt kernels, Strata's own instead
			# (-DSTRATA_MMQ and -DSTRATA_PREFILL_MMQ left the tree in 0.2.16, with llama.cpp's ggml-cuda)
			-DCMAKE_CUDA_ARCHITECTURES="${strata_cuda_archs}"
			# the Hy4-Flash GGUF builds (SQ-64/SQ-96/SQ-128) run inside the main engine with this;
			# upstream's own release script (tools/packaging/build_cuda_linux.sh) turns it on
			-DSTRATA_BUILD_HY4_FLASH=$(usex hy4)
		)
		local -x CUDAHOSTCXX="$(cuda_gccdir)"
		# nvcc's host compiler is the newest GCC that CUDA supports, which can be older than the
		# default. Build every C and C++ object with it: otherwise the link mixes its libstdc++
		# with the default GCC's headers and fails on symbols only the newer library has.
		local -x CC="${CUDAHOSTCXX}/gcc" CXX="${CUDAHOSTCXX}/g++"
	fi

	# The architecture list the component manifest records: computed once here, from the same
	# selection CMake was given (USE flags or CUDAARCHS, and resolved from the device for a native
	# build), so src_install never has to look at the machine again.
	package_archs=()
	if use hip; then
		package_archs=( "${AMDGPU_TARGETS[@]}" )
	elif use cuda; then
		mapfile -t package_archs < <(cuda_package_archs)
		[[ ${#package_archs[@]} -gt 0 ]] || die "could not determine the CUDA architectures for the component manifest"
	fi

	# compile_qwen4() reconfigures the same project at the q4_lite geometry; it must get exactly
	# these arguments, so they are kept for it.
	STRATA_ENGINE_CMAKE_ARGS=( "${mycmakeargs[@]}" )

	cmake_src_configure
}

# A direct configure+build of one of the standalone component projects (ling32, q4lite) or of the
# engine at another geometry, the way upstream's packaging scripts do it: cmake_src_configure() would
# reuse BUILD_DIR, so these are invoked directly with the same compiler setup as the engine build.
component_cmake_build() {
	local src="$1" build="$2" target="$3"
	shift 3

	local -x CMAKE_BUILD_TYPE=Release
	if use cuda; then
		local -x CUDAHOSTCXX="$(cuda_gccdir)"
		# the same GCC as the engine (see src_configure)
		local -x CC="${CUDAHOSTCXX}/gcc" CXX="${CUDAHOSTCXX}/g++"
		cuda_add_sandbox -w
		addpredict "/dev/char/"
	else
		export ROCM_TARGET_LST="${T}/rocm-targets-${target}.lst"
		printf '%s\n' "${AMDGPU_TARGETS[@]}" > "${ROCM_TARGET_LST}" || die
		rocm_add_sandbox
	fi

	cmake -S "${src}" -B "${build}" -G Ninja "$@" || die "configuring ${target} failed"
	cmake --build "${build}" --target "${target}" -j "$(makeopts_jobs)" \
		|| die "building ${target} failed"
}

# The picture reader, terminal/tools/vision/strata-vision: its own CMake project. Up to 0.2.15 it
# linked llama.cpp's mtmd beside the engine's ggml; since 0.2.16 it is Strata's own vision tower
# (tools/vision/own) and builds no llama.cpp or ggml at all. It is built for the same architectures as
# the engine on purpose: a reader carried over from another build dies with "device kernel image is
# invalid" on a card the engine itself handles (#3669), and package_engine.py refuses such a package.
#
# A CUDA build has one reader, strata-vision, which reads on the GPU when started with --gpu and on the
# CPU otherwise. A HIP build has two, exactly as upstream's own packaging ships them: the CPU reader
# strata-vision, which starts on every PC, and strata-vision-hip for the card, which the terminal
# prefers when the HIP runtime loads.
#
# The HIP project renames its single target to strata-vision-hip, so the two readers come from two
# configure runs of the same project (upstream's packaging/build_hip_linux.sh does the same): one with
# the HIP backend on, one with it off.
build_vision_project() {
	local build="$1"
	shift

	# A second configure of a second project: cmake_src_configure() would reuse BUILD_DIR, so this one
	# is invoked directly, the way upstream's packaging/build_*.sh does it.
	local -x CMAKE_BUILD_TYPE=Release
	if use cuda; then
		local -x CUDAHOSTCXX="$(cuda_gccdir)"
		# the same GCC as the engine (see src_configure)
		local -x CC="${CUDAHOSTCXX}/gcc" CXX="${CUDAHOSTCXX}/g++"
	fi

	# -DSTRATA_PORTABLE=ON keeps the reader on an AVX2 baseline, like the engine, instead of the build
	# host's instruction set. No LLAMA_DIR is passed: since 0.2.16 the reader is Strata's own vision tower
	# (tools/vision/own) and the option only reaches the llama.cpp-backed test oracles.
	cmake -S "${TERMINAL_S}/tools/vision" -B "${build}" -G Ninja \
		-DCMAKE_BUILD_TYPE=Release \
		-DSTRATA_PORTABLE=ON \
		"$@" || die "configuring strata-vision (${build##*/}) failed"

	cmake --build "${build}" --target strata-vision -j "$(makeopts_jobs)" \
		|| die "building strata-vision (${build##*/}) failed"
}

compile_vision() {
	local -a archargs=()

	if use hip; then
		export ROCM_TARGET_LST="${T}/rocm-targets-vision.lst"
		printf '%s\n' "${AMDGPU_TARGETS[@]}" > "${ROCM_TARGET_LST}" || die
		rocm_add_sandbox
		archargs=(
			-DSTRATA_VISION_HIP=ON
			-DSTRATA_VISION_HIP_ARCHS="$(get_amdgpu_flags)"
			-DCMAKE_HIP_COMPILER="$(hipconfig -l)/clang++"
		)
	elif use cuda; then
		archargs=( -DSTRATA_VISION_CUDA=ON )
		# The reader is built for the same architectures as the engine: a reader without code for the
		# card dies where the engine runs (#3669), and package_engine.py refuses such a package.
		_cuda_resolve
		local strata_cuda_archs
		strata_cuda_archs=$(cuda_architectures)
		[[ -n ${strata_cuda_archs} ]] || die "no usable CUDA architecture (see the cuda_sm_* warnings)"
		archargs+=( -DCMAKE_CUDA_ARCHITECTURES="${strata_cuda_archs}" )
	fi

	if use cuda; then
		cuda_add_sandbox -w
		addpredict "/dev/char/"
	fi

	build_vision_project "${WORKDIR}/vision_build" ${archargs[@]+"${archargs[@]}"}

	if use hip; then
		# the CPU fallback: the same project with no GPU backend at all
		build_vision_project "${WORKDIR}/vision_build_cpu" -DSTRATA_VISION_HIP=OFF
	fi
}

# The Ling-3.2-Air engine, engine/src/ling32: a standalone CMake project (STRATA_BUILD_LING32 only
# add_subdirectory()s it). Mirrors upstream's tools/packaging/ling32/build_linux.sh: vendored zstd (a
# release package must not need libzstd.so.1), $ORIGIN RPATH, and for CUDA the engine's architectures
# as -real plus the last one as -virtual PTX.
compile_ling32() {
	local -a args=(
		-DCMAKE_BUILD_TYPE=Release
		-DLING32_VENDORED_ZSTD=ON
		-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON
		-DCMAKE_SKIP_BUILD_RPATH=OFF
		'-DCMAKE_INSTALL_RPATH=$ORIGIN'
	)
	if use cuda; then
		# cuda_architectures() already carries the -virtual PTX entry for the last target.
		_cuda_resolve
		local strata_cuda_archs
		strata_cuda_archs=$(cuda_architectures)
		[[ -n ${strata_cuda_archs} ]] || die "no usable CUDA architecture (see the cuda_sm_* warnings)"
		args+=( -DLING32_CUDA=ON "-DLING32_CUDA_ARCH=${strata_cuda_archs}" )
	else
		args+=( -DLING32_HIP=ON "-DLING32_HIP_ARCH=$(get_amdgpu_flags)" )
	fi
	component_cmake_build "${ENGINE_S}/src/ling32" "${WORKDIR}/ling32_build" strata-ling32 "${args[@]}"
}

# The Qwen4-35B-A3B component holds two programs (strata_control/qwen4_family.py):
#   strata          the main engine rebuilt at the q4_lite geometry, for the Unsloth GGUF build
#   strata-q4-lite  the standalone host of the .strata Compact/Balanced/Ultra tiers
# engine/CMakeLists.txt builds neither at the q4_lite geometry nor the host, so both come from their
# own configure runs, mirroring tools/packaging/build_cuda_linux.sh's SHAPE=q4_lite path.
compile_qwen4() {
	local rpath=(
		-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON
		-DCMAKE_SKIP_BUILD_RPATH=OFF
		'-DCMAKE_INSTALL_RPATH=$ORIGIN'
	)

	# the GGUF engine: the same project and arguments as the main build, at the q4_lite geometry
	component_cmake_build "${ENGINE_S}" "${WORKDIR}/q4lite_engine_build" strata \
		"${STRATA_ENGINE_CMAKE_ARGS[@]}" "${rpath[@]}" -DSTRATA_GEOMETRY=q4_lite

	# the .strata host: its own project; it takes plain architecture numbers
	local -a args=(
		-DCMAKE_BUILD_TYPE=Release
		-DQ4LITE_VENDORED_ZSTD=ON
		"${rpath[@]}"
	)
	if use cuda; then
		_cuda_resolve
		args+=( "-DQ4LITE_CUDA_ARCH=$(cuda_arch_numbers)" )
	else
		args+=( -DQ4LITE_HIP=ON "-DQ4LITE_HIP_ARCH=$(get_amdgpu_flags)" )
	fi
	component_cmake_build "${ENGINE_S}/src/q4lite" "${WORKDIR}/q4lite_host_build" strata-q4-lite "${args[@]}"
}

src_compile() {
	# The default target also carries the parity and benchmark programs the terminal never starts.
	# Up to 0.2.15 the HIP backend split its engine into strata plus strata-device; 0.2.16 links it into
	# one strata binary for both backends, so a second target would no longer exist.
	cmake_build strata

	# the shape engines that are targets of the main project
	use hy4 && cmake_build strata-hy4
	use inkling && cmake_build strata-inkling

	use ling32 && compile_ling32
	use qwen4 && compile_qwen4

	use vision && compile_vision
}

# The component folder holds one directory per engine, <version>-<platform>-<backend>/, holding the
# binaries, BUILD.json and engine-component.json (schema 2: the SHA-256 and size of every file, the
# architecture list, the oldest driver, the build id). Strata resolves and verifies it at every start,
# so the packaging helper upstream ships is what builds it, and this ebuild only has to name the
# libraries that come from the GPU driver or the ROCm packages instead of being bundled.
#
# package_engine <shape|-> <stage> <arches...>
# The main engine ("-") goes to components/engine/; a shape engine goes to
# components/shapes/<shape>/engine/ with "shape" in its manifest, which is where
# strata_control/shape_engine.py looks for it (a shape package never replaces the Strata engine).
package_engine() {
	local shape="$1" stage="$2"
	shift 2
	local -a arches=( "$@" )
	local backend arch_json out
	backend=$(usex hip hip cuda)

	if [[ ${shape} == - ]]; then
		out="${ED}/usr/lib/${PN}/components/engine"
	else
		out="${ED}/usr/lib/${PN}/components/shapes/${shape}/engine"
	fi

	# The reader, if staged, and the architectures it was built for: package_engine.py refuses a CUDA
	# package whose reader does not cover the engine's architectures, so BUILD.json records
	# vision_archs. Only the main engine and the q4_lite shape carry a reader: the custom shape runners
	# (hy4, inkling2, ling32) read pictures inside their own program.
	local vision_json=""
	if [[ -f ${stage}/strata-vision ]]; then
		vision_json=", \"vision_archs\": \"$(printf '%s;' "${arches[@]}" | sed 's/;$//')\""
	fi

	arch_json=$(printf '"%s", ' "${arches[@]}")
	cat > "${stage}/BUILD.json" <<-EOF || die
	{
	 "version": "$(engine_version)",
	 "source": "Gentoo sci-ml/strata-${PV}",
	 "portable": true,
	 "archs": [${arch_json%, }]${vision_json}
	}
	EOF

	# The engine links its GPU libraries from RDEPEND; the helper refuses a package that imports
	# something neither bundled nor owned by the OS or a driver, so they are named explicitly.
	local -a allow=( --allow-lib libcuda.so.1 --allow-lib libnvidia-ml.so.1 )
	local lib bin
	while read -r lib; do
		case ${lib} in
			libamdhip64.so.*|libamd_comgr.so.*|libhsa-runtime64.so.*|libhipblas.so.*|\
			libhipblaslt.so.*|libhiprtc.so.*|librocblas.so.*)
				allow+=( --allow-lib "${lib}" ) ;;
			libcudart.so.*|libcublas.so.*|libcublasLt.so.*|libcufft.so.*|libcurand.so.*|\
			libcusparse.so.*|libcusolver.so.*|libnvrtc.so.*|libnvJitLink.so.*)
				allow+=( --allow-lib "${lib}" ) ;;
			# strata-hy4 links the system zstd (app-arch/zstd); ling32, q4lite and inkling2 use the
			# vendored decoder instead
			libzstd.so.*)
				allow+=( --allow-lib "${lib}" ) ;;
			# strata-inkling is built with -fopenmp; libgomp is part of the GCC runtime every
			# Gentoo system has (upstream bundles it with collect_libs.py instead)
			libgomp.so.*)
				allow+=( --allow-lib "${lib}" ) ;;
		esac
	done < <(
		for bin in "${stage}"/*; do
			[[ -f ${bin} && -x ${bin} ]] || continue
			readelf -d "${bin}" | sed -n 's/.*(NEEDED).*\[\(.*\)\]/\1/p'
		done | sort -u
	)

	local -a archargs=()
	local arch
	for arch in "${arches[@]}"; do
		archargs+=( --arch "${arch}" )
	done

	# A HIP package of the main engine or of the q4_lite shape must record which hipBLASLt it was built
	# against: the terminal matches its tuning tables on that number and refuses a package without it
	# (package_engine.py checks this for every shape that is not a custom runner). Upstream reads
	# <rocm>/include/hipblaslt/hipblaslt-version.h, but hipBLASLt installs the header flat as
	# <prefix>/include/hipblaslt-version.h, so the number is taken from there and passed as --version.
	# The tables themselves come from tools/hip in the source tree; an architecture without one for
	# this version keeps plain hipBLAS, which stage_tuning.py reports.
	if use hip && [[ ${shape} == - || ${shape} == q4_lite ]]; then
		local hdr="${ESYSROOT}/usr/include/hipblaslt-version.h"
		[[ -f ${hdr} ]] || die "hipBLASLt headers are missing (${hdr}); sci-libs/hipBLASLt is a dependency"

		local -a ver=( 0 0 0 )
		local comp
		for comp in MAJOR MINOR PATCH; do
			local v
			v=$(sed -n "s/^#define[[:space:]]*HIPBLASLT_VERSION_${comp}[[:space:]]\+\([0-9]\+\).*/\1/p" "${hdr}")
			[[ -n ${v} ]] || die "could not read HIPBLASLT_VERSION_${comp} from ${hdr}"
			case ${comp} in
				MAJOR) ver[0]=${v} ;;
				MINOR) ver[1]=${v} ;;
				PATCH) ver[2]=${v} ;;
			esac
		done
		local ver_num=$(( ver[0] * 100000 + ver[1] * 100 + ver[2] ))
		einfo "hipBLASLt ${ver[0]}.${ver[1]}.${ver[2]} (${ver_num})"

		python3 -I "${S}/tools/packaging/stage_tuning.py" \
			--stage "${stage}" \
			--archs "${arches[*]}" \
			--version "${ver_num}" \
			--tables "${TERMINAL_S}/tools/hip" || die
	fi

	# A package without the reader answers text only; package_engine.py says so itself when --src has no
	# strata-vision, so --no-picture-reader is not needed either way.
	# The packaging helpers stay at the top level (tools/packaging/) while the terminal's modules moved to
	# terminal/tools/, so the two paths in this function deliberately differ.
	local -a shapeargs=()
	if [[ ${shape} != - ]]; then
		shapeargs+=( --shape "${shape}" )
		# the q4_lite component's second program (the standalone .strata host) is not the entrypoint,
		# so it has to be named explicitly (upstream's build_cuda_linux.sh does the same)
		[[ ${shape} == q4_lite ]] && shapeargs+=( --include strata-q4-lite )
	fi
	python3 -I "${S}/tools/packaging/package_engine.py" \
		--src "${stage}" \
		--backend "${backend}" \
		--version "$(engine_version)" \
		--platform "$(engine_platform)" \
		--out "${out}" \
		--build-id "gentoo-${PF}" \
		"${shapeargs[@]}" "${archargs[@]}" "${allow[@]}" || die
}

# Stage the picture reader into a component's stage folder, when it was built.
stage_vision() {
	local stage="$1"
	use vision || return 0
	if use hip; then
		# the HIP project names its single target strata-vision-hip; the CPU reader is the second run
		cp "${WORKDIR}/vision_build/bin/strata-vision-hip" "${stage}/" || die
		cp "${WORKDIR}/vision_build_cpu/bin/strata-vision" "${stage}/" || die
	else
		cp "${WORKDIR}/vision_build/bin/strata-vision" "${stage}/" || die
	fi
}

install_terminal() {
	# The terminal is the layout tools/packaging/package_terminal.py builds, minus the private
	# interpreter: the installed Python runs it. Everything it resolves is relative to the folder holding
	# strata.py, so the source tree upstream calls terminal/ is installed as the root.
	local root="/usr/share/${PN}"
	local mod

	pushd "${TERMINAL_S}" >/dev/null || die

	insinto "${root}"
	doins strata.py requirements.txt requirements-monitor.txt

	for mod in strata_cli strata_control serve; do
		insinto "${root}/${mod}"
		doins -r "${mod}/."
		# the API server's tests are shipped upstream but never run from an installed copy
		rm -f "${ED}${root}/${mod}"/test_*.py || die
	done

	# strata_control.gguf_preflight imports tools.gguf_reader, and the drafter packer the terminal uses
	# needs the other two; the install root is on sys.path, so `tools` has to look like a package.
	insinto "${root}/tools"
	doins tools/gguf_reader.py tools/strata_tokenizer.py tools/dflash2_pack.py
	insinto "${root}/ref"
	doins ref/load.py

	insinto "${root}/data"
	# hy4-sources.json (0.2.18), inkling-sources.json (0.2.20), ling32-sources.json (0.2.25) and
	# qwen4-sources.json (0.2.26) carry the download bases that strata_control/hy4_family.py,
	# inkling_family.py, ling32_family.py and qwen4_family.py read: without them those families offer only
	# model files that are already on disk. ling32-ranks.json (0.2.25) is the per-rank byte table
	# ling32_fit.py plans with. draft_vocab_arabic.bin (0.2.20) is one of the drafter vocabularies that
	# strata_control/drafting.py selects by the computer's language.
	doins data/gguf_fingerprints.json data/hy4-sources.json data/inkling-sources.json \
		data/ling32-sources.json data/ling32-ranks.json data/qwen4-sources.json \
		data/draft_vocab.bin data/draft_vocab_arabic.bin data/draft_vocab_cyrillic.bin \
		data/draft_vocab_en.bin data/draft_vocab_fr.bin data/draft_vocab_latin.bin \
		data/expert-profile.bin data/expert-profile-coder.bin

	# setup.py reads the experimental speed-projection control vector from the install root
	# (ESP_VECTOR = data/experimental-speed-projection/...); it is off unless asked for, but the files have
	# to be there for the option to work at all.
	doins -r data/experimental-speed-projection

	# drafting_fetch.provide_licence() copies this Apache-2.0 text and the "modified by Strata"
	# notice beside the tuned drafter it fetches, resolving it from the install root. Upstream's
	# package_terminal.py PAYLOAD omits it, so it is added here: the tuned drafter is Apache-2.0
	# and is redistributed with that attribution.
	doins -r data/dflash2-tuned

	insinto "${root}/bench/prompts"
	doins -r bench/prompts/standard-v1

	# strata_cli.version() reads these; an installed terminal reports the engine build it was merged with
	echo "$(engine_version)" > "${T}/VERSION" || die
	echo "gentoo-${PF}" > "${T}/COMMIT" || die
	insinto "${root}"
	doins "${T}/VERSION" "${T}/COMMIT"

	# The launcher is a POSIX shell script that finds an interpreter and execs strata.py, so it keeps
	# its #!/bin/sh: python_fix_shebang is for Python scripts and refuses any other shebang. The
	# modules themselves are byte-compiled below.
	exeinto /usr/bin
	newexe "${FILESDIR}/${PN}-launcher.sh" ${PN}

	popd >/dev/null || die
	python_optimize "${ED}${root}"

	# The terminal resolves its modules, its web assets and tools/ from the folder holding strata.py.
	# It is installed under /usr/share, so the launcher points at it there; nothing else claims that
	# path, and the engine's component folder below /usr/lib/${PN} stays a real directory.
	dosym "../../share/${PN}" "/usr/lib/${PN}/terminal"
}

src_install() {
	# package_archs was filled in src_configure from the same list the engine and the reader were
	# built with, so BUILD.json's archs and vision_archs describe what was compiled, not a guess.
	local stage="${T}/engine-stage"
	mkdir -p "${stage}" || die
	cp "${BUILD_DIR}/strata" "${stage}/" || die
	stage_vision "${stage}"
	package_engine - "${stage}" "${package_archs[@]}"

	# The shape engines of the other model families, each its own component under
	# components/shapes/<shape>/ (strata_control/shape_engine.py resolves them there). The custom
	# runners carry no reader; q4_lite carries the same reader as the main engine plus its standalone
	# .strata host.
	if use hy4; then
		stage="${T}/hy4-stage"
		mkdir -p "${stage}" || die
		cp "${BUILD_DIR}/strata-hy4" "${stage}/" || die
		package_engine hy4 "${stage}" "${package_archs[@]}"
	fi
	if use inkling; then
		stage="${T}/inkling-stage"
		mkdir -p "${stage}" || die
		# the target lives in the src/inkling2 subdirectory of the build tree
		cp "${BUILD_DIR}/src/inkling2/strata-inkling" "${stage}/" || die
		package_engine inkling2 "${stage}" "${package_archs[@]}"
	fi
	if use ling32; then
		stage="${T}/ling32-stage"
		mkdir -p "${stage}" || die
		cp "${WORKDIR}/ling32_build/strata-ling32" "${stage}/" || die
		package_engine ling32 "${stage}" "${package_archs[@]}"
	fi
	if use qwen4; then
		stage="${T}/q4lite-stage"
		mkdir -p "${stage}" || die
		cp "${WORKDIR}/q4lite_engine_build/strata" "${stage}/" || die
		cp "${WORKDIR}/q4lite_host_build/strata-q4-lite" "${stage}/" || die
		stage_vision "${stage}"
		package_engine q4_lite "${stage}" "${package_archs[@]}"
	fi

	use terminal && install_terminal

	dodoc README.md
	docinto "${PN}"
	dodoc docs/AMD_HIP.md docs/INSTALL.md docs/MANAGEMENT_PROTOCOL.md docs/TERMINAL_LAUNCH.md
	dodoc "${FILESDIR}/README.gentoo"
}

pkg_postinst() {
	if use hip; then
		elog "The engine was built for: ${AMDGPU_TARGETS[*]}."
		elog
	elif use cuda; then
		# src_configure saved these, so nothing is recomputed (or probed) here.
		if [[ ${_STRATA_CUDA_NATIVE} == 1 ]]; then
			elog "The engine was built for this machine's NVIDIA cards (native)."
		elif [[ -n ${_STRATA_CUDA_ARCHS} ]]; then
			elog "The engine was built for: ${_STRATA_CUDA_PACKAGE_ARCHS[*]}."
		else
			elog "The engine was built for the CUDA architectures selected at build time."
		fi
		elog
	fi
	elog "Run 'strata launch' to pick and download a model, or 'strata serve' for the"
	elog "OpenAI/Anthropic-compatible API on localhost. Models and run configs live in the"
	elog "calling user's ~/.local/share/strata."
	elog
	elog "The engine runs Qwen3.8-Flash-Next and Qwen3.6-35B-A3B. 'strata launch'"
	elog "offers their supported quantizations, and 'strata models import' refuses"
	elog "unsupported GGUF files, naming llama-server instead. Use"
	elog "sci-misc/llama-cpp from ::guru for models of another family or size."
	if use terminal; then
		local -a families=()
		use hy4 && families+=( "Tencent Hy4-Flash (strata-hy4)" )
		use inkling && families+=( "Thinking Machines Inkling-2-Mini (strata-inkling)" )
		use ling32 && families+=( "Ling-3.2-Air (strata-ling32)" )
		use qwen4 && families+=( "Qwen4-35B-A3B (strata-q4-lite)" )
		if [[ ${families[@]} ]]; then
			elog
			elog "The model list also shows families whose engines are separate components,"
			elog "installed here as shape components under /usr/lib/${PN}/components/shapes:"
			local family
			for family in "${families[@]}"; do
				elog "  ${family}"
			done
		fi
		if use hy4 && use cuda; then
			elog
			elog "The main engine also carries the Hy4-Flash GGUF support (SQ-64/SQ-96/SQ-128),"
			elog "which upstream's own release build enables (STRATA_BUILD_HY4_FLASH)."
		fi
		local -a missing=()
		use hy4 || missing+=( hy4 )
		use inkling || missing+=( inkling )
		use ling32 || missing+=( ling32 )
		use qwen4 || missing+=( qwen4 )
		if [[ ${missing[@]} ]]; then
			elog
			ewarn "USE flags disabled: ${missing[*]} - the terminal still lists those model"
			ewarn "families, but starting one reports that its engine is not installed."
		fi
	fi
	elog
	elog "The engine is a system component under /usr/lib/${PN}/components,"
	elog "upgraded with Portage. 'strata install' and 'strata update' refuse to run and name"
	elog "Portage instead; export STRATA_PACKAGE_MANAGED=0 with a writable"
	elog "STRATA_COMPONENTS_DIR to run a per-user engine."
	if ! use terminal; then
		elog
		elog "USE=\"-terminal\" is set: only the engine component was installed."
	fi
	if ! use vision; then
		elog
		ewarn "USE=\"-vision\" is not set: the package carries no picture reader"
		ewarn "(strata-vision), so Strata answers text only."
	fi
}
