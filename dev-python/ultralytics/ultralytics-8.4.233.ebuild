# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 optfeature

DESCRIPTION="Ultralytics YOLO - state-of-the-art object detection and image segmentation"
HOMEPAGE="https://github.com/ultralytics/ultralytics https://ultralytics.com"
SRC_URI="https://github.com/ultralytics/ultralytics/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=sci-ml/pytorch-1.8.0[${PYTHON_SINGLE_USEDEP}]
	>=sci-ml/torchvision-0.9.0[${PYTHON_SINGLE_USEDEP}]
	>=dev-python/ultralytics-thop-2.2.4[${PYTHON_SINGLE_USEDEP}]
	>=media-libs/opencv-4.7.0[python]
	$(python_gen_cond_dep '
		>=dev-python/cloudpickle-3.1.1[${PYTHON_USEDEP}]
		>=dev-python/matplotlib-3.3.0[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.23.0[${PYTHON_USEDEP}]
		>=dev-python/pillow-7.1.2[${PYTHON_USEDEP}]
		>=dev-python/psutil-5.8.0[${PYTHON_USEDEP}]
		>=dev-python/requests-2.23.0[${PYTHON_USEDEP}]
		>=dev-python/scipy-1.4.1[${PYTHON_USEDEP}]
	')
"
DEPEND="
	${RDEPEND}
"

python_install() {
	distutils-r1_python_install
	local sitedir="${D}$(python_get_sitedir)"
	if [[ -d "${sitedir}/tests" ]]; then
		rm -rf "${sitedir}/tests" || die
	fi
}

pkg_postinst() {
	elog "Ultralytics YOLO has been installed."
	elog ""
	elog "Quick start:"
	elog "  from ultralytics import YOLO"
	elog "  model = YOLO('yolo11n.pt')"
	elog "  results = model('image.jpg')"
	elog ""
	elog "CLI usage:"
	elog "  yolo predict model=yolo11n.pt source='image.jpg'"
	elog ""
	elog "Models are downloaded automatically on first use."
	elog ""
	optfeature "NVIDIA GPU monitoring" dev-python/nvidia-ml-py
	elog ""
	elog "Optional polars-based results export (to_df/to_csv, benchmarking,"
	elog "plotting) needs dev-python/polars, currently masked in ::gentoo"
	elog "for removal (bug #988248)."
}
