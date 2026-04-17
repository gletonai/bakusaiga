# Copyright 2023-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit check-reqs

DESCRIPTION="OpenAI's Whisper models converted to ggml format for whisper.cpp"
HOMEPAGE="https://huggingface.co/ggerganov/whisper.cpp"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND=""
RDEPEND="${DEPEND}"
BDEPEND=""

S="${WORKDIR}"

# Models available
# Basic models
MODELS_TINY=(
	"tiny"
	"tiny.en"
	"tiny-q5_1"
	"tiny-q8_0"
	"tiny.en-q5_1"
	"tiny.en-q8_0"
)

MODELS_BASE=(
	"base"
	"base.en"
	"base-q5_1"
	"base-q8_0"
	"base.en-q5_1"
	"base.en-q8_0"
)

MODELS_SMALL=(
	"small"
	"small.en"
	"small-q5_1"
	"small-q8_0"
	"small.en-q5_1"
	"small.en-q8_0"
)

MODELS_MEDIUM=(
	"medium"
	"medium.en"
	"medium-q5_0"
	"medium-q8_0"
	"medium.en-q5_0"
	"medium.en-q8_0"
)

MODELS_LARGE=(
	"large-v1"
	"large-v2"
	"large-v2-q5_0"
	"large-v2-q8_0"
	"large-v3"
	"large-v3-q5_0"
	"large-v3-turbo"
	"large-v3-turbo-q5_0"
	"large-v3-turbo-q8_0"
)

ALL_MODELS=(
	${MODELS_TINY[@]}
	${MODELS_BASE[@]}
	${MODELS_SMALL[@]}
	${MODELS_MEDIUM[@]}
	${MODELS_LARGE[@]}
)

# Build IUSE and REQUIRED_USE
IUSE=""
REQUIRED_USE="|| ("
for model in ${ALL_MODELS[@]}; do
	use_flag="whisper_models_${model//./_}"
	# Default to base model enabled
	if [[ "${model}" == "base" ]]; then
		IUSE+=" +${use_flag}"
	else
		IUSE+=" ${use_flag}"
	fi
	REQUIRED_USE+=" ${use_flag}"

	# Generate SRC_URI
	SRC_URI+=" ${use_flag}? ( https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-${model}.bin -> whisper-ggml-${model}.bin )"
done
REQUIRED_USE+=" )"

# Check disk requirements
model_size_mb() {
	case $1 in
		tiny|tiny.en) echo 77 ;;
		tiny-q5_1|tiny-q8_0|tiny.en-q5_1|tiny.en-q8_0) echo 43 ;;  # avg
		base|base.en) echo 148 ;;
		base-q5_1|base-q8_0|base.en-q5_1|base.en-q8_0) echo 70 ;;
		small|small.en) echo 488 ;;
		small-q5_1|small-q8_0|small.en-q5_1|small.en-q8_0) echo 227 ;;
		medium|medium.en) echo 1530 ;;
		medium-q5_0|medium-q8_0|medium.en-q5_0|medium.en-q8_0) echo 681 ;;
		large-v1|large-v2|large-v3) echo 3100 ;;
		large-v2-q5_0|large-v3-q5_0) echo 1080 ;;
		large-v2-q8_0) echo 1660 ;;
		large-v3-turbo) echo 1620 ;;
		large-v3-turbo-q5_0) echo 574 ;;
		large-v3-turbo-q8_0) echo 874 ;;
		*) echo 100 ;;
	esac
}

whisper_check_reqs() {
	local req=0
	for model in ${ALL_MODELS[@]}; do
		use_flag="whisper_models_${model//./_}"
		if use ${use_flag}; then
			req=$((req + $(model_size_mb ${model})))
		fi
	done

	if [ ${req} -ne 0 ]; then
		CHECKREQS_DISK_BUILD="${req}M"
		CHECKREQS_DISK_USR="${req}M"
		"$@"
	fi
}

pkg_pretend() {
	whisper_check_reqs check-reqs_pkg_pretend
}

pkg_setup() {
	whisper_check_reqs check-reqs_pkg_setup
}

src_unpack() { :; }

src_install() {
	insinto /usr/share/whisper/ggml-models
	for model in ${ALL_MODELS[@]}; do
		use_flag="whisper_models_${model//./_}"
		if use ${use_flag}; then
			newins "${DISTDIR}/whisper-ggml-${model}.bin" "${model}.bin"
		fi
	done
}

pkg_postinst() {
	elog "The Whisper models have been installed to:"
	elog "   ${EROOT}/usr/share/whisper/ggml-models"
	elog ""
	elog "Model size reference:"
	elog "  tiny:     ~77 MB (fastest, lowest accuracy)"
	elog "  base:     ~148 MB (good for testing)"
	elog "  small:    ~488 MB (balanced)"
	elog "  medium:   ~1.5 GB (better accuracy)"
	elog "  large-v3: ~3.1 GB (best accuracy)"
	elog ""
	elog "Quantized models (-q5_0, -q5_1, -q8_0) are smaller but slightly less accurate."
	elog "Use with: whisper-cpp --model /usr/share/whisper/ggml-models/base.bin"
}
